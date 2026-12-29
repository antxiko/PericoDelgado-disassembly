# Secrets and bugs

## Do not touch fire on the descent

On the mountain descent, **pressing space hangs the game**. The picture freezes and you have to switch off.

![the hang](imagenes/bajada_fuego.gif)

*With the keys alone: space is pressed once, and nothing answers any more. Checked on openMSX too, with the original tape.*

One instruction is to blame (0x1C6B). On fire, the program "returns" to whoever called it, but the events are entered with a jump: **there is nowhere to return to**. The computer ends up in the routine that reads the tape, waiting for a tape that never comes.

The other three events do not have it. It looks like the programmers' emergency exit: **their cable** was left in that very same event.

## The programmers' cable

The descent carries a small **monitor** (0x1B2F) that checks fifty times a second whether anything is coming through some connectors **that a normal MSX does not have**. It understands five orders:

| Order | What it does |
|---|---|
| 0xB4 | receives a piece of memory |
| 0xB5 | jumps to an address |
| 0xB6 | sends a piece of memory |
| 0xB7 | switches the pages of a **128 KB Spectrum** |
| 0xBB | says where the program was |

That way the game could be written on one computer and tried on another. Order 0xB7 gives away that the thing came from the Spectrum.

## The re-release fixed it

The game came out again in ERBE's **Serie Leyenda**. The two tapes are the same byte for byte **except for the descent**: there they took out the monitor and the fire instruction as well. Nothing else.

In the first edition, and in the copies made from it, the bug is still there.

## The joystick does not work

If you choose **JOYSTICK** on the menu, the rider does not move. Before reading it, the program sets the connector as an **output** instead of an input (0x123D): it reads back whatever had been written, not the stick.

*Checked on two emulators, ours and openMSX. We have not tried it on a real MSX.*

## A crash that shoots you forward

If you are **almost at a standstill** and crash, instead of slowing down you **shoot off**. The program takes 16 from the speed without checking that there are 16: from 8, the sum wraps round and comes out as 248.

![the crash](imagenes/llano_choque_lento.gif)

*A rival was placed on top of him while he was going at speed 8.*

## Made-up times

If you play alone, the table still shows a **second, third and fourth player**. Their times are picked at random from a list of eight.

**COMPUTER** is another story:

- On the flat it is real: it is **the first rival's time**, if he arrived before you. If not, it says 02:30.
- On the descent it notes the first rival's time, but **for that event alone**, and the table is of totals. He shows up with two minutes and a bit among people on eight.
- On the arrival they meant to do the same, and **the instruction that copies the time is missing** (0x33F2). COMPUTER always gets **11:11**.

And nobody compares anything: there is no winner, no prize and no ending. After the last event, **N** starts again from the first.

## Good grass and bad grass

On the descent, the game does not check whether you are on the road: it checks whether the square is **bright**. Since part of the grass is bright too, you can ride down it, and on other grass that looks the same you fall.

## A colour check that goes wrong

To go faster, the program only changes a colour on the screen if it differs from the one already there. But it compares it with **the wrong table**: it looks at the start of memory, which is empty. It nearly always comes out different, and everything is written again.

One number is missing: where it says 0 it should say 0x19 (0x7311). With that change, on our emulator each turn of the flat takes **11 % less time** and looks the same.

## The position it does not tell you

From **tenth place down**, the position is left blank. And on the flat it does not show up until after the first hairpin: the road doubles back there, and the game cannot tell who is ahead.
