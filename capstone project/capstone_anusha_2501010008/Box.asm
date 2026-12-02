// Box.asm - Interactive Black Box Renderer
// Roll No: 2501010008 | K = 08
// Box Specifications:
//   - Starting Row: 8 (SCREEN + 8 * 32 = 16384 + 256 = 16640)
//   - Height: 20 rows (rows 8 through 27)
//   - Width: 16 * ((8 mod 4) + 1) = 16 pixels (1 word from left edge)

(MAIN_LOOP)
    // Poll keyboard memory map (RAM[24576])
    @KBD
    D=M
    @SET_WHITE
    D;JEQ           // If no key is pressed (KBD == 0), draw white (0)

(SET_BLACK)
    @color
    M=-1            // -1 (0xFFFF) turns all 16 pixels in a word black
    @DRAW_INIT
    0;JMP

(SET_WHITE)
    @color
    M=0             // 0 (0x0000) turns all 16 pixels in a word white

(DRAW_INIT)
    // Start address = SCREEN (16384) + 8 * 32 (256) = 16640
    @16640
    D=A
    @addr
    M=D

    // Box height = 20 rows
    @20
    D=A
    @rows
    M=D

(DRAW_ROW)
    // Exit drawing loop once all 20 rows are updated
    @rows
    D=M
    @MAIN_LOOP
    D;JEQ

    // Paint Word 0 (columns 0..15)
    @color
    D=M
    @addr
    A=M
    M=D

    // Advance 32 words to reach Word 0 of the next row
    @32
    D=A
    @addr
    M=M+D

    // Decrement row counter and loop
    @rows
    M=M-1
    @DRAW_ROW
    0;JMP
