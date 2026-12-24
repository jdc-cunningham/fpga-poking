### 12/23/2026

7:44 PM

Hey it's my bday I'm an old man

Finally going to program this Orange Crab

I have a bunch of projects but they're all waiting for parts

I also decided since I live next to an airport and can't fly rc planes anymore that I'm going to get into rc sailboats and autnomous sailboats.

That'll be cool the river I live at there's like no ships going through it and this huge trail next to it, so that'll be fun.

I would work on submarines too, still might and robotics but the water is nasty like it's muddy looking.

7:56 PM

Plugged it in, working still shows up in `lsusb`

Using verilog (easier closer to C), using this OSS CAD Suite thing

7:59 PM

PCF physical constraints file

connects names in Verilog to physical pins on chip

8:05 PM

At some point I'm going to solder some female headers on this board

Want to keep a pinout handy

<img src="./devlog-images/oc-top.png"/>

<img src="./devlog-images/oc-bottom.png"/>

8:19 PM

typed out the blink.v myself the ; is weird with the indents

reg[25:0] is flip-flops holding a number

always posedge rising clock edge 48 million times a second (fuck)

<= every register updates together at clock edge, use in clocked blocks

I'm a rote learner unfortunately so I gotta write shit down to retain it

I'm reading off what Claude has

assign permanent wire connection

LED is active low, 0 is off

red and blue are off since they're assigned 1

regarding sites eg. "A9"

```
     1  2  3  4  5  6  7  8  9 ...
A    .  .  .  .  .  .  .  .  A9      ← 48 MHz clock
B    .  .  .  .  .  .  .  .  .
...
J    .  .  J3 .  .  .  .  .  .       ← blue LED
K    .  .  .  K4 .  .  .  .  .       ← red LED
L    .  .  .  .  .  .  .  .  .
M    .  .  M3 .  .  .  .  .  .       ← green LED
```

letter is row, number is column

mapping code to physical location on board

9;26 PM

Alright so I want to jump into controlling hardwar next I've got like 11 days off so I have time lol

---

### 12/04/2026

8:28 PM

So I bought an orange crab 4 years ago and I never used it

It is an OrangeCrab (25F) - Lattice ECP5 FPGA Board

I'm finally finishing my stupid local projectsl ike finance apps with the help of claude so I'm gonna start doing new stuff like FPGAs, PCB design, more robotics concepts and learning Fusion.

I'll be moved into my new apartment by next week and should be able to start working on this stuff then.
