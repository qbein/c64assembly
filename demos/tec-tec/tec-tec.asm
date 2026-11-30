.const DEBUG = false

#import "../../lib/macros.asm"

:BasicUpstart2(start)

*= $2000

raster_01:
    .byte 0,0,6,6,14,14,9,9,8,8,10,7,7,7,1,1,1,1,1,1
    .byte 1,1,1,1,1,1,7,7,7,10,8,8,9,9,14,14,6,6,0,0

raster_02:
    .byte 1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0
    .byte 1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0
    .byte 1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0

raster_00:
    .fill 10, BLACK
    .byte BLUE
    .byte BLUE, BLUE, LIGHT_BLUE, BLUE, LIGHT_BLUE, LIGHT_BLUE, BLUE, LIGHT_BLUE
    .byte LIGHT_BLUE, LIGHT_BLUE, CYAN, LIGHT_BLUE, CYAN, CYAN, LIGHT_BLUE, CYAN, CYAN
    .byte CYAN, WHITE, WHITE, CYAN, WHITE, WHITE, CYAN, WHITE, WHITE
    .byte WHITE, WHITE, CYAN, WHITE, WHITE, CYAN, WHITE, WHITE, CYAN
    .byte CYAN, CYAN, LIGHT_BLUE, CYAN, CYAN, LIGHT_BLUE, CYAN, LIGHT_BLUE, LIGHT_BLUE
    .byte LIGHT_BLUE, BLUE, LIGHT_BLUE, LIGHT_BLUE, BLUE, LIGHT_BLUE, BLUE, BLUE
    .byte BLUE
    .fill 10, BLACK
    // 27 * 2 = 44

tectec_00:
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8
    .byte $cf, $ce, $cd, $cc, $cb, $ca, $c9, $c8

charset_pointer_00:
    .byte $e0, $e0, $e0, $e0, $e0, $e0, $e0, $e0
    .byte $e2, $e2, $e2, $e2, $e2, $e2, $e2, $e2
    .byte $e4, $e4, $e4, $e4, $e4, $e4, $e4, $e4
    .byte $e6, $e6, $e6, $e6, $e6, $e6, $e6, $e6
    .byte $e6, $e6, $e6, $e6, $e6, $e6, $e6, $e6
    .byte $e4, $e4, $e4, $e4, $e4, $e4, $e4, $e4
    .byte $e2, $e2, $e2, $e2, $e2, $e2, $e2, $e2
    .byte $e0, $e0, $e0, $e0, $e0, $e0, $e0, $e0
    .byte $e0, $e0, $e0, $e0, $e0, $e0, $e0, $e0
    .byte $e2, $e2, $e2, $e2, $e2, $e2, $e2, $e2
    .byte $e4, $e4, $e4, $e4, $e4, $e4, $e4, $e4
    .byte $e6, $e6, $e6, $e6, $e6, $e6, $e6, $e6
    .byte $e6, $e6, $e6, $e6, $e6, $e6, $e6, $e6
    .byte $e4, $e4, $e4, $e4, $e4, $e4, $e4, $e4
    .byte $e2, $e2, $e2, $e2, $e2, $e2, $e2, $e2
    .byte $e0, $e0, $e0, $e0, $e0, $e0, $e0, $e0
    .byte $e0, $e0, $e0, $e0, $e0, $e0, $e0, $e0
    .byte $e2, $e2, $e2, $e2, $e2, $e2, $e2, $e2
    .byte $e4, $e4, $e4, $e4, $e4, $e4, $e4, $e4
    .byte $e6, $e6, $e6, $e6, $e6, $e6, $e6, $e6
    .byte $e6, $e6, $e6, $e6, $e6, $e6, $e6, $e6
    .byte $e4, $e4, $e4, $e4, $e4, $e4, $e4, $e4
    .byte $e2, $e2, $e2, $e2, $e2, $e2, $e2, $e2
    .byte $e0, $e0, $e0, $e0, $e0, $e0, $e0, $e0
    .byte $e0, $e0, $e0, $e0, $e0, $e0, $e0, $e0
    .byte $e2, $e2, $e2, $e2, $e2, $e2, $e2, $e2
    .byte $e4, $e4, $e4, $e4, $e4, $e4, $e4, $e4
    .byte $e6, $e6, $e6, $e6, $e6, $e6, $e6, $e6
    .byte $e6, $e6, $e6, $e6, $e6, $e6, $e6, $e6
    .byte $e4, $e4, $e4, $e4, $e4, $e4, $e4, $e4
    .byte $e2, $e2, $e2, $e2, $e2, $e2, $e2, $e2
    .byte $e0, $e0, $e0, $e0, $e0, $e0, $e0, $e0


// has to start on badline - 3
.const START_LINE = $88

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

*= $4000
charset_00:
    .fill 2048, 00
charset_01:
    .fill 2048, 00
charset_02:
    .fill 2048, 00
charset_03:
    .fill 2048, 00

*= $c000
start:
    Fill($20, $7800)

prepare_charsets_and_screen:
    sei
    lda $01
    pha
    lda #$33
    sta $01

    // copy charset to new locations, offset one char per line
    ldx #0
!:
    .for(var i=0; i<8; i++) {
        lda $d000+(i*$100), x
        .for(var j=0; j<4; j++) {
            sta $4000+(i*$100)+($800*j)+(j*8), x
        }
    }
    inx
    bne !-

    pla
    sta $01
    cli

write_all_chars_to_center_screen:
    .for(var i=0; i<4; i++) {
        ldx #$0
    !:
        txa
        sta $79b8+(i*40),x
        inx
        cpx #40
        bne !-
    }

    lda $dd02
    ora #3
    sta $dd02

    lda $dd00
    and #%11111100
    ora #%00000010
    sta $dd00

    lda #$e0
    sta $d018

    lda #$00
    sta $02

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
    :Delay(45) // cycle 1 + 50 : 51

    // leave 2 + 4 + 4 cycles for color change
    ldy tmp
    //ldy #$0 // 2 cycles : 53

    // we should enter stable on badline

    .for (var i=0; i<40; i++) {
        lda tectec_00, y // 4 cycles : 46
        //sta $d020 // sta $d016  // 4 cycles : 50
        sta $d016  // 4 cycles : 2

        lda charset_pointer_00, y // 56
        sta $d018                 // 60

        iny        // 2 cycles : 52

        // pad to next line depending on whether it's a badline
        .var pad = 45
    
        .if ((i & 7) == 0) {
            .eval pad = 2
        }
        
        :Delay(pad)
    }

    nop

    inc tmp
    /*lda tmp
    and #$3f
    sta tmp*/

    lda $e0
    sta $d018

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
