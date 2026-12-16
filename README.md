# Matrix 3x3 Latch Bit-Shifter Controller (`matrix3x3_latch_core`)

Perancangan, verifikasi simulasi, implementasi FPGA, dan alur RTL-to-GDSII untuk pengendali *latch bit-shifter* matriks LED 3x3 menggunakan SystemVerilog, Intel Quartus Prime, dan LibreLane.

Proyek ini merupakan Tugas Besar mata kuliah **Aplikasi Sistem Digital (ACK3DAB3)**, Program Studi S1 Teknik Komputer, Fakultas Teknik Elektro, Telkom University (2026).

---

## Ringkasan Proyek

Repositori ini berisi satu kode RTL inti yang portabel (`src/matrix3x3_latch_core.sv`), bebas primitif vendor, dan bebas *inferred latch*. Inti RTL yang sama diverifikasi secara simulasi terhadap *golden model* Python, dikompilasi ke target FPGA Intel Cyclone V (`5CSEMA5F31C6`) melalui *wrapper* dengan *debouncer*, serta dikeraskan (*hardening*) langsung menjadi tata letak fisik GDSII pada PDK terbuka SkyWater `sky130A` menggunakan LibreLane.

### Tim Penyusun

| Nama | NIM | Peran |
| :--- | :--- | :--- |
| Muhammad Rizal Lisanuddien Al Faqih | 101032400102 | RTL Designer |
| I Made Sri Janardana Jaya Swari | 101032400013 | Verification Engineer |
| Muhammad Rizqul Fauzan | 101032400208 | Physical Designer |

---

## Arsitektur dan Spesifikasi

Sistem dibagi menjadi dua lapisan utama:

1. **Modul Inti Portabel (`src/matrix3x3_latch_core.sv`)**
   - Mengendalikan 9 LED (`led_state[8:0]`) dalam urutan *row-major* dan penunjuk kursor 4-bit (`cursor_idx[3:0]`, rentang 0-8).
   - Menggunakan arsitektur *two-process* FSM (`always_comb` dan `always_ff`) dengan 4 *state* bertipe `enum`:
     - `S_IDLE` (`2'd0`): Menunggu pulsa aksi.
     - `S_MOVE` (`2'd1`): Menggeser `cursor_idx` maju 1 langkah dengan *wrap-around* (`8 -> 0`).
     - `S_LATCH_1` (`2'd2`): Mengunci nilai `1'b1` pada `led_state[cursor_idx]` secara idempoten.
     - `S_CLEAR` (`2'd3`): Mengosongkan `led_state` ke `9'b0` dan mengembalikan `cursor_idx` ke `4'd0`.
   - Prioritas masukan sinkron ketika aktif bersamaan: `rst_n == 0` > `clear_pulse` > `place1_pulse` > `move_pulse`.
   - Latensi eksekusi deterministik sebesar 2 siklus *clock* per aksi.

2. **Wrapper FPGA (`fpga/matrix3x3_fpga_top.sv` dan `fpga/btn_debounce_pulse.sv`)**
   - Menginstansiasi tiga modul `btn_debounce_pulse` (*2-FF synchronizer*, pencacah stabilitas `DEBOUNCE_CYCLES`, dan *rising-edge one-shot*) untuk mengondisikan tombol mentah sebelum diteruskan ke `matrix3x3_latch_core`.
   - Target perangkat: Intel Cyclone V `5CSEMA5F31C6`, *clock* 50 MHz (`PIN_AF14`), standar I/O `3.3-V LVTTL` (18 pin fungsional).

### Antarmuka Port Modul Inti (`matrix3x3_latch_core`)

| Port | Arah | Lebar | Deskripsi |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1 | Sinyal *clock* sistem (aktif tepi naik) |
| `rst_n` | Input | 1 | Reset sinkron *active-low* |
| `move_pulse` | Input | 1 | Pulsa 1 siklus untuk menggeser kursor (`0..8`, *wrap*) |
| `place1_pulse` | Input | 1 | Pulsa 1 siklus untuk mengunci bit `1` pada posisi kursor |
| `clear_pulse` | Input | 1 | Pulsa 1 siklus untuk mengosongkan seluruh LED dan kursor |
| `cursor_idx` | Output | 4 | Indeks posisi kursor saat ini (`0..8`) |
| `led_state` | Output | 9 | Status 9 LED matriks 3x3 (`0` = padam, `1` = menyala) |

---

## Struktur Repositori

```text
.
├── src/
│   └── matrix3x3_latch_core.sv        # Modul RTL inti portabel (FPGA & ASIC)
├── fpga/
│   ├── btn_debounce_pulse.sv          # Submodul 2-FF synchronizer, debouncer, one-shot
│   ├── matrix3x3_fpga_top.sv          # Wrapper top-level untuk FPGA Cyclone V
│   ├── matrix3x3_fpga_top.qpf         # File proyek Intel Quartus Prime
│   ├── matrix3x3_fpga_top.qsf         # Pemetaan pin dan pengaturan proyek Quartus
│   ├── matrix3x3_fpga_top.sdc         # Batasan pewaktuan (50 MHz)
│   └── *.rpt / *.summary              # Laporan kompilasi, fitter, dan Timing Analyzer
├── tb/
│   ├── golden_model.py                # Model referensi Python (17 vektor uji)
│   ├── golden_vectors.mem             # Vektor biner 15-bit hasil golden_model.py
│   ├── tb_matrix3x3_latch_core.sv     # Self-checking testbench modul inti + FSM coverage
│   └── tb_matrix3x3_fpga_top.sv       # Testbench wrapper FPGA (bounce & glitch test)
├── librelane/
│   ├── config.json                    # Konfigurasi alur RTL-to-GDSII (sky130A, 100 MHz)
│   └── runs/                          # Direktori keluaran eksekusi LibreLane
├── docs/
│   ├── lint.log                       # Log linting Verilator modul inti
│   ├── lint_top.log                   # Log linting Verilator modul wrapper
│   └── evidence/                      # Arsip laporan simulasi, LibreLane, dan versi tool
├── collect_evidence.sh                # Skrip pengumpulan log dan artefak pengujian
└── wave.do                            # Konfigurasi tampilan gelombang simulasi
```

---

## Lingkungan dan Prasyarat

Versi perangkat lunak yang digunakan pada pengujian proyek ini:

- **Linting:** Verilator 5.054
- **Simulasi:** Icarus Verilog 13.0, GTKWave, ModelSim - Intel FPGA Starter Edition 2020.1
- **Golden Model:** Python 3.14.10
- **FPGA Flow:** Intel Quartus Prime 25.1std.0 Lite Edition (Cyclone V)
- **ASIC Flow:** LibreLane v3.0.17 (Docker 29.10.1), PDK SkyWater `sky130A` (`sky130_fd_sc_hd`), KLayout 0.30.14

---

## Cara Menjalankan

### 1. Membangkitkan Vektor Golden Model

```bash
cd tb
python3 golden_model.py
cd ..
```

Perintah ini menghasilkan 17 vektor referensi pada `tb/golden_vectors.mem`.

### 2. Static Linting (Verilator)

```bash
verilator --lint-only -Wall src/matrix3x3_latch_core.sv
verilator --lint-only -Wall src/matrix3x3_latch_core.sv fpga/btn_debounce_pulse.sv fpga/matrix3x3_fpga_top.sv
```

### 3. Simulasi Fungsional (Icarus Verilog dan GTKWave)

Simulasi modul inti (`tb_matrix3x3_latch_core`):

```bash
iverilog -g2012 -o tb/sim.out src/matrix3x3_latch_core.sv tb/tb_matrix3x3_latch_core.sv
vvp tb/sim.out
gtkwave dump.vcd
```

Simulasi *wrapper* FPGA (`tb_matrix3x3_fpga_top`):

```bash
iverilog -g2012 -o tb/sim_top.out src/matrix3x3_latch_core.sv fpga/btn_debounce_pulse.sv fpga/matrix3x3_fpga_top.sv tb/tb_matrix3x3_fpga_top.sv
vvp tb/sim_top.out
gtkwave dump_top.vcd
```

### 4. Kompilasi FPGA (Intel Quartus Prime)

Buka proyek `fpga/matrix3x3_fpga_top.qpf` pada Intel Quartus Prime dan jalankan *Full Compilation*, atau jalankan via CLI:

```bash
quartus_sh --flow compile fpga/matrix3x3_fpga_top
```

### 5. Alur RTL-to-GDSII (LibreLane)

Jalankan alur *hardening* untuk modul inti `matrix3x3_latch_core` menggunakan konfigurasi `librelane/config.json`:

```bash
python3 -m librelane --dockerized librelane/config.json
```

Untuk inspeksi tata letak GDSII akhir:

```bash
klayout librelane/runs/RUN_2026-12-09_04-27-10/final/gds/matrix3x3_latch_core.gds
```

### 6. Pengumpulan Artefak Bukti

```bash
./collect_evidence.sh
```

---

## Ringkasan Hasil Pengujian dan Implementasi

### Verifikasi Fungsional

| Tahap Pengujian | Tool | Hasil |
| :--- | :--- | :--- |
| Static Linting (Core & Wrapper) | Verilator 5.054 | 0 error, 0 *inferred latch* |
| Core Testbench (Directed, 17 Golden Vectors, 40 Random Ops) | Icarus Verilog 13.0 & ModelSim 2020.1 | PASS (0 error) |
| Cakupan FSM (`S_IDLE`, `S_MOVE`, `S_LATCH_1`, `S_CLEAR`) | Icarus Verilog 13.0 & ModelSim 2020.1 | 4 / 4 *state* (100%) |
| Wrapper Testbench (Bounce & Glitch Rejection) | Icarus Verilog 13.0 & ModelSim 2020.1 | PASS (0 error) |

### Perbandingan Implementasi FPGA vs. ASIC

| Metrik | FPGA (Cyclone V `5CSEMA5F31C6`) | ASIC (SkyWater `sky130A`) |
| :--- | :--- | :--- |
| Modul Target | `matrix3x3_fpga_top` (wrapper + 3 debouncer + core) | `matrix3x3_latch_core` (inti murni) |
| Target Clock | 50 MHz (`20,0 ns`) | 100 MHz (`10,0 ns`) |
| Sumber Daya Logika | Total: 85 ALM (< 1%), 159 FF; Inti saja: 13,0 ALM, 16-19 FF | Sintesis: 64 sel (17 FF, 47 komb.); Pasca-PnR: 189 sel aktif |
| Pengkodean FSM Sintesis | *One-Hot* 4-bit | *One-Hot* 4-bit |
| Pin I/O | 18 / 457 pin (4%), 3.3-V LVTTL | 18 bit sinyal + `VPWR`/`VGND` |
| Area Fisik | < 1% dari 32.070 ALM | *Die* 100 x 100 um (utilisasi sel aktif 18,73%, 1.266,21 um^2) |
| Worst Setup Slack | `+9,241 ns` (Slow 1100 mV 85 C, TNS = 0) | `+4,0579 ns` (I/O) / `+5,8241 ns` (reg-to-reg, `max_ss`) |
| Worst Hold Slack | `+0,124 ns` (Fast 1100 mV 0 C, TNS = 0) | `+0,1117 ns` (`min_ff_n40C_1v95`, TNS = 0) |
| Frekuensi Maksimum (`Fmax`) | 92,95 MHz (Slow 85 C) / 94,99 MHz (Slow 0 C) | ~168,3 MHz (batas I/O) / ~239,5 MHz (internal reg-to-reg) |
| Daya Tipikal | Orde puluhan-ratusan mW (level chip FPGA) | `176,61 uW` (`nom_tt_025C_1v80`, IR drop maks `0,517 mV`) |
| Verifikasi Signoff | 0 error kompilasi dan STA | 0 DRC (Routing/Magic/KLayout), 0 Antena, 0 XOR, LVS bersih |

---

## Catatan Teknis

- **Temuan Slew pada ASIC:** Pada sudut lambat `ss_100C_1v60`, OpenSTA mencatat 11 *max-slew violations* minor (`0,8557 ns` terhadap batas `0,750 ns`) yang seluruhnya berasal dari satu net (`net18`, keluaran `fanout18/X` dengan *fanout* 10). Seluruh pelanggaran *setup*, *hold*, *max-cap*, DRC, Antena, XOR, dan LVS bernilai 0.
- **Utilisasi Register pada Wrapper FPGA:** Sebagian besar penggunaan ALM dan register pada kompilasi FPGA berasal dari deklarasi `int cnt` (32-bit *signed*) pada tiga instansi `btn_debounce_pulse`. Untuk optimasi lanjutan, lebar pencacah dapat diperkecil menjadi `$clog2(DEBOUNCE_CYCLES)` bit.
