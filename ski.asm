!to "ski.prg", cbm
* = $0801
!byte $0d,$08,$0a,$00,$9e,$32,$30,$36,$31,$00,$00,$00 ; 10 SYS 2061

start:
 sei
 lda #$00
 sta $d020
 lda #$0e
 sta $d021
 lda #$08
 sta $d016
 lda #$1b
 sta $d011

 ; Neige pointillee sur l'ecran : le motif periodique defile sans couture.
 lda #$2e
 ldx #$00
fill:
 sta $0400,x
 sta $0500,x
 sta $0600,x
 sta $0700,x
 inx
 bne fill

 ; Sprites : le skieur et trois sapins.
 lda #$0f
 sta $d015
 lda #$00
 sta $d01c
 lda #$0b
 sta $d027
 lda #$05
 sta $d028
 sta $d029
 sta $d02a
 lda #<($d000)
 ; Position de depart du skieur et des sapins.
 lda #$70
 sta $d000
 lda #$b4
 sta $d001
 lda #$80
 sta $d002
 lda #$28
 sta $d003
 lda #$c0
 sta $d004
 lda #$68
 sta $d005
 lda #$a0
 sta $d006
 lda #$a0
 sta $d007
 lda #<player/64
 sta $07f8
 lda #<tree/64
 sta $07f9
 sta $07fa
 sta $07fb

 lda #$70
 sta xpos
 lda #$00
 sta phase

frame:
 ; Attendre la trame suivante.
 lda #$ff
wait1:
 cmp $d012
 bne wait1
 lda #$00
wait2:
 cmp $d012
 beq wait2

 ; Joystick port 2 : gauche/droite. Garder le skieur dans l'ecran.
 lda $dc00
 and #$04
 bne right
 dec xpos
 lda xpos
 cmp #$20
 bcs move
 inc xpos
 jmp move
right:
 lda $dc00
 and #$08
 bne move
 inc xpos
 lda xpos
 cmp #$df
 bcc move
 dec xpos
move:
 lda xpos
 sta $d000

 ; Defilement diagonal du decor (scroll fin horizontal et vertical).
 inc phase
 lda phase
 and #$07
 ora #$08
 sta $d016
 lda phase
 and #$07
 ora #$18
 sta $d011

 ; Sapins qui remontent et glissent vers la gauche.
 ldx #$02
obstacles:
 dec $d001,x
 dec $d000,x
 lda $d001,x
 cmp #$30
 bcs nexttree
 lda #$f0
 sta $d001,x
 lda #$e0
 clc
 adc phase
 sta $d000,x
nexttree:
 inx
 inx
 cpx #$08
 bne obstacles

 ; Collision sprite-skieur / sapin : fin de partie rouge.
 lda $d01e
 and #$0e
 beq frame
 lda #$02
 sta $d020
 jmp *

xpos: !byte 0
phase: !byte 0

!align 64,0
player:
!byte $00,$18,$00,$00,$3c,$00,$00,$7e,$00,$00,$db,$00,$01,$ff,$80,$03,$7e,$c0
!byte $06,$3c,$60,$0c,$3c,$30,$18,$24,$18,$30,$24,$0c,$60,$42,$06,$40,$42,$02
!byte $00,$81,$00,$01,$81,$80,$03,$00,$c0,$06,$00,$60,$0c,$00,$30,$18,$00,$18
!byte $30,$00,$0c,$60,$00,$06,$c0,$00,$03
!byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00

tree:
!byte $00,$08,$00,$00,$1c,$00,$00,$3e,$00,$00,$7f,$00,$00,$1c,$00,$00,$3e,$00
!byte $00,$7f,$00,$00,$ff,$80,$00,$1c,$00,$00,$3e,$00,$00,$7f,$00,$00,$ff,$80
!byte $01,$ff,$c0,$00,$18,$00,$00,$18,$00,$00,$18,$00,$00,$18,$00,$00,$18,$00
!byte $00,$18,$00,$00,$18,$00,$00,$18,$00
