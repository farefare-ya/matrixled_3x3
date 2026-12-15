// chip_top.sv - PEMBUNGKUS TINGKAT CHIP (eksperimen pad ring, Sky130)
// Core (matrix3x3_latch_core) dipakai apa adanya. File ini hanya menambah sel pad.
// DIHASILKAN oleh gen.py. Nilai pengikat pin kontrol pad (DM, ENABLE_*, dst.) adalah
// perkiraan untuk alur fisik; kebenaran elektriknya belum diverifikasi ke datasheet sky130_fd_io.

module chip_top (
    inout clk_pad,
    inout rst_n_pad,
    inout move_pad,
    inout place1_pad,
    inout clear_pad,
    inout [3:0] cursor_pad,
    inout [8:0] led_pad,
    inout vccd_pad,
    inout vssd_pad,
    inout vddio_pad,
    inout vssio_pad
);

    // sinyal internal antara pad dan core
    wire clk_core, rst_n_core, move_core, place1_core, clear_core;
    wire [3:0] cursor_core;
    wire [8:0] led_core;

    wire pad_clk_tie_hi, pad_clk_tie_lo;
    wire pad_rst_n_tie_hi, pad_rst_n_tie_lo;
    wire pad_move_tie_hi, pad_move_tie_lo;
    wire pad_place1_tie_hi, pad_place1_tie_lo;
    wire pad_clear_tie_hi, pad_clear_tie_lo;
    wire pad_cursor0_tie_hi, pad_cursor0_tie_lo;
    wire pad_cursor1_tie_hi, pad_cursor1_tie_lo;
    wire pad_cursor2_tie_hi, pad_cursor2_tie_lo;
    wire pad_cursor3_tie_hi, pad_cursor3_tie_lo;
    wire pad_led0_tie_hi, pad_led0_tie_lo;
    wire pad_led1_tie_hi, pad_led1_tie_lo;
    wire pad_led2_tie_hi, pad_led2_tie_lo;
    wire pad_led3_tie_hi, pad_led3_tie_lo;
    wire pad_led4_tie_hi, pad_led4_tie_lo;
    wire pad_led5_tie_hi, pad_led5_tie_lo;
    wire pad_led6_tie_hi, pad_led6_tie_lo;
    wire pad_led7_tie_hi, pad_led7_tie_lo;
    wire pad_led8_tie_hi, pad_led8_tie_lo;

    sky130_ef_io__gpiov2_pad_wrapped pad_clk (
        .PAD(clk_pad),
        .DM(3'b001),
        .HLD_H_N(pad_clk_tie_hi),
        .IN(clk_core),
        .INP_DIS(1'b0),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_clk_tie_hi),
        .ENABLE_VDDA_H(pad_clk_tie_hi),
        .ENABLE_INP_H(pad_clk_tie_hi),
        .OE_N(1'b1),
        .TIE_HI_ESD(pad_clk_tie_hi),
        .TIE_LO_ESD(pad_clk_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_clk_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(1'b0)
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_rst_n (
        .PAD(rst_n_pad),
        .DM(3'b001),
        .HLD_H_N(pad_rst_n_tie_hi),
        .IN(rst_n_core),
        .INP_DIS(1'b0),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_rst_n_tie_hi),
        .ENABLE_VDDA_H(pad_rst_n_tie_hi),
        .ENABLE_INP_H(pad_rst_n_tie_hi),
        .OE_N(1'b1),
        .TIE_HI_ESD(pad_rst_n_tie_hi),
        .TIE_LO_ESD(pad_rst_n_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_rst_n_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(1'b0)
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_move (
        .PAD(move_pad),
        .DM(3'b001),
        .HLD_H_N(pad_move_tie_hi),
        .IN(move_core),
        .INP_DIS(1'b0),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_move_tie_hi),
        .ENABLE_VDDA_H(pad_move_tie_hi),
        .ENABLE_INP_H(pad_move_tie_hi),
        .OE_N(1'b1),
        .TIE_HI_ESD(pad_move_tie_hi),
        .TIE_LO_ESD(pad_move_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_move_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(1'b0)
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_place1 (
        .PAD(place1_pad),
        .DM(3'b001),
        .HLD_H_N(pad_place1_tie_hi),
        .IN(place1_core),
        .INP_DIS(1'b0),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_place1_tie_hi),
        .ENABLE_VDDA_H(pad_place1_tie_hi),
        .ENABLE_INP_H(pad_place1_tie_hi),
        .OE_N(1'b1),
        .TIE_HI_ESD(pad_place1_tie_hi),
        .TIE_LO_ESD(pad_place1_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_place1_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(1'b0)
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_clear (
        .PAD(clear_pad),
        .DM(3'b001),
        .HLD_H_N(pad_clear_tie_hi),
        .IN(clear_core),
        .INP_DIS(1'b0),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_clear_tie_hi),
        .ENABLE_VDDA_H(pad_clear_tie_hi),
        .ENABLE_INP_H(pad_clear_tie_hi),
        .OE_N(1'b1),
        .TIE_HI_ESD(pad_clear_tie_hi),
        .TIE_LO_ESD(pad_clear_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_clear_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(1'b0)
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_cursor0 (
        .PAD(cursor_pad[0]),
        .DM(3'b110),
        .HLD_H_N(pad_cursor0_tie_hi),
        .INP_DIS(1'b1),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_cursor0_tie_hi),
        .ENABLE_VDDA_H(pad_cursor0_tie_hi),
        .ENABLE_INP_H(pad_cursor0_tie_hi),
        .OE_N(1'b0),
        .TIE_HI_ESD(pad_cursor0_tie_hi),
        .TIE_LO_ESD(pad_cursor0_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_cursor0_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(cursor_core[0])
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_cursor1 (
        .PAD(cursor_pad[1]),
        .DM(3'b110),
        .HLD_H_N(pad_cursor1_tie_hi),
        .INP_DIS(1'b1),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_cursor1_tie_hi),
        .ENABLE_VDDA_H(pad_cursor1_tie_hi),
        .ENABLE_INP_H(pad_cursor1_tie_hi),
        .OE_N(1'b0),
        .TIE_HI_ESD(pad_cursor1_tie_hi),
        .TIE_LO_ESD(pad_cursor1_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_cursor1_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(cursor_core[1])
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_cursor2 (
        .PAD(cursor_pad[2]),
        .DM(3'b110),
        .HLD_H_N(pad_cursor2_tie_hi),
        .INP_DIS(1'b1),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_cursor2_tie_hi),
        .ENABLE_VDDA_H(pad_cursor2_tie_hi),
        .ENABLE_INP_H(pad_cursor2_tie_hi),
        .OE_N(1'b0),
        .TIE_HI_ESD(pad_cursor2_tie_hi),
        .TIE_LO_ESD(pad_cursor2_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_cursor2_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(cursor_core[2])
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_cursor3 (
        .PAD(cursor_pad[3]),
        .DM(3'b110),
        .HLD_H_N(pad_cursor3_tie_hi),
        .INP_DIS(1'b1),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_cursor3_tie_hi),
        .ENABLE_VDDA_H(pad_cursor3_tie_hi),
        .ENABLE_INP_H(pad_cursor3_tie_hi),
        .OE_N(1'b0),
        .TIE_HI_ESD(pad_cursor3_tie_hi),
        .TIE_LO_ESD(pad_cursor3_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_cursor3_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(cursor_core[3])
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_led0 (
        .PAD(led_pad[0]),
        .DM(3'b110),
        .HLD_H_N(pad_led0_tie_hi),
        .INP_DIS(1'b1),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_led0_tie_hi),
        .ENABLE_VDDA_H(pad_led0_tie_hi),
        .ENABLE_INP_H(pad_led0_tie_hi),
        .OE_N(1'b0),
        .TIE_HI_ESD(pad_led0_tie_hi),
        .TIE_LO_ESD(pad_led0_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_led0_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(led_core[0])
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_led1 (
        .PAD(led_pad[1]),
        .DM(3'b110),
        .HLD_H_N(pad_led1_tie_hi),
        .INP_DIS(1'b1),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_led1_tie_hi),
        .ENABLE_VDDA_H(pad_led1_tie_hi),
        .ENABLE_INP_H(pad_led1_tie_hi),
        .OE_N(1'b0),
        .TIE_HI_ESD(pad_led1_tie_hi),
        .TIE_LO_ESD(pad_led1_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_led1_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(led_core[1])
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_led2 (
        .PAD(led_pad[2]),
        .DM(3'b110),
        .HLD_H_N(pad_led2_tie_hi),
        .INP_DIS(1'b1),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_led2_tie_hi),
        .ENABLE_VDDA_H(pad_led2_tie_hi),
        .ENABLE_INP_H(pad_led2_tie_hi),
        .OE_N(1'b0),
        .TIE_HI_ESD(pad_led2_tie_hi),
        .TIE_LO_ESD(pad_led2_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_led2_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(led_core[2])
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_led3 (
        .PAD(led_pad[3]),
        .DM(3'b110),
        .HLD_H_N(pad_led3_tie_hi),
        .INP_DIS(1'b1),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_led3_tie_hi),
        .ENABLE_VDDA_H(pad_led3_tie_hi),
        .ENABLE_INP_H(pad_led3_tie_hi),
        .OE_N(1'b0),
        .TIE_HI_ESD(pad_led3_tie_hi),
        .TIE_LO_ESD(pad_led3_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_led3_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(led_core[3])
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_led4 (
        .PAD(led_pad[4]),
        .DM(3'b110),
        .HLD_H_N(pad_led4_tie_hi),
        .INP_DIS(1'b1),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_led4_tie_hi),
        .ENABLE_VDDA_H(pad_led4_tie_hi),
        .ENABLE_INP_H(pad_led4_tie_hi),
        .OE_N(1'b0),
        .TIE_HI_ESD(pad_led4_tie_hi),
        .TIE_LO_ESD(pad_led4_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_led4_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(led_core[4])
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_led5 (
        .PAD(led_pad[5]),
        .DM(3'b110),
        .HLD_H_N(pad_led5_tie_hi),
        .INP_DIS(1'b1),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_led5_tie_hi),
        .ENABLE_VDDA_H(pad_led5_tie_hi),
        .ENABLE_INP_H(pad_led5_tie_hi),
        .OE_N(1'b0),
        .TIE_HI_ESD(pad_led5_tie_hi),
        .TIE_LO_ESD(pad_led5_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_led5_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(led_core[5])
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_led6 (
        .PAD(led_pad[6]),
        .DM(3'b110),
        .HLD_H_N(pad_led6_tie_hi),
        .INP_DIS(1'b1),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_led6_tie_hi),
        .ENABLE_VDDA_H(pad_led6_tie_hi),
        .ENABLE_INP_H(pad_led6_tie_hi),
        .OE_N(1'b0),
        .TIE_HI_ESD(pad_led6_tie_hi),
        .TIE_LO_ESD(pad_led6_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_led6_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(led_core[6])
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_led7 (
        .PAD(led_pad[7]),
        .DM(3'b110),
        .HLD_H_N(pad_led7_tie_hi),
        .INP_DIS(1'b1),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_led7_tie_hi),
        .ENABLE_VDDA_H(pad_led7_tie_hi),
        .ENABLE_INP_H(pad_led7_tie_hi),
        .OE_N(1'b0),
        .TIE_HI_ESD(pad_led7_tie_hi),
        .TIE_LO_ESD(pad_led7_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_led7_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(led_core[7])
    );

    sky130_ef_io__gpiov2_pad_wrapped pad_led8 (
        .PAD(led_pad[8]),
        .DM(3'b110),
        .HLD_H_N(pad_led8_tie_hi),
        .INP_DIS(1'b1),
        .IB_MODE_SEL(1'b0),
        .ENABLE_H(pad_led8_tie_hi),
        .ENABLE_VDDA_H(pad_led8_tie_hi),
        .ENABLE_INP_H(pad_led8_tie_hi),
        .OE_N(1'b0),
        .TIE_HI_ESD(pad_led8_tie_hi),
        .TIE_LO_ESD(pad_led8_tie_lo),
        .SLOW(1'b0),
        .VTRIP_SEL(1'b0),
        .HLD_OVR(1'b0),
        .ANALOG_EN(1'b0),
        .ANALOG_SEL(1'b0),
        .ENABLE_VDDIO(1'b1),
        .ENABLE_VSWITCH_H(pad_led8_tie_lo),
        .ANALOG_POL(1'b0),
        .OUT(led_core[8])
    );

    sky130_ef_io__vccd_lvc_pad pad_vccd (.VCCD_PAD(vccd_pad));
    sky130_ef_io__vssd_lvc_pad pad_vssd (.VSSD_PAD(vssd_pad));
    sky130_ef_io__vddio_hvc_pad pad_vddio (.VDDIO_PAD(vddio_pad));
    sky130_ef_io__vssio_hvc_pad pad_vssio (.VSSIO_PAD(vssio_pad));

    matrix3x3_latch_core u_core (
        .clk(clk_core), .rst_n(rst_n_core),
        .move_pulse(move_core), .place1_pulse(place1_core), .clear_pulse(clear_core),
        .cursor_idx(cursor_core), .led_state(led_core)
    );

endmodule
