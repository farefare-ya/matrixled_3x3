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

if __name__ == "__main__":
    main()