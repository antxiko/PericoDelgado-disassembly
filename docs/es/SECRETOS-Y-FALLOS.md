# Secretos y fallos

## No toques el fuego en la bajada

En la bajada, **pulsar el espacio cuelga el juego**. Se queda la imagen quieta y hay que apagar.

![el cuelgue](../imagenes/bajada_fuego.gif)

*Solo con las teclas: se pulsa el espacio una vez, y ya no responde. Comprobado también en openMSX, con la cinta original.*

La culpa es de una instrucción (0x1C6B). Con el fuego, el programa «vuelve» a quien lo llamó, pero a las pruebas se entra con un salto: **no hay a dónde volver**. El ordenador acaba en la rutina que lee la cinta, esperando una cinta que no llega.

Las otras tres pruebas no lo tienen. Parece la salida de emergencia de los programadores: en esa misma prueba se quedó también **su cable**.

## El cable de los programadores

La bajada lleva dentro un pequeño **monitor** (0x1B2F) que mira cincuenta veces por segundo si llega algo por unos conectores **que un MSX normal no tiene**. Entiende cinco órdenes:

| Orden | Qué hace |
|---|---|
| 0xB4 | recibe un trozo de memoria |
| 0xB5 | salta a una dirección |
| 0xB6 | manda un trozo de memoria |
| 0xB7 | cambia las páginas de un **Spectrum de 128 KB** |
| 0xBB | dice por dónde iba el programa |

Así se escribía el juego en un ordenador y se probaba en otro. La orden 0xB7 delata que el invento venía del Spectrum.

## La reedición lo arregló

El juego volvió a salir en la **Serie Leyenda** de ERBE. Las dos cintas son iguales byte a byte **menos en la bajada**: allí quitaron el monitor y también la instrucción del fuego. Nada más.

En la primera edición, y en las copias hechas a partir de ella, el fallo sigue.

## El joystick no funciona

Si eliges **JOYSTICK** en el menú, el corredor no se mueve. Antes de leerlo, el programa pone el conector **de salida** en vez de entrada (0x123D): lee lo que hubiera escrito, no la palanca.

*Comprobado en dos emuladores, el nuestro y openMSX. En un MSX de verdad no lo hemos probado.*

## Un choque que te lanza

Si vas **casi parado** y chocas, en vez de frenar sales **disparado**. El programa resta 16 a la velocidad sin mirar si hay 16: con 8, la cuenta da la vuelta y sale 248.

![el choque](../imagenes/llano_choque_lento.gif)

*Se le puso un rival encima cuando iba a velocidad 8.*

## Tiempos inventados

Si juegas solo, en la tabla salen igualmente **SEGUNDO, TERCER y CUARTO JUGADOR**. Sus tiempos se eligen al azar de una lista de ocho.

**COMPUTER** es otra historia:

- En el llano es de verdad: es **el tiempo del primer rival**, si ha llegado antes que tú. Si no, pone 02:30.
- En la bajada apunta el tiempo del primer rival, pero **el de esa prueba suelta**, y la tabla es de totales. Sale con dos minutos y pico entre gente que lleva ocho.
- En la llegada quisieron hacer lo mismo y **falta la instrucción que copia el tiempo** (0x33F2). COMPUTER hace siempre **11:11**.

Y nadie compara nada: no hay ganador, ni premio, ni final. Después de la última prueba, la **N** empieza otra vez por la primera.

## La hierba buena y la mala

En la bajada, el juego no mira si pisas carretera: mira si la casilla **brilla**. Como parte de la hierba también brilla, por ella se puede bajar, y por otra que parece igual te caes.

## Un color que se compara mal

Para ir más deprisa, el programa solo cambia un color en la pantalla si es distinto del que hay. Pero lo compara con **la tabla equivocada**: busca en el principio de la memoria, que está vacío. Casi siempre le sale distinto, y lo escribe todo otra vez.

Falta un número: donde pone 0 tendría que poner 0x19 (0x7311). Con ese cambio, en nuestro emulador cada vuelta del llano tarda **un 11 % menos** y se ve igual.

## El puesto que no se dice

Del **diez en adelante**, la posición sale en blanco. Y en el llano no aparece hasta después de la primera curva cerrada: allí la carretera va y vuelve, y el juego no sabe quién va delante.
