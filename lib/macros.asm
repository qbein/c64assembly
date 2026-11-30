.const SCROLL_Y=$d011
.const SCROLL_X=$d016

/**
 * Change background color if DEBUG is true.
 */
.macro DebugBg(color) {
    .if (DEBUG) {
        lda #color
        sta $d020
    }
}

/**
 * Move line one char to the left.
 * Inserts char in x-registry as new char on line.
 */
.macro MoveChar(line_start) {
    .for(var i=0; i<39; i++) {
        lda line_start+i+1
        sta line_start+i
    }
    
    stx line_start+39
}

.macro Fill(char, screen_address) {
    .var addr = (screen_address == null) ? $0400 : screen_address
    ldx #0
    lda #char
loop: 
    sta addr,x
    sta addr+$100,x
    sta addr+$200,x
    sta addr+$300,x
    dex
    bne loop
}

/**
 * Initialize raster irq as line.
 */
.macro InitIrq(irq_low, irq_high, line) {
    sei

    // disable CIA interrupts:
    lda #%01111111
    sta $dc0d
    sta $dd0d

    // select VIC bank 0 ($0000-$3FFF)
    //lda #%00000011
    //sta $dd00

    // turn screen on, 25-row text mode
    lda #%00011011
    sta $d011

    lda $dc0d
    lda $dd0d
    // standard horizontal scroll
    //lda #%00001000
    //sta $d016 

    lda #line
    sta $d012

    // use hardware vectors for setting interrupt
    lda #irq_low
    sta $fffe
    lda #irq_high
    sta $ffff

    // enable raster IRQ
    lda #%00000001
    sta $d01a

    sta $d019

    // keep IO on, but switch out BASIC+KERNAL
    lda #%00110101
    sta $01

    cli
    jmp *
}

.macro EnableSprites(sprites) {
    lda #sprites
    sta $d015
}