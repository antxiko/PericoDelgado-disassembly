# Perico Delgado Maillot Amarillo (Topo Soft, 1989, MSX, cinta) - desensamblado
#
# Dos caras: en la A, la presentacion, el cargador y el menu; en la B, las cuatro etapas, que se leen una encima de otra en el mismo sitio.
#
# El orden: sacar los bloques -> trazar, juntar las notas y generar los listados -> reensamblar, volver a montar la cinta y comprobar
# que sale byte a byte -> lo que el reensamblado NO cubre.
# La cinta no se distribuye: hace falta en la raiz perico.tsx.

SHA = b6ab187c40a9bb4900b9fd80b53ac77a67f7709bcbf3f504848579caa01a4fc9
CINTA = perico.tsx
SRC  = src
W    = work
WORK = work
PY  ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= work/web
export MSX_BIOS W

MODS = topo cargador ranuras lector menu etapa1 etapa2 etapa3 etapa4
ANOTADOS = $(filter-out topo,$(MODS))
ORG_topo = 0x9470
TAM_topo = 0x109E
TIT_topo = PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - la presentacion de Topo Soft
ORG_cargador = 0xE048
TAM_cargador = 0x0133
TIT_cargador = PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - el cargador
ORG_ranuras = 0xC350
TAM_ranuras = 0x00FD
TIT_ranuras = PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - el que busca la RAM
ORG_lector = 0x0562
TAM_lector = 0x00BA
TIT_lector = PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - el que lee las etapas
ORG_menu = 0x1000
TAM_menu = 0x42CC
TIT_menu = PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - el menu, la pantalla de carga y la musica
ORG_etapa1 = 0x1060
TAM_etapa1 = 0x8408
TIT_etapa1 = PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - terreno llano
ORG_etapa2 = 0x1060
TAM_etapa2 = 0x7D00
TIT_etapa2 = PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - subida de puertos
ORG_etapa3 = 0x1060
TAM_etapa3 = 0x7788
TIT_etapa3 = PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - bajada de puertos
ORG_etapa4 = 0x1060
TAM_etapa4 = 0x7FBC
TIT_etapa4 = PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - llegada a meta

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos

all: listado verify sanity

$(CINTA):
	@echo " Falta $@, y este repositorio NO la distribuye. Es Perico Delgado Maillot Amarillo (Topo Soft, 1989) para MSX, las dos caras en un solo fichero (.tsx)."
	@echo "     sha256: $(SHA)"
	@false

cinta: $(W)/.cinta
$(W)/.cinta: $(CINTA) tools/monta_cinta.py tools/tsx_parse.py
	@echo "$(SHA)  $(CINTA)" | shasum -a 256 -c -
	@mkdir -p $(W)/cinta
	@$(PY) tools/tsx_parse.py $(CINTA) $(W)/cinta > $(W)/cinta/bloques.txt
	@$(PY) tools/monta_cinta.py prepara
	@touch $@

$(W)/%.trace.json: $(W)/.cinta $(SRC)/%.entries $(SRC)/%.nocode tools/z80trace.py
	$(PY) tools/z80trace.py $(W)/$*.raw $(ORG_$*) $(SRC)/$*.entries $(W)/$* $(SRC)/$*.nocode

trace: $(MODS:%=$(W)/%.trace.json)

# Las notas de cada listado, de lo escrito a mano (src/*.mano y src/variables_*.txt).
$(W)/.notas: $(wildcard $(SRC)/*.mano) $(wildcard $(SRC)/variables_*.txt $(SRC)/valores_*.json) $(MODS:%=$(W)/%.trace.json) tools/anota.py tools/contexto.py tools/valores.py
	$(PY) tools/anota.py
	@touch $@

$(ANOTADOS:%=$(SRC)/%.notes): $(W)/.notas ;

$(SRC)/%.asm: $(W)/%.trace.json $(SRC)/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes tools/msx.sym $@ "$(TIT_$*)"

.PRECIOUS: $(W)/%.trace.json $(SRC)/%.notes

listado: $(MODS:%=$(SRC)/%.asm)

# La prueba que decide si el desensamblado es fiable: los listados dan los ficheros, y la cinta.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== la cinta, montada con lo reensamblado =="
	@$(PY) tools/monta_cinta.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que un byte no este explicado.
sanity: listado
	@$(foreach m,$(MODS),echo "================ $(m)"; \
	  $(PY) tools/check_trace.py $(W)/$(m).trace.json $(SRC)/$(m).nocode && \
	  JUEGO=$(m) $(PY) tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  $(PY) tools/check_entradas.py $(SRC)/$(m).entries $(SRC)/$(m).notes $(SRC)/$(m).nocode && \
	  $(PY) tools/check_notas.py $(SRC)/$(m).notes $(SRC)/$(m).asm && \
	  $(PY) tools/valida_c.py $(SRC)/$(m).asm $(SRC)/$(m).notes && \
	  JUEGO=$(m) ORG=$(ORG_$(m)) TAM=$(TAM_$(m)) $(PY) tools/presupuesto.py $(W) $(SRC) || exit 1;)

densidad:
	@for m in $(MODS); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (PYIMG) y, menos las imagenes, la BIOS de un MSX1.
# ---------------------------------------------------------------------------
test_juego:
	$(PYIMG) -m unittest tests.test_juego -v

imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos:
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio


JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
