.const DEBUG = false

#import "../../lib/macros.asm"

:BasicUpstart2(start)

*= $2000

screen_logo:
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "
    .text "         xxx                            "

.align 256
sintec:
    .byte $03,$06,$01,$04,$07,$02,$05,$00
    .byte $02,$05,$00,$02,$05,$07,$01,$03
    .byte $06,$00,$01,$03,$05,$07,$00,$01
    .byte $02,$04,$04,$05,$06,$06,$07,$07
    .byte $07,$07,$07,$06,$06,$05,$04,$04
    .byte $02,$01,$00,$07,$05,$03,$01,$00
    .byte $06,$03,$01,$07,$05,$02,$00,$05
    .byte $02,$00,$05,$02,$07,$04,$01,$06
    .byte $04,$01,$06,$03,$00,$05,$02,$07
    .byte $05,$02,$07,$05,$02,$00,$06,$04
    .byte $01,$07,$06,$04,$02,$00,$07,$06
    .byte $05,$03,$03,$02,$01,$01,$00,$00
    .byte $00,$00,$00,$01,$01,$02,$03,$03
    .byte $05,$06,$07,$00,$02,$04,$06,$07
    .byte $01,$04,$06,$00,$02,$05,$07,$02
    .byte $05,$07,$02,$05,$00,$03,$06,$01
    .byte $03,$06,$01,$04,$07,$02,$05,$00
    .byte $02,$05,$00,$02,$05,$07,$01,$03
    .byte $06,$00,$01,$03,$05,$07,$00,$01
    .byte $02,$04,$04,$05,$06,$06,$07,$07
    .byte $07,$07,$07,$06,$06,$05,$04,$04
    .byte $02,$01,$00,$07,$05,$03,$01,$00
    .byte $06,$03,$01,$07,$05,$02,$00,$05
    .byte $02,$00,$05,$02,$07,$04,$01,$06
    .byte $04,$01,$06,$03,$00,$05,$02,$07
    .byte $05,$02,$07,$05,$02,$00,$06,$04
    .byte $01,$07,$06,$04,$02,$00,$07,$06
    .byte $05,$03,$03,$02,$01,$01,$00,$00
    .byte $00,$00,$00,$01,$01,$02,$03,$03
    .byte $05,$06,$07,$00,$02,$04,$06,$07
    .byte $01,$04,$06,$00,$02,$05,$07,$02
    .byte $05,$07,$02,$05,$00,$03,$06,$01

sintec_screen:
    .byte $80,$80,$90,$90,$90,$A0,$A0,$B0
    .byte $B0,$B0,$C0,$C0,$C0,$C0,$D0,$D0
    .byte $D0,$E0,$E0,$E0,$E0,$E0,$F0,$F0
    .byte $F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0
    .byte $F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0
    .byte $F0,$F0,$F0,$E0,$E0,$E0,$E0,$E0
    .byte $D0,$D0,$D0,$C0,$C0,$C0,$C0,$B0
    .byte $B0,$B0,$A0,$A0,$90,$90,$90,$80
    .byte $80,$80,$70,$70,$70,$60,$60,$50
    .byte $50,$50,$40,$40,$40,$40,$30,$30
    .byte $30,$20,$20,$20,$20,$20,$10,$10
    .byte $10,$10,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$10,$20,$20,$20,$20,$20
    .byte $30,$30,$30,$40,$40,$40,$40,$50
    .byte $50,$50,$60,$60,$70,$70,$70,$80
    .byte $80,$80,$90,$90,$90,$A0,$A0,$B0
    .byte $B0,$B0,$C0,$C0,$C0,$C0,$D0,$D0
    .byte $D0,$E0,$E0,$E0,$E0,$E0,$F0,$F0
    .byte $F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0
    .byte $F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0
    .byte $F0,$F0,$F0,$E0,$E0,$E0,$E0,$E0
    .byte $D0,$D0,$D0,$C0,$C0,$C0,$C0,$B0
    .byte $B0,$B0,$A0,$A0,$90,$90,$90,$80
    .byte $80,$80,$70,$70,$70,$60,$60,$50
    .byte $50,$50,$40,$40,$40,$40,$30,$30
    .byte $30,$20,$20,$20,$20,$20,$10,$10
    .byte $10,$10,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$10,$20,$20,$20,$20,$20
    .byte $30,$30,$30,$40,$40,$40,$40,$50
    .byte $50,$50,$60,$60,$70,$70,$70,$80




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
    :Delay(43) // cycle 1 + 40 : 41

    // leave 2 + 4 + 4 cycles for color change before next line
    lda tmp // 48
    and #$7f
    sta tmp
    tay


    //tax     // 50
    //inx
    //inx
    //ldy #0  // 52

    .break

    .for (var i=0; i<64; i++) {
        lda sintec_screen+i, y
        sta $d018
        lda badline_ysc + $8a + i
        ldx sintec+i+1, y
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
