.const DEBUG = false

#import "../../lib/macros.asm"

:BasicUpstart2(start)

*= $2000

screen_logo:
    .text " 01 hello world hello world hello world "
    .text " 02 hello world hello world hello world "
    .text " 03 hello world hello world hello world "
    .text " 04 hello world hello world hello world "
    .text " 05 hello world hello world hello world "
    .text " 06 hello world hello world hello world "
    .text " 07 hello world hello world hello world "
    .text " 08 hello world hello world hello world "
    .text " 09 hello world hello world hello world "
    .text " 10 hello world hello world hello world "
    .text " 11 hello world hello world hello world "
    .text " 12 hello world hello world hello world "
    .text " 13 hello world hello world hello world "
    .text " 14 hello world hello world hello world "
    .text " 15 hello world hello world hello world "
    .text " 16 hello world hello world hello world "
    .text " 17 hello world hello world hello world "
    .text " 18 hello world hello world hello world "
    .text " 19 hello world hello world hello world "
    .text " 20 hello world hello world hello world "
    .text " 21 hello world hello world hello world "
    .text " 22 hello world hello world hello world "
    .text " 23 hello world hello world hello world "
    .text " 24 hello world hello world hello world "
    .text " 25 hello world hello world hello world "

.align 256
tectec_00:
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $cf, $cf, $cf, $cf, $cf, $cf, $cf, $cf
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $c8, $c8, $c8, $c8, $c8, $c8, $c8, $c8

.align 256
charset_pointer_00:
    .byte $10, $10, $10, $10, $10, $10, $10, $10
    .byte $20, $20, $20, $20, $20, $20, $20, $20
    .byte $30, $30, $30, $30, $30, $30, $30, $30
    .byte $40, $40, $40, $40, $40, $40, $40, $40
    .byte $50, $50, $50, $50, $50, $50, $50, $50
    .byte $60, $60, $60, $60, $60, $60, $60, $60
    .byte $70, $70, $70, $70, $70, $70, $70, $70
    .byte $80, $80, $80, $80, $80, $80, $80, $80
    .byte $90, $90, $90, $90, $90, $90, $90, $90
    .byte $a0, $a0, $a0, $a0, $a0, $a0, $a0, $a0
    .byte $b0, $b0, $b0, $b0, $b0, $b0, $b0, $b0
    .byte $c0, $c0, $c0, $c0, $c0, $c0, $c0, $c0
    .byte $d0, $d0, $d0, $d0, $d0, $d0, $d0, $d0
    .byte $f0, $f0, $f0, $f0, $f0, $f0, $f0, $f0
    .byte $f0, $f0, $f0, $f0, $f0, $f0, $f0, $f0
    .byte $f0, $f0, $f0, $f0, $f0, $f0, $f0, $f0
    .byte $f0, $f0, $f0, $f0, $f0, $f0, $f0, $f0
    .byte $f0, $f0, $f0, $f0, $f0, $f0, $f0, $f0
    .byte $d0, $d0, $d0, $d0, $d0, $d0, $d0, $d0
    .byte $c0, $c0, $c0, $c0, $c0, $c0, $c0, $c0
    .byte $b0, $b0, $b0, $b0, $b0, $b0, $b0, $b0
    .byte $a0, $a0, $a0, $a0, $a0, $a0, $a0, $a0
    .byte $90, $90, $90, $90, $90, $90, $90, $90
    .byte $80, $80, $80, $80, $80, $80, $80, $80
    .byte $70, $70, $70, $70, $70, $70, $70, $70
    .byte $60, $60, $60, $60, $60, $60, $60, $60
    .byte $50, $50, $50, $50, $50, $50, $50, $50
    .byte $40, $40, $40, $40, $40, $40, $40, $40
    .byte $30, $30, $30, $30, $30, $30, $30, $30
    .byte $20, $20, $20, $20, $20, $20, $20, $20
    .byte $10, $10, $10, $10, $10, $10, $10, $10
    .byte $10, $10, $10, $10, $10, $10, $10, $10
    .byte $10, $10, $10, $10, $10, $10, $10, $10

.align 256
charset_pointer_01:
    .byte $10, $20, $30, $40, $50, $60, $70, $80
    .byte $a0, $b0, $c0, $d0, $e0, $f0, $e0, $d0
    .byte $c0, $b0, $a0, $90, $80, $70, $60, $50
    .byte $40, $30, $20, $10, $20, $30, $40, $50
    .byte $50, $50, $50, $50, $50, $50, $50, $50
    .byte $60, $60, $60, $60, $60, $60, $60, $60
    .byte $70, $70, $70, $70, $70, $70, $70, $70
    .byte $80, $80, $80, $80, $80, $80, $80, $80
    .byte $90, $90, $90, $90, $90, $90, $90, $90
    .byte $a0, $a0, $a0, $a0, $a0, $a0, $a0, $a0
    .byte $b0, $b0, $b0, $b0, $b0, $b0, $b0, $b0
    .byte $c0, $c0, $c0, $c0, $c0, $c0, $c0, $c0
    .byte $d0, $d0, $d0, $d0, $d0, $d0, $d0, $d0
    .byte $f0, $f0, $f0, $f0, $f0, $f0, $f0, $f0
    .byte $f0, $f0, $f0, $f0, $f0, $f0, $f0, $f0
    .byte $f0, $f0, $f0, $f0, $f0, $f0, $f0, $f0
    .byte $f0, $f0, $f0, $f0, $f0, $f0, $f0, $f0
    .byte $f0, $f0, $f0, $f0, $f0, $f0, $f0, $f0
    .byte $d0, $d0, $d0, $d0, $d0, $d0, $d0, $d0
    .byte $c0, $c0, $c0, $c0, $c0, $c0, $c0, $c0
    .byte $b0, $b0, $b0, $b0, $b0, $b0, $b0, $b0
    .byte $a0, $a0, $a0, $a0, $a0, $a0, $a0, $a0
    .byte $90, $90, $90, $90, $90, $90, $90, $90
    .byte $80, $80, $80, $80, $80, $80, $80, $80
    .byte $70, $70, $70, $70, $70, $70, $70, $70
    .byte $60, $60, $60, $60, $60, $60, $60, $60
    .byte $50, $50, $50, $50, $50, $50, $50, $50
    .byte $40, $40, $40, $40, $40, $40, $40, $40
    .byte $30, $30, $30, $30, $30, $30, $30, $30
    .byte $20, $20, $20, $20, $20, $20, $20, $20
    .byte $10, $10, $10, $10, $10, $10, $10, $10
    .byte $10, $10, $10, $10, $10, $10, $10, $10
    .byte $10, $10, $10, $10, $10, $10, $10, $10

.align 256
badline_ysc:
    .fill 256, $18 | ((0 + i) & 7)

raster_00:
    .byte 1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0
    .byte 1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0
    .byte 1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0

// has to start on badline - 3
.const START_LINE = $87

.macro Delay(cycles) {
    .if (cycles < 0 || cycles == 1) {
        .error "Delay: cannot burn " + cycles + " cycles"
    }
    .if((cycles & 1) == 1) {
        bit $ea
        .fill floor((cycles - 3) / 2), $ea
    } else {
        .fill floor(cycles / 2), $ea
    }
}

*= $c000
start:
    .for(var i=0; i<16; i++) {
        Fill($20, $4400+(i*$400))
    }

prepare_charsets_and_screen:
    sei
    lda $01
    pha
    lda #$33
    sta $01

    // copy charset to new locations, offset one char per line
    ldx #$ff
    
!:
    lda $d000, x
    sta $4000, x
    lda $d100, x
    sta $4100, x
    dex
    bne !-

    pla
    sta $01
    cli

write_logo_to_screens:
    .for(var i=15; i>=0; i--) {
        ldx #(i+0)
!:
        lda screen_logo+$300, x
        sta $4700+($400*i)+i,x
        lda screen_logo+$200, x
        sta $4600+($400*i)+i,x
        lda screen_logo+$100, x
        sta $4500+($400*i)+i,x
        lda screen_logo, x
        sta $4400+($400*i)+i,x
        inx
        bne !-
    }

    lda $dd02
    ora #3
    sta $dd02

    lda $dd00
    and #%11111100
    ora #%00000010
    sta $dd00

    lda #$00
    sta $02

    lda #$10
    sta $d018

    InitIrq(<irq_sync_arm, >irq_sync_arm, START_LINE)

tmp:
    .byte 0

irq_sync_arm:
    pha
    txa
    pha
    tya
    pha

    lda #<irq_sync_lock
    sta $fffe
    lda #>irq_sync_lock
    sta $ffff

    inc $d012

    lda #$01
    sta $d019

    tsx
    cli

    // next line interrupt happens during these nop's, with max 1-cycle jitter
    .fill 16, $ea

irq_sync_lock:
    // 7 or 8 cycles into raster line
    txs        // 2 cycles : 9 or 10
    
    ldx #$08   // 2 cycles : 11 or 12
!:  dex        // 2 cycles : 13 or 14
    bne !-     // 5 per iteration, 4 on last = 39 : 50 or 51

    bit $ea    // 3 cycles : 53 or 54

    lda $d012  // 4 cycles : 57 or 58
    cmp $d012  // 4 cycles : 61 or 62
    beq !+     // jitter fix, 2 or 3 cycles : 64
!:

stable:
    // entering on cycle 1
    // delay until near the end of line,
    // leaving enough cycles to prepare next line.
    :Delay(51) // cycle 1 + 40 : 41

    // leave 2 + 4 + 4 cycles for color change before next line
    ldy tmp // 48
    //tax     // 50
    //inx
    //inx
    //ldy #0  // 52

    .break

    .for (var i=0; i<8*8; i++) {
        lda charset_pointer_00+i, y
        sta $d018
        lda badline_ysc + $8a + i
        ldx tectec_00+i, y
        sta $d011
        stx $d016
    }

    nop

    inc tmp
    /*lda tmp
    and #$3f
    sta tmp*/

    lda #$1b
    sta $d011

    lda #$10
    sta $d018

    lda #$00
    sta $d016

    lda #$0
    sta $d020
    sta $d021

irq_sync_lock_reset:
    // reset for next match
    lda #$01
    sta $d019
    lda #<irq_sync_arm
    sta $fffe
    lda #>irq_sync_arm
    sta $ffff
    lda #START_LINE
    sta $d012
    
    pla
    tay
    pla
    tax
    pla

    rti
