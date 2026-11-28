// Box.asm - Roll No. 2501730120, K = 20
// Start row = K = 20  -> address = SCREEN + 32*20 = 16384 + 640 = 17024
// Height = 20 rows
// Width  = 16 * ((K mod 4) + 1) = 16 * ((20 mod 4) + 1) = 16 pixels = 1 word
// Key pressed -> black box, key released -> box cleared

(MAIN_LOOP)
    @KBD
    D=M
    @DRAW
    D;JNE
    // key not pressed -> fill value = 0 (white)
    @color
    M=0
    @PAINT
    0;JMP

(DRAW)
    // key pressed -> fill value = -1 (black)
    @color
    M=-1

(PAINT)
    @17024
    D=A
    @addr
    M=D
    @20
    D=A
    @count
    M=D

(ROW_LOOP)
    @color
    D=M
    @addr
    A=M
    M=D          // paint one word (16 pixels) of this row

    @32
    D=A
    @addr
    M=D+M        // move to next row

    @count
    M=M-1
    D=M
    @ROW_LOOP
    D;JGT

    @MAIN_LOOP
    0;JMP
