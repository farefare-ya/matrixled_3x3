# tb/golden_model.py
OP_MOVE  = 0b00
OP_PLACE = 0b01
OP_CLEAR = 0b10
OP_RESET = 0b11

class Matrix3x3GoldenModel:
    def __init__(self):
        self.cursor = 0
        self.led = [0] * 9  # led[0] = LSB, led[8] = MSB

    def apply(self, op):
        if op == OP_RESET or op == OP_CLEAR:
            self.cursor = 0
            self.led = [0] * 9
        elif op == OP_MOVE:
            self.cursor = 0 if self.cursor >= 8 else self.cursor + 1
        elif op == OP_PLACE:
            self.led[self.cursor] = 1

        led_str = "".join(str(b) for b in reversed(self.led))
        return f"{op:02b}_{self.cursor:04b}_{led_str}"

def main():
    gm = Matrix3x3GoldenModel()
    ops = [
        OP_RESET,
        OP_PLACE,                                   # LED 0 -> 1
        OP_MOVE, OP_MOVE, OP_MOVE, OP_MOVE,         # cursor -> 4
        OP_PLACE,                                   # LED 4 -> 1
        OP_MOVE, OP_MOVE, OP_MOVE, OP_MOVE,         # cursor -> 8
        OP_PLACE,                                   # LED 8 -> 1
        OP_MOVE,                                    # wrap cursor 8 -> 0
        OP_PLACE,                                   # re-latch LED 0 (stays 1)
        OP_CLEAR,                                   # clear all LEDs & cursor -> 0
        OP_MOVE, OP_PLACE                           # cursor -> 1, LED 1 -> 1
    ]

    with open("golden_vectors.mem", "w") as f:
        for op in ops:
            f.write(gm.apply(op) + "\n")

    print(f"Generated {len(ops)} vectors in tb/golden_vectors.mem")

    # Jejak eksekusi 17 iterasi loop (format output: {op[1:0]}_{cursor[3:0]}_{led[8:0]}):
    # Iterasi  0: OP_RESET (11) -> cursor = 0,     led[0..8] = 0          => 11_0000_000000000
    # Iterasi  1: OP_PLACE (01) -> cursor = 0,     led[0]    = 1          => 01_0000_000000001
    # Iterasi  2: OP_MOVE  (00) -> cursor = 0 -> 1                        => 00_0001_000000001
    # Iterasi  3: OP_MOVE  (00) -> cursor = 1 -> 2                        => 00_0010_000000001
    # Iterasi  4: OP_MOVE  (00) -> cursor = 2 -> 3                        => 00_0011_000000001
    # Iterasi  5: OP_MOVE  (00) -> cursor = 3 -> 4                        => 00_0100_000000001
    # Iterasi  6: OP_PLACE (01) -> cursor = 4,     led[4]    = 1          => 01_0100_000010001
    # Iterasi  7: OP_MOVE  (00) -> cursor = 4 -> 5                        => 00_0101_000010001
    # Iterasi  8: OP_MOVE  (00) -> cursor = 5 -> 6                        => 00_0110_000010001
    # Iterasi  9: OP_MOVE  (00) -> cursor = 6 -> 7                        => 00_0111_000010001
    # Iterasi 10: OP_MOVE  (00) -> cursor = 7 -> 8                        => 00_1000_000010001
    # Iterasi 11: OP_PLACE (01) -> cursor = 8,     led[8]    = 1          => 01_1000_100010001
    # Iterasi 12: OP_MOVE  (00) -> cursor = 8 -> 0 (wrap-around)          => 00_0000_100010001
    # Iterasi 13: OP_PLACE (01) -> cursor = 0,     led[0]    = 1 (tetap)  => 01_0000_100010001
    # Iterasi 14: OP_CLEAR (10) -> cursor = 0,     led[0..8] = 0          => 10_0000_000000000
    # Iterasi 15: OP_MOVE  (00) -> cursor = 0 -> 1                        => 00_0001_000000000
    # Iterasi 16: OP_PLACE (01) -> cursor = 1,     led[1]    = 1          => 01_0001_000000010

if __name__ == "__main__":
    main()