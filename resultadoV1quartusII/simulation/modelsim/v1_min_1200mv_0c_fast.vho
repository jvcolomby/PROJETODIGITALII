-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 32-bit"
-- VERSION "Version 13.0.0 Build 156 04/24/2013 SJ Web Edition"

-- DATE "12/12/2026 21:01:39"

-- 
-- Device: Altera EP3C16F484C6 Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIII;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIII.CYCLONEIII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	simon_topv1 IS
    PORT (
	clk : IN std_logic;
	rst : IN std_logic;
	start : IN std_logic;
	key_we : IN std_logic;
	key_addr : IN std_logic_vector(1 DOWNTO 0);
	key_in : IN std_logic_vector(31 DOWNTO 0);
	plaintext : IN std_logic_vector(63 DOWNTO 0);
	ciphertext : OUT std_logic_vector(63 DOWNTO 0);
	done : OUT std_logic
	);
END simon_topv1;

-- Design Ports Information
-- ciphertext[0]	=>  Location: PIN_Y17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[1]	=>  Location: PIN_P15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[2]	=>  Location: PIN_P17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[3]	=>  Location: PIN_E16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[4]	=>  Location: PIN_H17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[5]	=>  Location: PIN_D21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[6]	=>  Location: PIN_A18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[7]	=>  Location: PIN_A13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[8]	=>  Location: PIN_AA17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[9]	=>  Location: PIN_D22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[10]	=>  Location: PIN_F16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[11]	=>  Location: PIN_H16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[12]	=>  Location: PIN_C15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[13]	=>  Location: PIN_N20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[14]	=>  Location: PIN_E14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[15]	=>  Location: PIN_U14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[16]	=>  Location: PIN_AA20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[17]	=>  Location: PIN_T14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[18]	=>  Location: PIN_B20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[19]	=>  Location: PIN_V15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[20]	=>  Location: PIN_N22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[21]	=>  Location: PIN_E22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[22]	=>  Location: PIN_H21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[23]	=>  Location: PIN_J15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[24]	=>  Location: PIN_N18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[25]	=>  Location: PIN_AB19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[26]	=>  Location: PIN_G15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[27]	=>  Location: PIN_M20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[28]	=>  Location: PIN_R22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[29]	=>  Location: PIN_R18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[30]	=>  Location: PIN_B22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[31]	=>  Location: PIN_M19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[32]	=>  Location: PIN_N21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[33]	=>  Location: PIN_C17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[34]	=>  Location: PIN_A20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[35]	=>  Location: PIN_J17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[36]	=>  Location: PIN_K18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[37]	=>  Location: PIN_E21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[38]	=>  Location: PIN_D19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[39]	=>  Location: PIN_F21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[40]	=>  Location: PIN_AA18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[41]	=>  Location: PIN_B13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[42]	=>  Location: PIN_H18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[43]	=>  Location: PIN_D13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[44]	=>  Location: PIN_H14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[45]	=>  Location: PIN_N19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[46]	=>  Location: PIN_K21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[47]	=>  Location: PIN_J22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[48]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[49]	=>  Location: PIN_L15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[50]	=>  Location: PIN_K16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[51]	=>  Location: PIN_H22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[52]	=>  Location: PIN_N14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[53]	=>  Location: PIN_M15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[54]	=>  Location: PIN_G16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[55]	=>  Location: PIN_U22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[56]	=>  Location: PIN_M21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[57]	=>  Location: PIN_J21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[58]	=>  Location: PIN_W22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[59]	=>  Location: PIN_M22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[60]	=>  Location: PIN_L22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[61]	=>  Location: PIN_N16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[62]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[63]	=>  Location: PIN_L16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- done	=>  Location: PIN_G13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[0]	=>  Location: PIN_T2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_G2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst	=>  Location: PIN_G1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[1]	=>  Location: PIN_T1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[2]	=>  Location: PIN_W20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[3]	=>  Location: PIN_F14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[4]	=>  Location: PIN_F20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[5]	=>  Location: PIN_J18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[6]	=>  Location: PIN_D17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[7]	=>  Location: PIN_B10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[8]	=>  Location: PIN_W15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[9]	=>  Location: PIN_F12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[10]	=>  Location: PIN_C20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[11]	=>  Location: PIN_W17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[12]	=>  Location: PIN_J16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[13]	=>  Location: PIN_P14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[14]	=>  Location: PIN_AA19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[15]	=>  Location: PIN_AB20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[16]	=>  Location: PIN_R13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[17]	=>  Location: PIN_B16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[18]	=>  Location: PIN_Y22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[19]	=>  Location: PIN_F22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[20]	=>  Location: PIN_V16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[21]	=>  Location: PIN_P21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[22]	=>  Location: PIN_B21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[23]	=>  Location: PIN_V21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[24]	=>  Location: PIN_C21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[25]	=>  Location: PIN_AA22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[26]	=>  Location: PIN_H19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[27]	=>  Location: PIN_C22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[28]	=>  Location: PIN_H15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[29]	=>  Location: PIN_P16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[30]	=>  Location: PIN_W21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[31]	=>  Location: PIN_M16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[32]	=>  Location: PIN_R21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[33]	=>  Location: PIN_R17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[34]	=>  Location: PIN_T17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[35]	=>  Location: PIN_K17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[36]	=>  Location: PIN_U19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[37]	=>  Location: PIN_B18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[38]	=>  Location: PIN_F19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[39]	=>  Location: PIN_G14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[40]	=>  Location: PIN_AA16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[41]	=>  Location: PIN_R19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[42]	=>  Location: PIN_B9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[43]	=>  Location: PIN_D20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[44]	=>  Location: PIN_Y21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[45]	=>  Location: PIN_R16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[46]	=>  Location: PIN_Y13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[47]	=>  Location: PIN_R20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[48]	=>  Location: PIN_W19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[49]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[50]	=>  Location: PIN_F17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[51]	=>  Location: PIN_U20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[52]	=>  Location: PIN_G17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[53]	=>  Location: PIN_P22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[54]	=>  Location: PIN_T18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[55]	=>  Location: PIN_U21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[56]	=>  Location: PIN_V22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[57]	=>  Location: PIN_R15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[58]	=>  Location: PIN_AA21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[59]	=>  Location: PIN_P20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[60]	=>  Location: PIN_T16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[61]	=>  Location: PIN_R14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[62]	=>  Location: PIN_G18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[63]	=>  Location: PIN_N15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- start	=>  Location: PIN_E12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[0]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_addr[1]	=>  Location: PIN_U13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_we	=>  Location: PIN_E13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_addr[0]	=>  Location: PIN_V14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[1]	=>  Location: PIN_T12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[2]	=>  Location: PIN_H20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[3]	=>  Location: PIN_B15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[4]	=>  Location: PIN_A14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[5]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[6]	=>  Location: PIN_H13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[7]	=>  Location: PIN_F11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[8]	=>  Location: PIN_V13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[9]	=>  Location: PIN_H11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[10]	=>  Location: PIN_AB18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[11]	=>  Location: PIN_T15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[12]	=>  Location: PIN_K15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[13]	=>  Location: PIN_K19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[14]	=>  Location: PIN_A9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[15]	=>  Location: PIN_F13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[16]	=>  Location: PIN_F15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[17]	=>  Location: PIN_B14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[18]	=>  Location: PIN_N17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[19]	=>  Location: PIN_A19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[20]	=>  Location: PIN_A15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[21]	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[22]	=>  Location: PIN_AA11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[23]	=>  Location: PIN_AB11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[24]	=>  Location: PIN_A16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[25]	=>  Location: PIN_AB16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[26]	=>  Location: PIN_G12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[27]	=>  Location: PIN_W14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[28]	=>  Location: PIN_H12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[29]	=>  Location: PIN_E11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[30]	=>  Location: PIN_L21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[31]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF simon_topv1 IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_rst : std_logic;
SIGNAL ww_start : std_logic;
SIGNAL ww_key_we : std_logic;
SIGNAL ww_key_addr : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_key_in : std_logic_vector(31 DOWNTO 0);
SIGNAL ww_plaintext : std_logic_vector(63 DOWNTO 0);
SIGNAL ww_ciphertext : std_logic_vector(63 DOWNTO 0);
SIGNAL ww_done : std_logic;
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \rst~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \key_word_0[0]~1_combout\ : std_logic;
SIGNAL \key_word_0~19_combout\ : std_logic;
SIGNAL \key_word_0~26_combout\ : std_logic;
SIGNAL \key_word_2~23_combout\ : std_logic;
SIGNAL \key_word_2~25_combout\ : std_logic;
SIGNAL \key_word_2~32_combout\ : std_logic;
SIGNAL \key_expansion|k3_out[0]~110_combout\ : std_logic;
SIGNAL \plaintext[0]~input_o\ : std_logic;
SIGNAL \plaintext[1]~input_o\ : std_logic;
SIGNAL \plaintext[7]~input_o\ : std_logic;
SIGNAL \plaintext[9]~input_o\ : std_logic;
SIGNAL \plaintext[13]~input_o\ : std_logic;
SIGNAL \plaintext[16]~input_o\ : std_logic;
SIGNAL \plaintext[25]~input_o\ : std_logic;
SIGNAL \plaintext[26]~input_o\ : std_logic;
SIGNAL \plaintext[27]~input_o\ : std_logic;
SIGNAL \plaintext[30]~input_o\ : std_logic;
SIGNAL \key_word_3[18]~feeder_combout\ : std_logic;
SIGNAL \key_word_3[22]~feeder_combout\ : std_logic;
SIGNAL \ciphertext[0]~output_o\ : std_logic;
SIGNAL \ciphertext[1]~output_o\ : std_logic;
SIGNAL \ciphertext[2]~output_o\ : std_logic;
SIGNAL \ciphertext[3]~output_o\ : std_logic;
SIGNAL \ciphertext[4]~output_o\ : std_logic;
SIGNAL \ciphertext[5]~output_o\ : std_logic;
SIGNAL \ciphertext[6]~output_o\ : std_logic;
SIGNAL \ciphertext[7]~output_o\ : std_logic;
SIGNAL \ciphertext[8]~output_o\ : std_logic;
SIGNAL \ciphertext[9]~output_o\ : std_logic;
SIGNAL \ciphertext[10]~output_o\ : std_logic;
SIGNAL \ciphertext[11]~output_o\ : std_logic;
SIGNAL \ciphertext[12]~output_o\ : std_logic;
SIGNAL \ciphertext[13]~output_o\ : std_logic;
SIGNAL \ciphertext[14]~output_o\ : std_logic;
SIGNAL \ciphertext[15]~output_o\ : std_logic;
SIGNAL \ciphertext[16]~output_o\ : std_logic;
SIGNAL \ciphertext[17]~output_o\ : std_logic;
SIGNAL \ciphertext[18]~output_o\ : std_logic;
SIGNAL \ciphertext[19]~output_o\ : std_logic;
SIGNAL \ciphertext[20]~output_o\ : std_logic;
SIGNAL \ciphertext[21]~output_o\ : std_logic;
SIGNAL \ciphertext[22]~output_o\ : std_logic;
SIGNAL \ciphertext[23]~output_o\ : std_logic;
SIGNAL \ciphertext[24]~output_o\ : std_logic;
SIGNAL \ciphertext[25]~output_o\ : std_logic;
SIGNAL \ciphertext[26]~output_o\ : std_logic;
SIGNAL \ciphertext[27]~output_o\ : std_logic;
SIGNAL \ciphertext[28]~output_o\ : std_logic;
SIGNAL \ciphertext[29]~output_o\ : std_logic;
SIGNAL \ciphertext[30]~output_o\ : std_logic;
SIGNAL \ciphertext[31]~output_o\ : std_logic;
SIGNAL \ciphertext[32]~output_o\ : std_logic;
SIGNAL \ciphertext[33]~output_o\ : std_logic;
SIGNAL \ciphertext[34]~output_o\ : std_logic;
SIGNAL \ciphertext[35]~output_o\ : std_logic;
SIGNAL \ciphertext[36]~output_o\ : std_logic;
SIGNAL \ciphertext[37]~output_o\ : std_logic;
SIGNAL \ciphertext[38]~output_o\ : std_logic;
SIGNAL \ciphertext[39]~output_o\ : std_logic;
SIGNAL \ciphertext[40]~output_o\ : std_logic;
SIGNAL \ciphertext[41]~output_o\ : std_logic;
SIGNAL \ciphertext[42]~output_o\ : std_logic;
SIGNAL \ciphertext[43]~output_o\ : std_logic;
SIGNAL \ciphertext[44]~output_o\ : std_logic;
SIGNAL \ciphertext[45]~output_o\ : std_logic;
SIGNAL \ciphertext[46]~output_o\ : std_logic;
SIGNAL \ciphertext[47]~output_o\ : std_logic;
SIGNAL \ciphertext[48]~output_o\ : std_logic;
SIGNAL \ciphertext[49]~output_o\ : std_logic;
SIGNAL \ciphertext[50]~output_o\ : std_logic;
SIGNAL \ciphertext[51]~output_o\ : std_logic;
SIGNAL \ciphertext[52]~output_o\ : std_logic;
SIGNAL \ciphertext[53]~output_o\ : std_logic;
SIGNAL \ciphertext[54]~output_o\ : std_logic;
SIGNAL \ciphertext[55]~output_o\ : std_logic;
SIGNAL \ciphertext[56]~output_o\ : std_logic;
SIGNAL \ciphertext[57]~output_o\ : std_logic;
SIGNAL \ciphertext[58]~output_o\ : std_logic;
SIGNAL \ciphertext[59]~output_o\ : std_logic;
SIGNAL \ciphertext[60]~output_o\ : std_logic;
SIGNAL \ciphertext[61]~output_o\ : std_logic;
SIGNAL \ciphertext[62]~output_o\ : std_logic;
SIGNAL \ciphertext[63]~output_o\ : std_logic;
SIGNAL \done~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \plaintext[24]~input_o\ : std_logic;
SIGNAL \start~input_o\ : std_logic;
SIGNAL \control_unit|count_rounds[0]~6_combout\ : std_logic;
SIGNAL \rst~input_o\ : std_logic;
SIGNAL \rst~inputclkctrl_outclk\ : std_logic;
SIGNAL \control_unit|Selector2~0_combout\ : std_logic;
SIGNAL \control_unit|present_state.COMPLETE~q\ : std_logic;
SIGNAL \control_unit|count_rounds[0]~7\ : std_logic;
SIGNAL \control_unit|count_rounds[1]~8_combout\ : std_logic;
SIGNAL \control_unit|count_rounds[1]~9\ : std_logic;
SIGNAL \control_unit|count_rounds[2]~10_combout\ : std_logic;
SIGNAL \control_unit|count_rounds[2]~11\ : std_logic;
SIGNAL \control_unit|count_rounds[3]~12_combout\ : std_logic;
SIGNAL \control_unit|count_rounds[3]~13\ : std_logic;
SIGNAL \control_unit|count_rounds[4]~14_combout\ : std_logic;
SIGNAL \control_unit|count_rounds[4]~15\ : std_logic;
SIGNAL \control_unit|count_rounds[5]~16_combout\ : std_logic;
SIGNAL \control_unit|Selector1~2_combout\ : std_logic;
SIGNAL \control_unit|Selector1~3_combout\ : std_logic;
SIGNAL \control_unit|present_state.PROCESSING~q\ : std_logic;
SIGNAL \control_unit|Selector1~0_combout\ : std_logic;
SIGNAL \control_unit|Selector1~1_combout\ : std_logic;
SIGNAL \control_unit|present_state.IDLE~4_combout\ : std_logic;
SIGNAL \control_unit|present_state.IDLE~q\ : std_logic;
SIGNAL \data_right~24_combout\ : std_logic;
SIGNAL \key_in[21]~input_o\ : std_logic;
SIGNAL \key_word_2~22_combout\ : std_logic;
SIGNAL \key_addr[1]~input_o\ : std_logic;
SIGNAL \key_word_2[0]~1_combout\ : std_logic;
SIGNAL \key_word_1~23_combout\ : std_logic;
SIGNAL \key_word_1[0]~2_combout\ : std_logic;
SIGNAL \key_word_0~23_combout\ : std_logic;
SIGNAL \key_word_0[0]~2_combout\ : std_logic;
SIGNAL \data_right~25_combout\ : std_logic;
SIGNAL \key_in[15]~input_o\ : std_logic;
SIGNAL \key_word_0~18_combout\ : std_logic;
SIGNAL \key_word_2~21_combout\ : std_logic;
SIGNAL \key_in[20]~input_o\ : std_logic;
SIGNAL \key_word_1~22_combout\ : std_logic;
SIGNAL \key_in[23]~input_o\ : std_logic;
SIGNAL \key_word_0~25_combout\ : std_logic;
SIGNAL \key_word_2~24_combout\ : std_logic;
SIGNAL \key_word_1~25_combout\ : std_logic;
SIGNAL \key_in[24]~input_o\ : std_logic;
SIGNAL \key_word_1~26_combout\ : std_logic;
SIGNAL \key_in[27]~input_o\ : std_logic;
SIGNAL \key_word_2~28_combout\ : std_logic;
SIGNAL \key_word_1~29_combout\ : std_logic;
SIGNAL \key_word_0~29_combout\ : std_logic;
SIGNAL \key_in[31]~input_o\ : std_logic;
SIGNAL \key_word_0~33_combout\ : std_logic;
SIGNAL \key_in[1]~input_o\ : std_logic;
SIGNAL \key_word_2~8_combout\ : std_logic;
SIGNAL \key_in[7]~input_o\ : std_logic;
SIGNAL \key_word_1~9_combout\ : std_logic;
SIGNAL \key_word_0~9_combout\ : std_logic;
SIGNAL \key_in[10]~input_o\ : std_logic;
SIGNAL \key_word_2~11_combout\ : std_logic;
SIGNAL \key_word_1~12_combout\ : std_logic;
SIGNAL \key_word_0~12_combout\ : std_logic;
SIGNAL \key_in[11]~input_o\ : std_logic;
SIGNAL \key_word_0~13_combout\ : std_logic;
SIGNAL \key_in[12]~input_o\ : std_logic;
SIGNAL \key_word_2~13_combout\ : std_logic;
SIGNAL \key_word_1~14_combout\ : std_logic;
SIGNAL \key_word_3[11]~feeder_combout\ : std_logic;
SIGNAL \key_we~input_o\ : std_logic;
SIGNAL \key_addr[0]~input_o\ : std_logic;
SIGNAL \key_word_1[0]~1_combout\ : std_logic;
SIGNAL \key_word_3[0]~0_combout\ : std_logic;
SIGNAL \key_word_2~12_combout\ : std_logic;
SIGNAL \key_word_1~13_combout\ : std_logic;
SIGNAL \key_in[25]~input_o\ : std_logic;
SIGNAL \key_word_0~27_combout\ : std_logic;
SIGNAL \key_in[29]~input_o\ : std_logic;
SIGNAL \key_word_2~30_combout\ : std_logic;
SIGNAL \key_word_1~31_combout\ : std_logic;
SIGNAL \key_word_0~31_combout\ : std_logic;
SIGNAL \key_word_0~32_combout\ : std_logic;
SIGNAL \key_in[2]~input_o\ : std_logic;
SIGNAL \key_word_2~3_combout\ : std_logic;
SIGNAL \key_word_1~4_combout\ : std_logic;
SIGNAL \key_word_0~4_combout\ : std_logic;
SIGNAL \key_in[5]~input_o\ : std_logic;
SIGNAL \key_word_0~7_combout\ : std_logic;
SIGNAL \key_word_2~6_combout\ : std_logic;
SIGNAL \key_word_1~7_combout\ : std_logic;
SIGNAL \key_in[9]~input_o\ : std_logic;
SIGNAL \key_word_2~10_combout\ : std_logic;
SIGNAL \key_word_1~11_combout\ : std_logic;
SIGNAL \key_word_0~11_combout\ : std_logic;
SIGNAL \key_in[13]~input_o\ : std_logic;
SIGNAL \key_word_2~14_combout\ : std_logic;
SIGNAL \key_word_1~15_combout\ : std_logic;
SIGNAL \key_word_0~15_combout\ : std_logic;
SIGNAL \key_in[14]~input_o\ : std_logic;
SIGNAL \key_word_2~15_combout\ : std_logic;
SIGNAL \key_word_1~16_combout\ : std_logic;
SIGNAL \key_word_3[13]~feeder_combout\ : std_logic;
SIGNAL \key_word_3[9]~feeder_combout\ : std_logic;
SIGNAL \key_in[6]~input_o\ : std_logic;
SIGNAL \key_word_0~8_combout\ : std_logic;
SIGNAL \key_word_3[6]~feeder_combout\ : std_logic;
SIGNAL \key_word_2~7_combout\ : std_logic;
SIGNAL \key_word_1~8_combout\ : std_logic;
SIGNAL \key_word_3[5]~feeder_combout\ : std_logic;
SIGNAL \key_in[3]~input_o\ : std_logic;
SIGNAL \key_word_0~5_combout\ : std_logic;
SIGNAL \key_word_3[3]~feeder_combout\ : std_logic;
SIGNAL \key_word_2~4_combout\ : std_logic;
SIGNAL \key_word_1~5_combout\ : std_logic;
SIGNAL \key_word_3[2]~feeder_combout\ : std_logic;
SIGNAL \key_word_1~33_combout\ : std_logic;
SIGNAL \key_word_3[30]~feeder_combout\ : std_logic;
SIGNAL \key_in[30]~input_o\ : std_logic;
SIGNAL \key_word_2~31_combout\ : std_logic;
SIGNAL \key_word_1~32_combout\ : std_logic;
SIGNAL \key_word_3[29]~feeder_combout\ : std_logic;
SIGNAL \key_in[26]~input_o\ : std_logic;
SIGNAL \key_word_0~28_combout\ : std_logic;
SIGNAL \key_word_3[26]~feeder_combout\ : std_logic;
SIGNAL \key_word_2~27_combout\ : std_logic;
SIGNAL \key_word_1~28_combout\ : std_logic;
SIGNAL \key_word_3[25]~feeder_combout\ : std_logic;
SIGNAL \key_word_2~26_combout\ : std_logic;
SIGNAL \key_word_1~27_combout\ : std_logic;
SIGNAL \key_in[28]~input_o\ : std_logic;
SIGNAL \key_word_2~29_combout\ : std_logic;
SIGNAL \key_word_1~30_combout\ : std_logic;
SIGNAL \key_word_0~30_combout\ : std_logic;
SIGNAL \key_word_3[28]~feeder_combout\ : std_logic;
SIGNAL \key_word_3[24]~feeder_combout\ : std_logic;
SIGNAL \key_in[22]~input_o\ : std_logic;
SIGNAL \key_word_1~24_combout\ : std_logic;
SIGNAL \key_word_3[21]~feeder_combout\ : std_logic;
SIGNAL \key_in[18]~input_o\ : std_logic;
SIGNAL \key_word_2~19_combout\ : std_logic;
SIGNAL \key_word_1~20_combout\ : std_logic;
SIGNAL \key_in[17]~input_o\ : std_logic;
SIGNAL \key_word_2~18_combout\ : std_logic;
SIGNAL \key_word_1~19_combout\ : std_logic;
SIGNAL \key_word_3[17]~feeder_combout\ : std_logic;
SIGNAL \key_word_0~16_combout\ : std_logic;
SIGNAL \key_word_3[14]~feeder_combout\ : std_logic;
SIGNAL \key_word_3[10]~feeder_combout\ : std_logic;
SIGNAL \key_in[8]~input_o\ : std_logic;
SIGNAL \key_word_0~10_combout\ : std_logic;
SIGNAL \key_word_0~14_combout\ : std_logic;
SIGNAL \key_word_3[12]~feeder_combout\ : std_logic;
SIGNAL \key_word_3[8]~feeder_combout\ : std_logic;
SIGNAL \key_word_2~9_combout\ : std_logic;
SIGNAL \key_word_1~10_combout\ : std_logic;
SIGNAL \key_word_3[7]~feeder_combout\ : std_logic;
SIGNAL \key_word_2~5_combout\ : std_logic;
SIGNAL \key_word_1~6_combout\ : std_logic;
SIGNAL \key_word_0~6_combout\ : std_logic;
SIGNAL \key_word_3[4]~feeder_combout\ : std_logic;
SIGNAL \key_in[4]~input_o\ : std_logic;
SIGNAL \key_word_3[1]~feeder_combout\ : std_logic;
SIGNAL \key_word_2~2_combout\ : std_logic;
SIGNAL \key_word_1~3_combout\ : std_logic;
SIGNAL \key_word_0~0_combout\ : std_logic;
SIGNAL \key_expansion|k3_out[0]~108_combout\ : std_logic;
SIGNAL \key_expansion|k3_out[0]~109_combout\ : std_logic;
SIGNAL \key_expansion|k3_out[0]~112_combout\ : std_logic;
SIGNAL \key_expansion|k3_out[0]~111_combout\ : std_logic;
SIGNAL \key_expansion|k3_out[0]~114_combout\ : std_logic;
SIGNAL \key_expansion|k3_out[0]~113_combout\ : std_logic;
SIGNAL \key_expansion|k3_out[0]~115_combout\ : std_logic;
SIGNAL \key_word_3[0]~feeder_combout\ : std_logic;
SIGNAL \key_in[0]~input_o\ : std_logic;
SIGNAL \key_word_2~0_combout\ : std_logic;
SIGNAL \key_word_1~0_combout\ : std_logic;
SIGNAL \key_word_3[31]~feeder_combout\ : std_logic;
SIGNAL \key_word_3[27]~feeder_combout\ : std_logic;
SIGNAL \key_word_3[23]~feeder_combout\ : std_logic;
SIGNAL \key_word_0~22_combout\ : std_logic;
SIGNAL \key_word_3[20]~feeder_combout\ : std_logic;
SIGNAL \key_word_3[16]~feeder_combout\ : std_logic;
SIGNAL \key_in[16]~input_o\ : std_logic;
SIGNAL \key_word_2~17_combout\ : std_logic;
SIGNAL \key_word_1~18_combout\ : std_logic;
SIGNAL \key_in[19]~input_o\ : std_logic;
SIGNAL \key_word_2~20_combout\ : std_logic;
SIGNAL \key_word_1~21_combout\ : std_logic;
SIGNAL \key_word_0~21_combout\ : std_logic;
SIGNAL \key_word_3[19]~feeder_combout\ : std_logic;
SIGNAL \key_word_3[15]~feeder_combout\ : std_logic;
SIGNAL \key_word_2~16_combout\ : std_logic;
SIGNAL \key_word_1~17_combout\ : std_logic;
SIGNAL \key_word_0~17_combout\ : std_logic;
SIGNAL \round_unit|x_out[31]~31_combout\ : std_logic;
SIGNAL \plaintext[63]~input_o\ : std_logic;
SIGNAL \round_unit|x_out[7]~7_combout\ : std_logic;
SIGNAL \plaintext[39]~input_o\ : std_logic;
SIGNAL \round_unit|x_out[15]~15_combout\ : std_logic;
SIGNAL \plaintext[47]~input_o\ : std_logic;
SIGNAL \plaintext[17]~input_o\ : std_logic;
SIGNAL \data_right~17_combout\ : std_logic;
SIGNAL \round_unit|x_out[17]~17_combout\ : std_logic;
SIGNAL \plaintext[49]~input_o\ : std_logic;
SIGNAL \round_unit|x_out[25]~25_combout\ : std_logic;
SIGNAL \plaintext[57]~input_o\ : std_logic;
SIGNAL \key_word_0~3_combout\ : std_logic;
SIGNAL \data_right~1_combout\ : std_logic;
SIGNAL \round_unit|x_out[1]~1_combout\ : std_logic;
SIGNAL \plaintext[33]~input_o\ : std_logic;
SIGNAL \data_right~27_combout\ : std_logic;
SIGNAL \round_unit|x_out[27]~27_combout\ : std_logic;
SIGNAL \plaintext[59]~input_o\ : std_logic;
SIGNAL \plaintext[3]~input_o\ : std_logic;
SIGNAL \data_right~3_combout\ : std_logic;
SIGNAL \round_unit|x_out[3]~3_combout\ : std_logic;
SIGNAL \plaintext[35]~input_o\ : std_logic;
SIGNAL \plaintext[5]~input_o\ : std_logic;
SIGNAL \data_right~5_combout\ : std_logic;
SIGNAL \round_unit|x_out[4]~4_combout\ : std_logic;
SIGNAL \plaintext[36]~input_o\ : std_logic;
SIGNAL \round_unit|x_out[5]~5_combout\ : std_logic;
SIGNAL \plaintext[37]~input_o\ : std_logic;
SIGNAL \round_unit|x_out[6]~6_combout\ : std_logic;
SIGNAL \plaintext[38]~input_o\ : std_logic;
SIGNAL \plaintext[8]~input_o\ : std_logic;
SIGNAL \data_right~8_combout\ : std_logic;
SIGNAL \round_unit|x_out[8]~8_combout\ : std_logic;
SIGNAL \plaintext[40]~input_o\ : std_logic;
SIGNAL \round_unit|x_out[9]~9_combout\ : std_logic;
SIGNAL \plaintext[41]~input_o\ : std_logic;
SIGNAL \plaintext[10]~input_o\ : std_logic;
SIGNAL \data_right~10_combout\ : std_logic;
SIGNAL \round_unit|x_out[10]~10_combout\ : std_logic;
SIGNAL \plaintext[42]~input_o\ : std_logic;
SIGNAL \round_unit|x_out[11]~11_combout\ : std_logic;
SIGNAL \plaintext[43]~input_o\ : std_logic;
SIGNAL \data_right~13_combout\ : std_logic;
SIGNAL \round_unit|x_out[12]~12_combout\ : std_logic;
SIGNAL \plaintext[44]~input_o\ : std_logic;
SIGNAL \round_unit|x_out[13]~13_combout\ : std_logic;
SIGNAL \plaintext[45]~input_o\ : std_logic;
SIGNAL \round_unit|x_out[14]~14_combout\ : std_logic;
SIGNAL \plaintext[46]~input_o\ : std_logic;
SIGNAL \data_right~16_combout\ : std_logic;
SIGNAL \round_unit|x_out[16]~16_combout\ : std_logic;
SIGNAL \plaintext[48]~input_o\ : std_logic;
SIGNAL \key_word_0~20_combout\ : std_logic;
SIGNAL \plaintext[18]~input_o\ : std_logic;
SIGNAL \data_right~18_combout\ : std_logic;
SIGNAL \round_unit|x_out[18]~18_combout\ : std_logic;
SIGNAL \plaintext[50]~input_o\ : std_logic;
SIGNAL \plaintext[20]~input_o\ : std_logic;
SIGNAL \data_right~20_combout\ : std_logic;
SIGNAL \plaintext[19]~input_o\ : std_logic;
SIGNAL \data_right~19_combout\ : std_logic;
SIGNAL \round_unit|x_out[19]~19_combout\ : std_logic;
SIGNAL \plaintext[51]~input_o\ : std_logic;
SIGNAL \round_unit|x_out[20]~20_combout\ : std_logic;
SIGNAL \plaintext[52]~input_o\ : std_logic;
SIGNAL \round_unit|x_out[21]~21_combout\ : std_logic;
SIGNAL \plaintext[53]~input_o\ : std_logic;
SIGNAL \plaintext[23]~input_o\ : std_logic;
SIGNAL \data_right~23_combout\ : std_logic;
SIGNAL \round_unit|x_out[23]~23_combout\ : std_logic;
SIGNAL \plaintext[55]~input_o\ : std_logic;
SIGNAL \round_unit|x_out[24]~24_combout\ : std_logic;
SIGNAL \plaintext[56]~input_o\ : std_logic;
SIGNAL \data_right~26_combout\ : std_logic;
SIGNAL \round_unit|x_out[26]~26_combout\ : std_logic;
SIGNAL \plaintext[58]~input_o\ : std_logic;
SIGNAL \round_unit|x_out[28]~28_combout\ : std_logic;
SIGNAL \plaintext[60]~input_o\ : std_logic;
SIGNAL \plaintext[22]~input_o\ : std_logic;
SIGNAL \data_right~22_combout\ : std_logic;
SIGNAL \key_word_0~24_combout\ : std_logic;
SIGNAL \round_unit|x_out[22]~22_combout\ : std_logic;
SIGNAL \plaintext[54]~input_o\ : std_logic;
SIGNAL \data_right~30_combout\ : std_logic;
SIGNAL \round_unit|x_out[30]~30_combout\ : std_logic;
SIGNAL \plaintext[62]~input_o\ : std_logic;
SIGNAL \round_unit|x_out[0]~0_combout\ : std_logic;
SIGNAL \plaintext[32]~input_o\ : std_logic;
SIGNAL \data_right~0_combout\ : std_logic;
SIGNAL \round_unit|x_out[2]~2_combout\ : std_logic;
SIGNAL \plaintext[34]~input_o\ : std_logic;
SIGNAL \plaintext[2]~input_o\ : std_logic;
SIGNAL \data_right~2_combout\ : std_logic;
SIGNAL \plaintext[4]~input_o\ : std_logic;
SIGNAL \data_right~4_combout\ : std_logic;
SIGNAL \plaintext[6]~input_o\ : std_logic;
SIGNAL \data_right~6_combout\ : std_logic;
SIGNAL \data_right~7_combout\ : std_logic;
SIGNAL \data_right~9_combout\ : std_logic;
SIGNAL \plaintext[11]~input_o\ : std_logic;
SIGNAL \data_right~11_combout\ : std_logic;
SIGNAL \plaintext[12]~input_o\ : std_logic;
SIGNAL \data_right~12_combout\ : std_logic;
SIGNAL \plaintext[14]~input_o\ : std_logic;
SIGNAL \data_right~14_combout\ : std_logic;
SIGNAL \plaintext[15]~input_o\ : std_logic;
SIGNAL \data_right~15_combout\ : std_logic;
SIGNAL \plaintext[21]~input_o\ : std_logic;
SIGNAL \data_right~21_combout\ : std_logic;
SIGNAL \plaintext[28]~input_o\ : std_logic;
SIGNAL \data_right~28_combout\ : std_logic;
SIGNAL \round_unit|x_out[29]~29_combout\ : std_logic;
SIGNAL \plaintext[61]~input_o\ : std_logic;
SIGNAL \plaintext[29]~input_o\ : std_logic;
SIGNAL \data_right~29_combout\ : std_logic;
SIGNAL \plaintext[31]~input_o\ : std_logic;
SIGNAL \data_right~31_combout\ : std_logic;
SIGNAL key_word_3 : std_logic_vector(31 DOWNTO 0);
SIGNAL key_word_2 : std_logic_vector(31 DOWNTO 0);
SIGNAL key_word_1 : std_logic_vector(31 DOWNTO 0);
SIGNAL key_word_0 : std_logic_vector(31 DOWNTO 0);
SIGNAL data_right : std_logic_vector(31 DOWNTO 0);
SIGNAL data_left : std_logic_vector(31 DOWNTO 0);
SIGNAL \control_unit|count_rounds\ : std_logic_vector(5 DOWNTO 0);
SIGNAL \key_expansion|shifted_word\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \key_expansion|k3_out\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \round_unit|x_out\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \ALT_INV_rst~inputclkctrl_outclk\ : std_logic;
SIGNAL \control_unit|ALT_INV_present_state.IDLE~q\ : std_logic;
SIGNAL \control_unit|ALT_INV_present_state.COMPLETE~q\ : std_logic;

BEGIN

ww_clk <= clk;
ww_rst <= rst;
ww_start <= start;
ww_key_we <= key_we;
ww_key_addr <= key_addr;
ww_key_in <= key_in;
ww_plaintext <= plaintext;
ciphertext <= ww_ciphertext;
done <= ww_done;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);

\rst~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \rst~input_o\);
\ALT_INV_rst~inputclkctrl_outclk\ <= NOT \rst~inputclkctrl_outclk\;
\control_unit|ALT_INV_present_state.IDLE~q\ <= NOT \control_unit|present_state.IDLE~q\;
\control_unit|ALT_INV_present_state.COMPLETE~q\ <= NOT \control_unit|present_state.COMPLETE~q\;

-- Location: FF_X30_Y18_N7
\key_word_3[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[18]~feeder_combout\,
	asdata => \key_in[18]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(18));

-- Location: FF_X32_Y21_N31
\key_word_3[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[22]~feeder_combout\,
	asdata => \key_in[22]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(22));

-- Location: FF_X31_Y19_N21
\key_word_0[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~19_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(17));

-- Location: FF_X31_Y19_N13
\key_word_0[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~26_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(24));

-- Location: LCCOMB_X31_Y19_N26
\key_word_0[0]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0[0]~1_combout\ = (\key_we~input_o\ & !\key_addr[0]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \key_we~input_o\,
	datac => \key_addr[0]~input_o\,
	combout => \key_word_0[0]~1_combout\);

-- Location: LCCOMB_X31_Y19_N20
\key_word_0~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~19_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(17)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[17]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \control_unit|present_state.IDLE~q\,
	datac => \key_in[17]~input_o\,
	datad => key_word_1(17),
	combout => \key_word_0~19_combout\);

-- Location: LCCOMB_X31_Y19_N12
\key_word_0~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~26_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_1(24))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[24]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(24),
	datab => \control_unit|present_state.IDLE~q\,
	datac => \key_in[24]~input_o\,
	combout => \key_word_0~26_combout\);

-- Location: FF_X32_Y20_N23
\key_word_2[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~23_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(22));

-- Location: FF_X30_Y18_N27
\key_word_2[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~25_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(24));

-- Location: FF_X30_Y18_N25
\key_word_2[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~32_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(31));

-- Location: LCCOMB_X32_Y20_N22
\key_word_2~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~23_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_3(22)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[22]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \control_unit|present_state.IDLE~q\,
	datac => \key_in[22]~input_o\,
	datad => key_word_3(22),
	combout => \key_word_2~23_combout\);

-- Location: LCCOMB_X30_Y18_N26
\key_word_2~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~25_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(24))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[24]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(24),
	datab => \key_in[24]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~25_combout\);

-- Location: LCCOMB_X30_Y18_N24
\key_word_2~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~32_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_3(31)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[31]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[31]~input_o\,
	datab => key_word_3(31),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~32_combout\);

-- Location: LCCOMB_X31_Y18_N18
\key_expansion|k3_out[0]~110\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out[0]~110_combout\ = (\control_unit|count_rounds\(2) & (!\control_unit|count_rounds\(3) & (!\control_unit|count_rounds\(1)))) # (!\control_unit|count_rounds\(2) & ((\control_unit|count_rounds\(4) & ((\control_unit|count_rounds\(1)))) # 
-- (!\control_unit|count_rounds\(4) & (\control_unit|count_rounds\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110000011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|count_rounds\(3),
	datab => \control_unit|count_rounds\(1),
	datac => \control_unit|count_rounds\(2),
	datad => \control_unit|count_rounds\(4),
	combout => \key_expansion|k3_out[0]~110_combout\);

-- Location: LCCOMB_X32_Y21_N12
\key_expansion|shifted_word[3]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(3) = key_word_3(7) $ (key_word_1(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_3(7),
	datad => key_word_1(4),
	combout => \key_expansion|shifted_word\(3));

-- Location: LCCOMB_X31_Y20_N16
\key_expansion|shifted_word[18]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(18) = key_word_3(22) $ (key_word_1(19))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_3(22),
	datad => key_word_1(19),
	combout => \key_expansion|shifted_word\(18));

-- Location: LCCOMB_X31_Y20_N22
\key_expansion|shifted_word[20]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(20) = key_word_1(21) $ (key_word_3(24))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(21),
	datad => key_word_3(24),
	combout => \key_expansion|shifted_word\(20));

-- Location: LCCOMB_X29_Y18_N8
\key_expansion|shifted_word[22]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(22) = key_word_3(26) $ (key_word_1(23))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_3(26),
	datad => key_word_1(23),
	combout => \key_expansion|shifted_word\(22));

-- Location: LCCOMB_X31_Y20_N20
\key_expansion|k3_out[18]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(18) = key_word_1(18) $ (key_word_3(21) $ (key_word_0(18) $ (!\key_expansion|shifted_word\(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(18),
	datab => key_word_3(21),
	datac => key_word_0(18),
	datad => \key_expansion|shifted_word\(18),
	combout => \key_expansion|k3_out\(18));

-- Location: LCCOMB_X32_Y21_N28
\key_expansion|k3_out[22]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(22) = key_word_1(22) $ (key_word_3(25) $ (key_word_0(22) $ (!\key_expansion|shifted_word\(22))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(22),
	datab => key_word_3(25),
	datac => key_word_0(22),
	datad => \key_expansion|shifted_word\(22),
	combout => \key_expansion|k3_out\(22));

-- Location: IOIBUF_X0_Y14_N15
\plaintext[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(0),
	o => \plaintext[0]~input_o\);

-- Location: IOIBUF_X0_Y14_N22
\plaintext[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(1),
	o => \plaintext[1]~input_o\);

-- Location: IOIBUF_X16_Y29_N22
\plaintext[7]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(7),
	o => \plaintext[7]~input_o\);

-- Location: IOIBUF_X28_Y29_N22
\plaintext[9]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(9),
	o => \plaintext[9]~input_o\);

-- Location: IOIBUF_X41_Y2_N8
\plaintext[13]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(13),
	o => \plaintext[13]~input_o\);

-- Location: IOIBUF_X30_Y0_N29
\plaintext[16]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(16),
	o => \plaintext[16]~input_o\);

-- Location: IOIBUF_X41_Y2_N22
\plaintext[25]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(25),
	o => \plaintext[25]~input_o\);

-- Location: IOIBUF_X41_Y23_N22
\plaintext[26]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(26),
	o => \plaintext[26]~input_o\);

-- Location: IOIBUF_X41_Y26_N22
\plaintext[27]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(27),
	o => \plaintext[27]~input_o\);

-- Location: IOIBUF_X41_Y5_N1
\plaintext[30]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(30),
	o => \plaintext[30]~input_o\);

-- Location: LCCOMB_X30_Y18_N6
\key_word_3[18]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[18]~feeder_combout\ = \key_expansion|k3_out\(18)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(18),
	combout => \key_word_3[18]~feeder_combout\);

-- Location: LCCOMB_X32_Y21_N30
\key_word_3[22]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[22]~feeder_combout\ = \key_expansion|k3_out\(22)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(22),
	combout => \key_word_3[22]~feeder_combout\);

-- Location: IOOBUF_X35_Y0_N2
\ciphertext[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(0),
	devoe => ww_devoe,
	o => \ciphertext[0]~output_o\);

-- Location: IOOBUF_X41_Y6_N23
\ciphertext[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(1),
	devoe => ww_devoe,
	o => \ciphertext[1]~output_o\);

-- Location: IOOBUF_X41_Y7_N9
\ciphertext[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(2),
	devoe => ww_devoe,
	o => \ciphertext[2]~output_o\);

-- Location: IOOBUF_X39_Y29_N9
\ciphertext[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(3),
	devoe => ww_devoe,
	o => \ciphertext[3]~output_o\);

-- Location: IOOBUF_X41_Y25_N2
\ciphertext[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(4),
	devoe => ww_devoe,
	o => \ciphertext[4]~output_o\);

-- Location: IOOBUF_X41_Y24_N2
\ciphertext[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(5),
	devoe => ww_devoe,
	o => \ciphertext[5]~output_o\);

-- Location: IOOBUF_X32_Y29_N16
\ciphertext[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(6),
	devoe => ww_devoe,
	o => \ciphertext[6]~output_o\);

-- Location: IOOBUF_X21_Y29_N2
\ciphertext[7]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(7),
	devoe => ww_devoe,
	o => \ciphertext[7]~output_o\);

-- Location: IOOBUF_X28_Y0_N9
\ciphertext[8]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(8),
	devoe => ww_devoe,
	o => \ciphertext[8]~output_o\);

-- Location: IOOBUF_X41_Y24_N9
\ciphertext[9]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(9),
	devoe => ww_devoe,
	o => \ciphertext[9]~output_o\);

-- Location: IOOBUF_X39_Y29_N2
\ciphertext[10]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(10),
	devoe => ww_devoe,
	o => \ciphertext[10]~output_o\);

-- Location: IOOBUF_X41_Y24_N16
\ciphertext[11]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(11),
	devoe => ww_devoe,
	o => \ciphertext[11]~output_o\);

-- Location: IOOBUF_X28_Y29_N9
\ciphertext[12]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(12),
	devoe => ww_devoe,
	o => \ciphertext[12]~output_o\);

-- Location: IOOBUF_X41_Y12_N16
\ciphertext[13]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(13),
	devoe => ww_devoe,
	o => \ciphertext[13]~output_o\);

-- Location: IOOBUF_X28_Y29_N16
\ciphertext[14]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(14),
	devoe => ww_devoe,
	o => \ciphertext[14]~output_o\);

-- Location: IOOBUF_X39_Y0_N23
\ciphertext[15]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(15),
	devoe => ww_devoe,
	o => \ciphertext[15]~output_o\);

-- Location: IOOBUF_X37_Y0_N23
\ciphertext[16]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(16),
	devoe => ww_devoe,
	o => \ciphertext[16]~output_o\);

-- Location: IOOBUF_X32_Y0_N16
\ciphertext[17]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(17),
	devoe => ww_devoe,
	o => \ciphertext[17]~output_o\);

-- Location: IOOBUF_X35_Y29_N9
\ciphertext[18]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(18),
	devoe => ww_devoe,
	o => \ciphertext[18]~output_o\);

-- Location: IOOBUF_X32_Y0_N30
\ciphertext[19]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(19),
	devoe => ww_devoe,
	o => \ciphertext[19]~output_o\);

-- Location: IOOBUF_X41_Y13_N16
\ciphertext[20]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(20),
	devoe => ww_devoe,
	o => \ciphertext[20]~output_o\);

-- Location: IOOBUF_X41_Y23_N16
\ciphertext[21]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(21),
	devoe => ww_devoe,
	o => \ciphertext[21]~output_o\);

-- Location: IOOBUF_X41_Y21_N23
\ciphertext[22]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(22),
	devoe => ww_devoe,
	o => \ciphertext[22]~output_o\);

-- Location: IOOBUF_X41_Y19_N23
\ciphertext[23]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(23),
	devoe => ww_devoe,
	o => \ciphertext[23]~output_o\);

-- Location: IOOBUF_X41_Y13_N23
\ciphertext[24]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(24),
	devoe => ww_devoe,
	o => \ciphertext[24]~output_o\);

-- Location: IOOBUF_X35_Y0_N16
\ciphertext[25]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(25),
	devoe => ww_devoe,
	o => \ciphertext[25]~output_o\);

-- Location: IOOBUF_X39_Y29_N30
\ciphertext[26]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(26),
	devoe => ww_devoe,
	o => \ciphertext[26]~output_o\);

-- Location: IOOBUF_X41_Y14_N16
\ciphertext[27]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(27),
	devoe => ww_devoe,
	o => \ciphertext[27]~output_o\);

-- Location: IOOBUF_X41_Y10_N16
\ciphertext[28]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(28),
	devoe => ww_devoe,
	o => \ciphertext[28]~output_o\);

-- Location: IOOBUF_X41_Y9_N23
\ciphertext[29]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(29),
	devoe => ww_devoe,
	o => \ciphertext[29]~output_o\);

-- Location: IOOBUF_X41_Y26_N9
\ciphertext[30]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(30),
	devoe => ww_devoe,
	o => \ciphertext[30]~output_o\);

-- Location: IOOBUF_X41_Y14_N9
\ciphertext[31]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_right(31),
	devoe => ww_devoe,
	o => \ciphertext[31]~output_o\);

-- Location: IOOBUF_X41_Y13_N9
\ciphertext[32]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(0),
	devoe => ww_devoe,
	o => \ciphertext[32]~output_o\);

-- Location: IOOBUF_X35_Y29_N16
\ciphertext[33]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(1),
	devoe => ww_devoe,
	o => \ciphertext[33]~output_o\);

-- Location: IOOBUF_X35_Y29_N2
\ciphertext[34]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(2),
	devoe => ww_devoe,
	o => \ciphertext[34]~output_o\);

-- Location: IOOBUF_X41_Y24_N23
\ciphertext[35]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(3),
	devoe => ww_devoe,
	o => \ciphertext[35]~output_o\);

-- Location: IOOBUF_X41_Y21_N9
\ciphertext[36]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(4),
	devoe => ww_devoe,
	o => \ciphertext[36]~output_o\);

-- Location: IOOBUF_X41_Y23_N9
\ciphertext[37]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(5),
	devoe => ww_devoe,
	o => \ciphertext[37]~output_o\);

-- Location: IOOBUF_X37_Y29_N30
\ciphertext[38]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(6),
	devoe => ww_devoe,
	o => \ciphertext[38]~output_o\);

-- Location: IOOBUF_X41_Y22_N16
\ciphertext[39]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(7),
	devoe => ww_devoe,
	o => \ciphertext[39]~output_o\);

-- Location: IOOBUF_X35_Y0_N30
\ciphertext[40]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(8),
	devoe => ww_devoe,
	o => \ciphertext[40]~output_o\);

-- Location: IOOBUF_X21_Y29_N9
\ciphertext[41]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(9),
	devoe => ww_devoe,
	o => \ciphertext[41]~output_o\);

-- Location: IOOBUF_X41_Y23_N2
\ciphertext[42]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(10),
	devoe => ww_devoe,
	o => \ciphertext[42]~output_o\);

-- Location: IOOBUF_X23_Y29_N9
\ciphertext[43]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(11),
	devoe => ww_devoe,
	o => \ciphertext[43]~output_o\);

-- Location: IOOBUF_X35_Y29_N30
\ciphertext[44]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(12),
	devoe => ww_devoe,
	o => \ciphertext[44]~output_o\);

-- Location: IOOBUF_X41_Y12_N9
\ciphertext[45]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(13),
	devoe => ww_devoe,
	o => \ciphertext[45]~output_o\);

-- Location: IOOBUF_X41_Y19_N9
\ciphertext[46]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(14),
	devoe => ww_devoe,
	o => \ciphertext[46]~output_o\);

-- Location: IOOBUF_X41_Y19_N2
\ciphertext[47]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(15),
	devoe => ww_devoe,
	o => \ciphertext[47]~output_o\);

-- Location: IOOBUF_X32_Y29_N2
\ciphertext[48]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(16),
	devoe => ww_devoe,
	o => \ciphertext[48]~output_o\);

-- Location: IOOBUF_X41_Y17_N2
\ciphertext[49]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(17),
	devoe => ww_devoe,
	o => \ciphertext[49]~output_o\);

-- Location: IOOBUF_X41_Y20_N9
\ciphertext[50]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(18),
	devoe => ww_devoe,
	o => \ciphertext[50]~output_o\);

-- Location: IOOBUF_X41_Y20_N2
\ciphertext[51]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(19),
	devoe => ww_devoe,
	o => \ciphertext[51]~output_o\);

-- Location: IOOBUF_X41_Y5_N16
\ciphertext[52]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(20),
	devoe => ww_devoe,
	o => \ciphertext[52]~output_o\);

-- Location: IOOBUF_X41_Y7_N23
\ciphertext[53]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(21),
	devoe => ww_devoe,
	o => \ciphertext[53]~output_o\);

-- Location: IOOBUF_X39_Y29_N23
\ciphertext[54]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(22),
	devoe => ww_devoe,
	o => \ciphertext[54]~output_o\);

-- Location: IOOBUF_X41_Y8_N9
\ciphertext[55]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(23),
	devoe => ww_devoe,
	o => \ciphertext[55]~output_o\);

-- Location: IOOBUF_X41_Y14_N23
\ciphertext[56]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(24),
	devoe => ww_devoe,
	o => \ciphertext[56]~output_o\);

-- Location: IOOBUF_X41_Y20_N23
\ciphertext[57]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(25),
	devoe => ww_devoe,
	o => \ciphertext[57]~output_o\);

-- Location: IOOBUF_X41_Y5_N9
\ciphertext[58]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(26),
	devoe => ww_devoe,
	o => \ciphertext[58]~output_o\);

-- Location: IOOBUF_X41_Y13_N2
\ciphertext[59]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(27),
	devoe => ww_devoe,
	o => \ciphertext[59]~output_o\);

-- Location: IOOBUF_X41_Y18_N23
\ciphertext[60]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(28),
	devoe => ww_devoe,
	o => \ciphertext[60]~output_o\);

-- Location: IOOBUF_X41_Y10_N23
\ciphertext[61]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(29),
	devoe => ww_devoe,
	o => \ciphertext[61]~output_o\);

-- Location: IOOBUF_X37_Y29_N23
\ciphertext[62]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(30),
	devoe => ww_devoe,
	o => \ciphertext[62]~output_o\);

-- Location: IOOBUF_X41_Y17_N9
\ciphertext[63]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => data_left(31),
	devoe => ww_devoe,
	o => \ciphertext[63]~output_o\);

-- Location: IOOBUF_X30_Y29_N9
\done~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \control_unit|present_state.COMPLETE~q\,
	devoe => ww_devoe,
	o => \done~output_o\);

-- Location: IOIBUF_X0_Y14_N1
\clk~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G4
\clk~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: IOIBUF_X41_Y26_N15
\plaintext[24]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(24),
	o => \plaintext[24]~input_o\);

-- Location: IOIBUF_X21_Y29_N15
\start~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_start,
	o => \start~input_o\);

-- Location: LCCOMB_X32_Y18_N14
\control_unit|count_rounds[0]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \control_unit|count_rounds[0]~6_combout\ = \control_unit|count_rounds\(0) $ (VCC)
-- \control_unit|count_rounds[0]~7\ = CARRY(\control_unit|count_rounds\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \control_unit|count_rounds\(0),
	datad => VCC,
	combout => \control_unit|count_rounds[0]~6_combout\,
	cout => \control_unit|count_rounds[0]~7\);

-- Location: IOIBUF_X0_Y14_N8
\rst~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst,
	o => \rst~input_o\);

-- Location: CLKCTRL_G2
\rst~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \rst~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \rst~inputclkctrl_outclk\);

-- Location: LCCOMB_X32_Y18_N0
\control_unit|Selector2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \control_unit|Selector2~0_combout\ = (\control_unit|Selector1~1_combout\) # ((!\control_unit|present_state.PROCESSING~q\ & (!\start~input_o\ & \control_unit|present_state.COMPLETE~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.PROCESSING~q\,
	datab => \start~input_o\,
	datac => \control_unit|present_state.COMPLETE~q\,
	datad => \control_unit|Selector1~1_combout\,
	combout => \control_unit|Selector2~0_combout\);

-- Location: FF_X32_Y18_N1
\control_unit|present_state.COMPLETE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \control_unit|Selector2~0_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \control_unit|present_state.COMPLETE~q\);

-- Location: FF_X32_Y18_N15
\control_unit|count_rounds[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \control_unit|count_rounds[0]~6_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sclr => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \control_unit|count_rounds\(0));

-- Location: LCCOMB_X32_Y18_N16
\control_unit|count_rounds[1]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \control_unit|count_rounds[1]~8_combout\ = (\control_unit|count_rounds\(1) & (!\control_unit|count_rounds[0]~7\)) # (!\control_unit|count_rounds\(1) & ((\control_unit|count_rounds[0]~7\) # (GND)))
-- \control_unit|count_rounds[1]~9\ = CARRY((!\control_unit|count_rounds[0]~7\) # (!\control_unit|count_rounds\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \control_unit|count_rounds\(1),
	datad => VCC,
	cin => \control_unit|count_rounds[0]~7\,
	combout => \control_unit|count_rounds[1]~8_combout\,
	cout => \control_unit|count_rounds[1]~9\);

-- Location: FF_X32_Y18_N17
\control_unit|count_rounds[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \control_unit|count_rounds[1]~8_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sclr => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \control_unit|count_rounds\(1));

-- Location: LCCOMB_X32_Y18_N18
\control_unit|count_rounds[2]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \control_unit|count_rounds[2]~10_combout\ = (\control_unit|count_rounds\(2) & (\control_unit|count_rounds[1]~9\ $ (GND))) # (!\control_unit|count_rounds\(2) & (!\control_unit|count_rounds[1]~9\ & VCC))
-- \control_unit|count_rounds[2]~11\ = CARRY((\control_unit|count_rounds\(2) & !\control_unit|count_rounds[1]~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \control_unit|count_rounds\(2),
	datad => VCC,
	cin => \control_unit|count_rounds[1]~9\,
	combout => \control_unit|count_rounds[2]~10_combout\,
	cout => \control_unit|count_rounds[2]~11\);

-- Location: FF_X32_Y18_N19
\control_unit|count_rounds[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \control_unit|count_rounds[2]~10_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sclr => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \control_unit|count_rounds\(2));

-- Location: LCCOMB_X32_Y18_N20
\control_unit|count_rounds[3]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \control_unit|count_rounds[3]~12_combout\ = (\control_unit|count_rounds\(3) & (!\control_unit|count_rounds[2]~11\)) # (!\control_unit|count_rounds\(3) & ((\control_unit|count_rounds[2]~11\) # (GND)))
-- \control_unit|count_rounds[3]~13\ = CARRY((!\control_unit|count_rounds[2]~11\) # (!\control_unit|count_rounds\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \control_unit|count_rounds\(3),
	datad => VCC,
	cin => \control_unit|count_rounds[2]~11\,
	combout => \control_unit|count_rounds[3]~12_combout\,
	cout => \control_unit|count_rounds[3]~13\);

-- Location: FF_X32_Y18_N21
\control_unit|count_rounds[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \control_unit|count_rounds[3]~12_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sclr => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \control_unit|count_rounds\(3));

-- Location: LCCOMB_X32_Y18_N22
\control_unit|count_rounds[4]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \control_unit|count_rounds[4]~14_combout\ = (\control_unit|count_rounds\(4) & (\control_unit|count_rounds[3]~13\ $ (GND))) # (!\control_unit|count_rounds\(4) & (!\control_unit|count_rounds[3]~13\ & VCC))
-- \control_unit|count_rounds[4]~15\ = CARRY((\control_unit|count_rounds\(4) & !\control_unit|count_rounds[3]~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \control_unit|count_rounds\(4),
	datad => VCC,
	cin => \control_unit|count_rounds[3]~13\,
	combout => \control_unit|count_rounds[4]~14_combout\,
	cout => \control_unit|count_rounds[4]~15\);

-- Location: FF_X32_Y18_N23
\control_unit|count_rounds[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \control_unit|count_rounds[4]~14_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sclr => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \control_unit|count_rounds\(4));

-- Location: LCCOMB_X32_Y18_N24
\control_unit|count_rounds[5]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \control_unit|count_rounds[5]~16_combout\ = \control_unit|count_rounds[4]~15\ $ (\control_unit|count_rounds\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \control_unit|count_rounds\(5),
	cin => \control_unit|count_rounds[4]~15\,
	combout => \control_unit|count_rounds[5]~16_combout\);

-- Location: FF_X32_Y18_N25
\control_unit|count_rounds[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \control_unit|count_rounds[5]~16_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sclr => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \control_unit|count_rounds\(5));

-- Location: LCCOMB_X33_Y18_N24
\control_unit|Selector1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \control_unit|Selector1~2_combout\ = (\start~input_o\ & (\control_unit|present_state.IDLE~q\ $ (((!\control_unit|Selector1~1_combout\) # (!\control_unit|present_state.COMPLETE~q\))))) # (!\start~input_o\ & (((\control_unit|present_state.COMPLETE~q\ & 
-- !\control_unit|Selector1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \start~input_o\,
	datab => \control_unit|present_state.IDLE~q\,
	datac => \control_unit|present_state.COMPLETE~q\,
	datad => \control_unit|Selector1~1_combout\,
	combout => \control_unit|Selector1~2_combout\);

-- Location: LCCOMB_X32_Y18_N8
\control_unit|Selector1~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \control_unit|Selector1~3_combout\ = (\control_unit|present_state.PROCESSING~q\ & ((\control_unit|Selector1~2_combout\) # ((!\control_unit|present_state.COMPLETE~q\ & !\control_unit|Selector1~1_combout\)))) # (!\control_unit|present_state.PROCESSING~q\ & 
-- (!\control_unit|present_state.COMPLETE~q\ & (!\control_unit|Selector1~1_combout\ & \control_unit|Selector1~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.COMPLETE~q\,
	datab => \control_unit|Selector1~1_combout\,
	datac => \control_unit|present_state.PROCESSING~q\,
	datad => \control_unit|Selector1~2_combout\,
	combout => \control_unit|Selector1~3_combout\);

-- Location: FF_X32_Y18_N9
\control_unit|present_state.PROCESSING\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \control_unit|Selector1~3_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \control_unit|present_state.PROCESSING~q\);

-- Location: LCCOMB_X32_Y18_N30
\control_unit|Selector1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \control_unit|Selector1~0_combout\ = (\control_unit|count_rounds\(0) & (!\control_unit|count_rounds\(2) & (\control_unit|present_state.PROCESSING~q\ & \control_unit|count_rounds\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|count_rounds\(0),
	datab => \control_unit|count_rounds\(2),
	datac => \control_unit|present_state.PROCESSING~q\,
	datad => \control_unit|count_rounds\(1),
	combout => \control_unit|Selector1~0_combout\);

-- Location: LCCOMB_X32_Y18_N12
\control_unit|Selector1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \control_unit|Selector1~1_combout\ = (\control_unit|count_rounds\(3) & (\control_unit|count_rounds\(5) & (\control_unit|Selector1~0_combout\ & !\control_unit|count_rounds\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|count_rounds\(3),
	datab => \control_unit|count_rounds\(5),
	datac => \control_unit|Selector1~0_combout\,
	datad => \control_unit|count_rounds\(4),
	combout => \control_unit|Selector1~1_combout\);

-- Location: LCCOMB_X32_Y18_N6
\control_unit|present_state.IDLE~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \control_unit|present_state.IDLE~4_combout\ = (\start~input_o\ & ((\control_unit|Selector1~1_combout\ & ((\control_unit|present_state.IDLE~q\))) # (!\control_unit|Selector1~1_combout\ & (!\control_unit|present_state.COMPLETE~q\)))) # (!\start~input_o\ & 
-- (((\control_unit|present_state.IDLE~q\) # (\control_unit|Selector1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001101110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.COMPLETE~q\,
	datab => \start~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	datad => \control_unit|Selector1~1_combout\,
	combout => \control_unit|present_state.IDLE~4_combout\);

-- Location: FF_X32_Y18_N7
\control_unit|present_state.IDLE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \control_unit|present_state.IDLE~4_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \control_unit|present_state.IDLE~q\);

-- Location: LCCOMB_X38_Y18_N0
\data_right~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~24_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(24)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[24]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \plaintext[24]~input_o\,
	datac => data_left(24),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~24_combout\);

-- Location: FF_X38_Y18_N1
\data_right[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~24_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(24));

-- Location: IOIBUF_X23_Y29_N1
\key_in[21]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(21),
	o => \key_in[21]~input_o\);

-- Location: LCCOMB_X30_Y20_N8
\key_word_2~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~22_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(21))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[21]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(21),
	datab => \key_in[21]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~22_combout\);

-- Location: IOIBUF_X30_Y0_N8
\key_addr[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_addr(1),
	o => \key_addr[1]~input_o\);

-- Location: LCCOMB_X31_Y18_N20
\key_word_2[0]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2[0]~1_combout\ = (!\control_unit|present_state.COMPLETE~q\ & ((\control_unit|present_state.IDLE~q\) # ((\key_word_0[0]~1_combout\ & \key_addr[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_word_0[0]~1_combout\,
	datab => \key_addr[1]~input_o\,
	datac => \control_unit|present_state.COMPLETE~q\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2[0]~1_combout\);

-- Location: FF_X30_Y20_N9
\key_word_2[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~22_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(21));

-- Location: LCCOMB_X30_Y20_N14
\key_word_1~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~23_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(21)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[21]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \key_in[21]~input_o\,
	datac => key_word_2(21),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_1~23_combout\);

-- Location: LCCOMB_X31_Y18_N10
\key_word_1[0]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1[0]~2_combout\ = (!\control_unit|present_state.COMPLETE~q\ & ((\control_unit|present_state.IDLE~q\) # ((\key_word_1[0]~1_combout\ & !\key_addr[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_word_1[0]~1_combout\,
	datab => \key_addr[1]~input_o\,
	datac => \control_unit|present_state.COMPLETE~q\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_1[0]~2_combout\);

-- Location: FF_X30_Y20_N15
\key_word_1[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~23_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(21));

-- Location: LCCOMB_X31_Y19_N18
\key_word_0~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~23_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(21)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[21]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \control_unit|present_state.IDLE~q\,
	datac => \key_in[21]~input_o\,
	datad => key_word_1(21),
	combout => \key_word_0~23_combout\);

-- Location: LCCOMB_X31_Y19_N16
\key_word_0[0]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0[0]~2_combout\ = (!\control_unit|present_state.COMPLETE~q\ & ((\control_unit|present_state.IDLE~q\) # ((\key_word_0[0]~1_combout\ & !\key_addr[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_word_0[0]~1_combout\,
	datab => \key_addr[1]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	datad => \control_unit|present_state.COMPLETE~q\,
	combout => \key_word_0[0]~2_combout\);

-- Location: FF_X31_Y19_N19
\key_word_0[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~23_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(21));

-- Location: LCCOMB_X37_Y18_N24
\data_right~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~25_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(25)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[25]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[25]~input_o\,
	datab => data_left(25),
	datac => \control_unit|present_state.IDLE~q\,
	combout => \data_right~25_combout\);

-- Location: FF_X37_Y18_N25
\data_right[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~25_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(25));

-- Location: IOIBUF_X26_Y29_N15
\key_in[15]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(15),
	o => \key_in[15]~input_o\);

-- Location: LCCOMB_X30_Y19_N10
\key_word_0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~18_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(16)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[16]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[16]~input_o\,
	datac => key_word_1(16),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_0~18_combout\);

-- Location: FF_X30_Y19_N11
\key_word_0[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~18_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(16));

-- Location: LCCOMB_X31_Y20_N30
\key_word_2~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~21_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_3(20)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[20]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[20]~input_o\,
	datab => key_word_3(20),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~21_combout\);

-- Location: FF_X31_Y20_N31
\key_word_2[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~21_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(20));

-- Location: IOIBUF_X26_Y29_N22
\key_in[20]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(20),
	o => \key_in[20]~input_o\);

-- Location: LCCOMB_X32_Y19_N14
\key_word_1~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~22_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_2(20))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[20]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datac => key_word_2(20),
	datad => \key_in[20]~input_o\,
	combout => \key_word_1~22_combout\);

-- Location: FF_X32_Y19_N15
\key_word_1[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~22_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(20));

-- Location: IOIBUF_X21_Y0_N15
\key_in[23]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(23),
	o => \key_in[23]~input_o\);

-- Location: LCCOMB_X31_Y19_N10
\key_word_0~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~25_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_1(23))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[23]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(23),
	datab => \key_in[23]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	combout => \key_word_0~25_combout\);

-- Location: FF_X31_Y19_N11
\key_word_0[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~25_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(23));

-- Location: LCCOMB_X29_Y18_N24
\key_word_2~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~24_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_3(23)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[23]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datac => \key_in[23]~input_o\,
	datad => key_word_3(23),
	combout => \key_word_2~24_combout\);

-- Location: FF_X29_Y18_N25
\key_word_2[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~24_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(23));

-- Location: LCCOMB_X28_Y18_N12
\key_word_1~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~25_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(23)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[23]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[23]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	datad => key_word_2(23),
	combout => \key_word_1~25_combout\);

-- Location: FF_X28_Y18_N13
\key_word_1[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~25_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(23));

-- Location: IOIBUF_X30_Y29_N29
\key_in[24]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(24),
	o => \key_in[24]~input_o\);

-- Location: LCCOMB_X30_Y19_N12
\key_word_1~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~26_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_2(24))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[24]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_2(24),
	datac => \key_in[24]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_1~26_combout\);

-- Location: FF_X30_Y19_N13
\key_word_1[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~26_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(24));

-- Location: IOIBUF_X30_Y0_N15
\key_in[27]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(27),
	o => \key_in[27]~input_o\);

-- Location: LCCOMB_X29_Y18_N18
\key_word_2~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~28_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(27))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[27]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_3(27),
	datac => \key_in[27]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~28_combout\);

-- Location: FF_X29_Y18_N19
\key_word_2[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~28_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(27));

-- Location: LCCOMB_X30_Y19_N20
\key_word_1~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~29_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(27)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[27]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \key_in[27]~input_o\,
	datac => key_word_2(27),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_1~29_combout\);

-- Location: FF_X30_Y19_N21
\key_word_1[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~29_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(27));

-- Location: LCCOMB_X30_Y19_N16
\key_word_0~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~29_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_1(27))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[27]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_1(27),
	datac => \key_in[27]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_0~29_combout\);

-- Location: FF_X30_Y19_N17
\key_word_0[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~29_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(27));

-- Location: IOIBUF_X30_Y29_N1
\key_in[31]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(31),
	o => \key_in[31]~input_o\);

-- Location: LCCOMB_X31_Y19_N8
\key_word_0~33\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~33_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_1(31))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[31]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(31),
	datab => \key_in[31]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	combout => \key_word_0~33_combout\);

-- Location: FF_X31_Y19_N9
\key_word_0[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~33_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(31));

-- Location: IOIBUF_X28_Y0_N29
\key_in[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(1),
	o => \key_in[1]~input_o\);

-- Location: LCCOMB_X32_Y21_N18
\key_word_2~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~8_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_3(7)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[7]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[7]~input_o\,
	datab => key_word_3(7),
	datac => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~8_combout\);

-- Location: FF_X32_Y21_N19
\key_word_2[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~8_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(7));

-- Location: IOIBUF_X21_Y29_N29
\key_in[7]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(7),
	o => \key_in[7]~input_o\);

-- Location: LCCOMB_X33_Y21_N6
\key_word_1~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~9_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_2(7))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[7]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_2(7),
	datac => \key_in[7]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_1~9_combout\);

-- Location: FF_X33_Y21_N7
\key_word_1[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~9_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(7));

-- Location: LCCOMB_X30_Y21_N10
\key_word_0~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~9_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(7)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[7]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[7]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	datad => key_word_1(7),
	combout => \key_word_0~9_combout\);

-- Location: FF_X30_Y21_N11
\key_word_0[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~9_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(7));

-- Location: IOIBUF_X32_Y0_N1
\key_in[10]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(10),
	o => \key_in[10]~input_o\);

-- Location: LCCOMB_X33_Y18_N30
\key_word_2~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~11_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(10))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[10]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(10),
	datab => \key_in[10]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~11_combout\);

-- Location: FF_X33_Y18_N31
\key_word_2[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~11_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(10));

-- Location: LCCOMB_X35_Y18_N24
\key_word_1~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~12_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(10)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[10]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[10]~input_o\,
	datab => \control_unit|present_state.IDLE~q\,
	datac => key_word_2(10),
	combout => \key_word_1~12_combout\);

-- Location: FF_X35_Y18_N25
\key_word_1[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~12_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(10));

-- Location: LCCOMB_X32_Y19_N22
\key_word_0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~12_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(10)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[10]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datac => \key_in[10]~input_o\,
	datad => key_word_1(10),
	combout => \key_word_0~12_combout\);

-- Location: FF_X32_Y19_N23
\key_word_0[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~12_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(10));

-- Location: IOIBUF_X32_Y0_N8
\key_in[11]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(11),
	o => \key_in[11]~input_o\);

-- Location: LCCOMB_X35_Y19_N24
\key_word_0~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~13_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(11)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[11]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[11]~input_o\,
	datac => key_word_1(11),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_0~13_combout\);

-- Location: FF_X35_Y19_N25
\key_word_0[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~13_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(11));

-- Location: IOIBUF_X41_Y18_N8
\key_in[12]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(12),
	o => \key_in[12]~input_o\);

-- Location: LCCOMB_X33_Y18_N6
\key_word_2~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~13_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(12))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[12]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(12),
	datab => \control_unit|present_state.IDLE~q\,
	datac => \key_in[12]~input_o\,
	combout => \key_word_2~13_combout\);

-- Location: FF_X33_Y18_N7
\key_word_2[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~13_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(12));

-- Location: LCCOMB_X35_Y18_N4
\key_word_1~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~14_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(12)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[12]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \control_unit|present_state.IDLE~q\,
	datac => \key_in[12]~input_o\,
	datad => key_word_2(12),
	combout => \key_word_1~14_combout\);

-- Location: FF_X35_Y18_N5
\key_word_1[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~14_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(12));

-- Location: LCCOMB_X35_Y18_N28
\key_expansion|shifted_word[11]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(11) = key_word_1(12) $ (key_word_3(15))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_1(12),
	datad => key_word_3(15),
	combout => \key_expansion|shifted_word\(11));

-- Location: LCCOMB_X35_Y18_N16
\key_expansion|k3_out[11]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(11) = key_word_3(14) $ (key_word_0(11) $ (key_word_1(11) $ (!\key_expansion|shifted_word\(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(14),
	datab => key_word_0(11),
	datac => key_word_1(11),
	datad => \key_expansion|shifted_word\(11),
	combout => \key_expansion|k3_out\(11));

-- Location: LCCOMB_X33_Y18_N8
\key_word_3[11]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[11]~feeder_combout\ = \key_expansion|k3_out\(11)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(11),
	combout => \key_word_3[11]~feeder_combout\);

-- Location: IOIBUF_X23_Y29_N15
\key_we~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_we,
	o => \key_we~input_o\);

-- Location: IOIBUF_X30_Y0_N1
\key_addr[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_addr(0),
	o => \key_addr[0]~input_o\);

-- Location: LCCOMB_X31_Y19_N2
\key_word_1[0]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1[0]~1_combout\ = (\key_we~input_o\ & \key_addr[0]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \key_we~input_o\,
	datac => \key_addr[0]~input_o\,
	combout => \key_word_1[0]~1_combout\);

-- Location: LCCOMB_X32_Y18_N2
\key_word_3[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[0]~0_combout\ = (!\control_unit|present_state.COMPLETE~q\ & ((\control_unit|present_state.IDLE~q\) # ((\key_addr[1]~input_o\ & \key_word_1[0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_addr[1]~input_o\,
	datab => \control_unit|present_state.COMPLETE~q\,
	datac => \key_word_1[0]~1_combout\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_3[0]~0_combout\);

-- Location: FF_X33_Y18_N9
\key_word_3[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[11]~feeder_combout\,
	asdata => \key_in[11]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(11));

-- Location: LCCOMB_X33_Y18_N12
\key_word_2~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~12_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(11))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[11]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_3(11),
	datac => \control_unit|present_state.IDLE~q\,
	datad => \key_in[11]~input_o\,
	combout => \key_word_2~12_combout\);

-- Location: FF_X33_Y18_N13
\key_word_2[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~12_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(11));

-- Location: LCCOMB_X35_Y18_N30
\key_word_1~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~13_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(11)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[11]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \key_in[11]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	datad => key_word_2(11),
	combout => \key_word_1~13_combout\);

-- Location: FF_X35_Y18_N31
\key_word_1[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~13_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(11));

-- Location: IOIBUF_X28_Y0_N15
\key_in[25]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(25),
	o => \key_in[25]~input_o\);

-- Location: LCCOMB_X30_Y19_N26
\key_word_0~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~27_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_1(25))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[25]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(25),
	datac => \key_in[25]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_0~27_combout\);

-- Location: FF_X30_Y19_N27
\key_word_0[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~27_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(25));

-- Location: IOIBUF_X21_Y29_N22
\key_in[29]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(29),
	o => \key_in[29]~input_o\);

-- Location: LCCOMB_X31_Y18_N26
\key_word_2~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~30_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(29))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[29]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(29),
	datac => \key_in[29]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~30_combout\);

-- Location: FF_X31_Y18_N27
\key_word_2[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~30_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(29));

-- Location: LCCOMB_X30_Y19_N28
\key_word_1~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~31_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(29)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[29]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[29]~input_o\,
	datab => key_word_2(29),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_1~31_combout\);

-- Location: FF_X30_Y19_N29
\key_word_1[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~31_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(29));

-- Location: LCCOMB_X30_Y19_N14
\key_word_0~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~31_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(29)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[29]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datac => \key_in[29]~input_o\,
	datad => key_word_1(29),
	combout => \key_word_0~31_combout\);

-- Location: FF_X30_Y19_N15
\key_word_0[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~31_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(29));

-- Location: LCCOMB_X31_Y19_N6
\key_word_0~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~32_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(30)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[30]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[30]~input_o\,
	datab => \control_unit|present_state.IDLE~q\,
	datac => key_word_1(30),
	combout => \key_word_0~32_combout\);

-- Location: FF_X31_Y19_N7
\key_word_0[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~32_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(30));

-- Location: IOIBUF_X41_Y22_N1
\key_in[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(2),
	o => \key_in[2]~input_o\);

-- Location: LCCOMB_X31_Y21_N16
\key_word_2~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~3_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(2))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(2),
	datac => \control_unit|present_state.IDLE~q\,
	datad => \key_in[2]~input_o\,
	combout => \key_word_2~3_combout\);

-- Location: FF_X31_Y21_N17
\key_word_2[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~3_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(2));

-- Location: LCCOMB_X30_Y21_N12
\key_word_1~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~4_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(2)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[2]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[2]~input_o\,
	datab => key_word_2(2),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_1~4_combout\);

-- Location: FF_X30_Y21_N13
\key_word_1[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~4_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(2));

-- Location: LCCOMB_X30_Y19_N24
\key_word_0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~4_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(2)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[2]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datab => \key_in[2]~input_o\,
	datad => key_word_1(2),
	combout => \key_word_0~4_combout\);

-- Location: FF_X30_Y19_N25
\key_word_0[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~4_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(2));

-- Location: IOIBUF_X30_Y29_N22
\key_in[5]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(5),
	o => \key_in[5]~input_o\);

-- Location: LCCOMB_X32_Y19_N20
\key_word_0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~7_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_1(5))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[5]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(5),
	datac => \control_unit|present_state.IDLE~q\,
	datad => \key_in[5]~input_o\,
	combout => \key_word_0~7_combout\);

-- Location: FF_X32_Y19_N21
\key_word_0[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~7_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(5));

-- Location: LCCOMB_X32_Y20_N28
\key_word_2~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~6_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(5))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[5]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(5),
	datab => \key_in[5]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~6_combout\);

-- Location: FF_X32_Y20_N29
\key_word_2[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~6_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(5));

-- Location: LCCOMB_X32_Y20_N30
\key_word_1~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~7_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(5)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[5]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \key_in[5]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	datad => key_word_2(5),
	combout => \key_word_1~7_combout\);

-- Location: FF_X32_Y20_N31
\key_word_1[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~7_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(5));

-- Location: IOIBUF_X19_Y29_N29
\key_in[9]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(9),
	o => \key_in[9]~input_o\);

-- Location: LCCOMB_X35_Y18_N8
\key_word_2~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~10_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(9))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[9]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(9),
	datab => \key_in[9]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~10_combout\);

-- Location: FF_X35_Y18_N9
\key_word_2[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~10_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(9));

-- Location: LCCOMB_X35_Y18_N22
\key_word_1~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~11_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(9)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[9]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \key_in[9]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	datad => key_word_2(9),
	combout => \key_word_1~11_combout\);

-- Location: FF_X35_Y18_N23
\key_word_1[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~11_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(9));

-- Location: LCCOMB_X32_Y19_N28
\key_word_0~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~11_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(9)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[9]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[9]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	datad => key_word_1(9),
	combout => \key_word_0~11_combout\);

-- Location: FF_X32_Y19_N29
\key_word_0[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~11_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(9));

-- Location: IOIBUF_X41_Y18_N1
\key_in[13]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(13),
	o => \key_in[13]~input_o\);

-- Location: LCCOMB_X35_Y18_N26
\key_word_2~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~14_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_3(13)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[13]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[13]~input_o\,
	datab => \control_unit|present_state.IDLE~q\,
	datac => key_word_3(13),
	combout => \key_word_2~14_combout\);

-- Location: FF_X35_Y18_N27
\key_word_2[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~14_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(13));

-- Location: LCCOMB_X35_Y18_N14
\key_word_1~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~15_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(13)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[13]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[13]~input_o\,
	datab => \control_unit|present_state.IDLE~q\,
	datac => key_word_2(13),
	combout => \key_word_1~15_combout\);

-- Location: FF_X35_Y18_N15
\key_word_1[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~15_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(13));

-- Location: LCCOMB_X31_Y19_N14
\key_word_0~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~15_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(13)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[13]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \control_unit|present_state.IDLE~q\,
	datac => \key_in[13]~input_o\,
	datad => key_word_1(13),
	combout => \key_word_0~15_combout\);

-- Location: FF_X31_Y19_N15
\key_word_0[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~15_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(13));

-- Location: IOIBUF_X16_Y29_N29
\key_in[14]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(14),
	o => \key_in[14]~input_o\);

-- Location: LCCOMB_X30_Y20_N20
\key_word_2~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~15_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(14))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[14]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(14),
	datab => \key_in[14]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~15_combout\);

-- Location: FF_X30_Y20_N21
\key_word_2[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~15_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(14));

-- Location: LCCOMB_X30_Y20_N4
\key_word_1~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~16_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_2(14))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[14]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_2(14),
	datac => \key_in[14]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_1~16_combout\);

-- Location: FF_X30_Y20_N5
\key_word_1[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~16_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(14));

-- Location: LCCOMB_X30_Y20_N30
\key_expansion|shifted_word[13]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(13) = key_word_1(14) $ (key_word_3(17))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_1(14),
	datad => key_word_3(17),
	combout => \key_expansion|shifted_word\(13));

-- Location: LCCOMB_X31_Y18_N2
\key_expansion|k3_out[13]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(13) = key_word_3(16) $ (key_word_0(13) $ (\key_expansion|shifted_word\(13) $ (!key_word_1(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(16),
	datab => key_word_0(13),
	datac => \key_expansion|shifted_word\(13),
	datad => key_word_1(13),
	combout => \key_expansion|k3_out\(13));

-- Location: LCCOMB_X31_Y18_N22
\key_word_3[13]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[13]~feeder_combout\ = \key_expansion|k3_out\(13)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(13),
	combout => \key_word_3[13]~feeder_combout\);

-- Location: FF_X31_Y18_N23
\key_word_3[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[13]~feeder_combout\,
	asdata => \key_in[13]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(13));

-- Location: LCCOMB_X35_Y18_N20
\key_expansion|shifted_word[9]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(9) = key_word_3(13) $ (key_word_1(10))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_3(13),
	datad => key_word_1(10),
	combout => \key_expansion|shifted_word\(9));

-- Location: LCCOMB_X33_Y18_N28
\key_expansion|k3_out[9]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(9) = key_word_3(12) $ (key_word_1(9) $ (key_word_0(9) $ (!\key_expansion|shifted_word\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(12),
	datab => key_word_1(9),
	datac => key_word_0(9),
	datad => \key_expansion|shifted_word\(9),
	combout => \key_expansion|k3_out\(9));

-- Location: LCCOMB_X33_Y18_N0
\key_word_3[9]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[9]~feeder_combout\ = \key_expansion|k3_out\(9)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(9),
	combout => \key_word_3[9]~feeder_combout\);

-- Location: FF_X33_Y18_N1
\key_word_3[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[9]~feeder_combout\,
	asdata => \key_in[9]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(9));

-- Location: IOIBUF_X28_Y29_N29
\key_in[6]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(6),
	o => \key_in[6]~input_o\);

-- Location: LCCOMB_X31_Y19_N24
\key_word_0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~8_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(6)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[6]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \control_unit|present_state.IDLE~q\,
	datac => \key_in[6]~input_o\,
	datad => key_word_1(6),
	combout => \key_word_0~8_combout\);

-- Location: FF_X31_Y19_N25
\key_word_0[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~8_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(6));

-- Location: LCCOMB_X33_Y21_N0
\key_expansion|shifted_word[6]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(6) = key_word_1(7) $ (key_word_3(10))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(7),
	datad => key_word_3(10),
	combout => \key_expansion|shifted_word\(6));

-- Location: LCCOMB_X33_Y21_N2
\key_expansion|k3_out[6]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(6) = key_word_3(9) $ (key_word_0(6) $ (key_word_1(6) $ (!\key_expansion|shifted_word\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(9),
	datab => key_word_0(6),
	datac => key_word_1(6),
	datad => \key_expansion|shifted_word\(6),
	combout => \key_expansion|k3_out\(6));

-- Location: LCCOMB_X33_Y21_N24
\key_word_3[6]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[6]~feeder_combout\ = \key_expansion|k3_out\(6)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(6),
	combout => \key_word_3[6]~feeder_combout\);

-- Location: FF_X33_Y21_N25
\key_word_3[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[6]~feeder_combout\,
	asdata => \key_in[6]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(6));

-- Location: LCCOMB_X32_Y21_N20
\key_word_2~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~7_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_3(6)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[6]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[6]~input_o\,
	datab => key_word_3(6),
	datac => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~7_combout\);

-- Location: FF_X32_Y21_N21
\key_word_2[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~7_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(6));

-- Location: LCCOMB_X32_Y19_N16
\key_word_1~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~8_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(6)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[6]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datab => \key_in[6]~input_o\,
	datad => key_word_2(6),
	combout => \key_word_1~8_combout\);

-- Location: FF_X32_Y19_N17
\key_word_1[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~8_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(6));

-- Location: LCCOMB_X32_Y19_N18
\key_expansion|shifted_word[5]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(5) = key_word_3(9) $ (key_word_1(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_3(9),
	datad => key_word_1(6),
	combout => \key_expansion|shifted_word\(5));

-- Location: LCCOMB_X32_Y19_N6
\key_expansion|k3_out[5]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(5) = key_word_3(8) $ (key_word_0(5) $ (key_word_1(5) $ (!\key_expansion|shifted_word\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(8),
	datab => key_word_0(5),
	datac => key_word_1(5),
	datad => \key_expansion|shifted_word\(5),
	combout => \key_expansion|k3_out\(5));

-- Location: LCCOMB_X31_Y21_N14
\key_word_3[5]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[5]~feeder_combout\ = \key_expansion|k3_out\(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(5),
	combout => \key_word_3[5]~feeder_combout\);

-- Location: FF_X31_Y21_N15
\key_word_3[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[5]~feeder_combout\,
	asdata => \key_in[5]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(5));

-- Location: IOIBUF_X26_Y29_N29
\key_in[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(3),
	o => \key_in[3]~input_o\);

-- Location: LCCOMB_X31_Y19_N22
\key_word_0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~5_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_1(3))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(3),
	datab => \key_in[3]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	combout => \key_word_0~5_combout\);

-- Location: FF_X31_Y19_N23
\key_word_0[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~5_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(3));

-- Location: LCCOMB_X32_Y21_N22
\key_expansion|k3_out[3]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(3) = \key_expansion|shifted_word\(3) $ (key_word_3(6) $ (key_word_0(3) $ (!key_word_1(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_expansion|shifted_word\(3),
	datab => key_word_3(6),
	datac => key_word_0(3),
	datad => key_word_1(3),
	combout => \key_expansion|k3_out\(3));

-- Location: LCCOMB_X31_Y21_N12
\key_word_3[3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[3]~feeder_combout\ = \key_expansion|k3_out\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(3),
	combout => \key_word_3[3]~feeder_combout\);

-- Location: FF_X31_Y21_N13
\key_word_3[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[3]~feeder_combout\,
	asdata => \key_in[3]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(3));

-- Location: LCCOMB_X31_Y18_N8
\key_word_2~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~4_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_3(3)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[3]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[3]~input_o\,
	datac => key_word_3(3),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~4_combout\);

-- Location: FF_X31_Y18_N9
\key_word_2[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~4_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(3));

-- Location: LCCOMB_X30_Y21_N22
\key_word_1~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~5_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(3)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[3]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datab => \key_in[3]~input_o\,
	datad => key_word_2(3),
	combout => \key_word_1~5_combout\);

-- Location: FF_X30_Y21_N23
\key_word_1[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~5_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(3));

-- Location: LCCOMB_X32_Y21_N26
\key_expansion|shifted_word[2]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(2) = key_word_3(6) $ (key_word_1(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_3(6),
	datad => key_word_1(3),
	combout => \key_expansion|shifted_word\(2));

-- Location: LCCOMB_X31_Y21_N10
\key_expansion|k3_out[2]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(2) = key_word_1(2) $ (key_word_0(2) $ (key_word_3(5) $ (!\key_expansion|shifted_word\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(2),
	datab => key_word_0(2),
	datac => key_word_3(5),
	datad => \key_expansion|shifted_word\(2),
	combout => \key_expansion|k3_out\(2));

-- Location: LCCOMB_X31_Y21_N22
\key_word_3[2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[2]~feeder_combout\ = \key_expansion|k3_out\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(2),
	combout => \key_word_3[2]~feeder_combout\);

-- Location: FF_X31_Y21_N23
\key_word_3[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[2]~feeder_combout\,
	asdata => \key_in[2]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(2));

-- Location: LCCOMB_X30_Y21_N14
\key_word_1~33\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~33_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_2(31))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[31]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_2(31),
	datac => \key_in[31]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_1~33_combout\);

-- Location: FF_X30_Y21_N15
\key_word_1[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~33_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(31));

-- Location: LCCOMB_X31_Y21_N18
\key_expansion|shifted_word[30]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(30) = key_word_3(2) $ (key_word_1(31))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_3(2),
	datad => key_word_1(31),
	combout => \key_expansion|shifted_word\(30));

-- Location: LCCOMB_X30_Y21_N4
\key_expansion|k3_out[30]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(30) = key_word_3(1) $ (key_word_1(30) $ (key_word_0(30) $ (!\key_expansion|shifted_word\(30))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(1),
	datab => key_word_1(30),
	datac => key_word_0(30),
	datad => \key_expansion|shifted_word\(30),
	combout => \key_expansion|k3_out\(30));

-- Location: LCCOMB_X29_Y18_N6
\key_word_3[30]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[30]~feeder_combout\ = \key_expansion|k3_out\(30)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(30),
	combout => \key_word_3[30]~feeder_combout\);

-- Location: IOIBUF_X41_Y18_N15
\key_in[30]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(30),
	o => \key_in[30]~input_o\);

-- Location: FF_X29_Y18_N7
\key_word_3[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[30]~feeder_combout\,
	asdata => \key_in[30]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(30));

-- Location: LCCOMB_X30_Y18_N30
\key_word_2~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~31_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(30))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[30]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_3(30),
	datac => \key_in[30]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~31_combout\);

-- Location: FF_X30_Y18_N31
\key_word_2[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~31_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(30));

-- Location: LCCOMB_X30_Y21_N28
\key_word_1~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~32_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(30)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[30]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[30]~input_o\,
	datac => key_word_2(30),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_1~32_combout\);

-- Location: FF_X30_Y21_N29
\key_word_1[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~32_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(30));

-- Location: LCCOMB_X31_Y21_N28
\key_expansion|shifted_word[29]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(29) = key_word_3(1) $ (key_word_1(30))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_3(1),
	datad => key_word_1(30),
	combout => \key_expansion|shifted_word\(29));

-- Location: LCCOMB_X31_Y18_N12
\key_expansion|k3_out[29]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(29) = key_word_1(29) $ (key_word_3(0) $ (key_word_0(29) $ (!\key_expansion|shifted_word\(29))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(29),
	datab => key_word_3(0),
	datac => key_word_0(29),
	datad => \key_expansion|shifted_word\(29),
	combout => \key_expansion|k3_out\(29));

-- Location: LCCOMB_X31_Y18_N30
\key_word_3[29]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[29]~feeder_combout\ = \key_expansion|k3_out\(29)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(29),
	combout => \key_word_3[29]~feeder_combout\);

-- Location: FF_X31_Y18_N31
\key_word_3[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[29]~feeder_combout\,
	asdata => \key_in[29]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(29));

-- Location: IOIBUF_X26_Y29_N8
\key_in[26]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(26),
	o => \key_in[26]~input_o\);

-- Location: LCCOMB_X31_Y19_N30
\key_word_0~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~28_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(26)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[26]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[26]~input_o\,
	datab => \control_unit|present_state.IDLE~q\,
	datac => key_word_1(26),
	combout => \key_word_0~28_combout\);

-- Location: FF_X31_Y19_N31
\key_word_0[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~28_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(26));

-- Location: LCCOMB_X29_Y18_N28
\key_expansion|shifted_word[26]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(26) = key_word_3(30) $ (key_word_1(27))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(30),
	datad => key_word_1(27),
	combout => \key_expansion|shifted_word\(26));

-- Location: LCCOMB_X29_Y18_N12
\key_expansion|k3_out[26]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(26) = key_word_3(29) $ (key_word_1(26) $ (key_word_0(26) $ (!\key_expansion|shifted_word\(26))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(29),
	datab => key_word_1(26),
	datac => key_word_0(26),
	datad => \key_expansion|shifted_word\(26),
	combout => \key_expansion|k3_out\(26));

-- Location: LCCOMB_X29_Y18_N22
\key_word_3[26]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[26]~feeder_combout\ = \key_expansion|k3_out\(26)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(26),
	combout => \key_word_3[26]~feeder_combout\);

-- Location: FF_X29_Y18_N23
\key_word_3[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[26]~feeder_combout\,
	asdata => \key_in[26]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(26));

-- Location: LCCOMB_X30_Y18_N0
\key_word_2~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~27_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(26))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[26]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_3(26),
	datac => \key_in[26]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~27_combout\);

-- Location: FF_X30_Y18_N1
\key_word_2[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~27_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(26));

-- Location: LCCOMB_X30_Y19_N6
\key_word_1~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~28_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(26)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[26]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \key_in[26]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	datad => key_word_2(26),
	combout => \key_word_1~28_combout\);

-- Location: FF_X30_Y19_N7
\key_word_1[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~28_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(26));

-- Location: LCCOMB_X29_Y18_N14
\key_expansion|shifted_word[25]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(25) = key_word_3(29) $ (key_word_1(26))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_3(29),
	datad => key_word_1(26),
	combout => \key_expansion|shifted_word\(25));

-- Location: LCCOMB_X29_Y18_N10
\key_expansion|k3_out[25]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(25) = key_word_3(28) $ (key_word_0(25) $ (\key_expansion|shifted_word\(25) $ (!key_word_1(25))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(28),
	datab => key_word_0(25),
	datac => \key_expansion|shifted_word\(25),
	datad => key_word_1(25),
	combout => \key_expansion|k3_out\(25));

-- Location: LCCOMB_X29_Y18_N20
\key_word_3[25]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[25]~feeder_combout\ = \key_expansion|k3_out\(25)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(25),
	combout => \key_word_3[25]~feeder_combout\);

-- Location: FF_X29_Y18_N21
\key_word_3[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[25]~feeder_combout\,
	asdata => \key_in[25]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(25));

-- Location: LCCOMB_X29_Y18_N30
\key_word_2~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~26_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(25))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[25]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_3(25),
	datac => \key_in[25]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~26_combout\);

-- Location: FF_X29_Y18_N31
\key_word_2[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~26_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(25));

-- Location: LCCOMB_X29_Y18_N4
\key_word_1~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~27_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(25)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[25]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \key_in[25]~input_o\,
	datac => key_word_2(25),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_1~27_combout\);

-- Location: FF_X32_Y19_N25
\key_word_1[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \key_word_1~27_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => VCC,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(25));

-- Location: IOIBUF_X26_Y29_N1
\key_in[28]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(28),
	o => \key_in[28]~input_o\);

-- Location: LCCOMB_X31_Y18_N0
\key_word_2~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~29_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(28))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[28]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_3(28),
	datac => \key_in[28]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~29_combout\);

-- Location: FF_X31_Y18_N1
\key_word_2[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~29_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(28));

-- Location: LCCOMB_X30_Y19_N18
\key_word_1~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~30_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(28)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[28]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datab => \key_in[28]~input_o\,
	datad => key_word_2(28),
	combout => \key_word_1~30_combout\);

-- Location: FF_X30_Y19_N19
\key_word_1[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~30_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(28));

-- Location: LCCOMB_X31_Y19_N28
\key_word_0~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~30_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_1(28))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[28]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_1(28),
	datac => \control_unit|present_state.IDLE~q\,
	datad => \key_in[28]~input_o\,
	combout => \key_word_0~30_combout\);

-- Location: FF_X31_Y19_N29
\key_word_0[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~30_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(28));

-- Location: LCCOMB_X31_Y18_N14
\key_expansion|k3_out[28]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(28) = key_word_1(29) $ (key_word_3(0) $ (key_word_0(28) $ (!\key_expansion|shifted_word\(27))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(29),
	datab => key_word_3(0),
	datac => key_word_0(28),
	datad => \key_expansion|shifted_word\(27),
	combout => \key_expansion|k3_out\(28));

-- Location: LCCOMB_X31_Y18_N24
\key_word_3[28]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[28]~feeder_combout\ = \key_expansion|k3_out\(28)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \key_expansion|k3_out\(28),
	combout => \key_word_3[28]~feeder_combout\);

-- Location: FF_X31_Y18_N25
\key_word_3[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[28]~feeder_combout\,
	asdata => \key_in[28]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(28));

-- Location: LCCOMB_X32_Y19_N24
\key_expansion|shifted_word[24]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(24) = key_word_1(25) $ (key_word_3(28))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_1(25),
	datad => key_word_3(28),
	combout => \key_expansion|shifted_word\(24));

-- Location: LCCOMB_X32_Y19_N26
\key_expansion|k3_out[24]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(24) = key_word_0(24) $ (key_word_3(27) $ (key_word_1(24) $ (!\key_expansion|shifted_word\(24))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_0(24),
	datab => key_word_3(27),
	datac => key_word_1(24),
	datad => \key_expansion|shifted_word\(24),
	combout => \key_expansion|k3_out\(24));

-- Location: LCCOMB_X31_Y19_N0
\key_word_3[24]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[24]~feeder_combout\ = \key_expansion|k3_out\(24)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(24),
	combout => \key_word_3[24]~feeder_combout\);

-- Location: FF_X31_Y19_N1
\key_word_3[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[24]~feeder_combout\,
	asdata => \key_in[24]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(24));

-- Location: IOIBUF_X21_Y0_N22
\key_in[22]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(22),
	o => \key_in[22]~input_o\);

-- Location: LCCOMB_X32_Y20_N6
\key_word_1~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~24_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_2(22))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[22]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_2(22),
	datab => \control_unit|present_state.IDLE~q\,
	datac => \key_in[22]~input_o\,
	combout => \key_word_1~24_combout\);

-- Location: FF_X32_Y20_N7
\key_word_1[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~24_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(22));

-- Location: LCCOMB_X31_Y20_N24
\key_expansion|shifted_word[21]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(21) = key_word_3(25) $ (key_word_1(22))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_3(25),
	datad => key_word_1(22),
	combout => \key_expansion|shifted_word\(21));

-- Location: LCCOMB_X31_Y20_N0
\key_expansion|k3_out[21]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(21) = key_word_1(21) $ (key_word_3(24) $ (key_word_0(21) $ (!\key_expansion|shifted_word\(21))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(21),
	datab => key_word_3(24),
	datac => key_word_0(21),
	datad => \key_expansion|shifted_word\(21),
	combout => \key_expansion|k3_out\(21));

-- Location: LCCOMB_X31_Y20_N4
\key_word_3[21]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[21]~feeder_combout\ = \key_expansion|k3_out\(21)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(21),
	combout => \key_word_3[21]~feeder_combout\);

-- Location: FF_X31_Y20_N5
\key_word_3[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[21]~feeder_combout\,
	asdata => \key_in[21]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(21));

-- Location: IOIBUF_X41_Y12_N1
\key_in[18]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(18),
	o => \key_in[18]~input_o\);

-- Location: LCCOMB_X30_Y18_N12
\key_word_2~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~19_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(18))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[18]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(18),
	datac => \key_in[18]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~19_combout\);

-- Location: FF_X30_Y18_N13
\key_word_2[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~19_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(18));

-- Location: LCCOMB_X30_Y20_N0
\key_word_1~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~20_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(18)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[18]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[18]~input_o\,
	datac => key_word_2(18),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_1~20_combout\);

-- Location: FF_X30_Y20_N1
\key_word_1[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~20_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(18));

-- Location: LCCOMB_X31_Y20_N26
\key_expansion|shifted_word[17]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(17) = key_word_3(21) $ (key_word_1(18))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_3(21),
	datac => key_word_1(18),
	combout => \key_expansion|shifted_word\(17));

-- Location: IOIBUF_X23_Y29_N29
\key_in[17]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(17),
	o => \key_in[17]~input_o\);

-- Location: LCCOMB_X30_Y20_N18
\key_word_2~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~18_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_3(17)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[17]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datab => \key_in[17]~input_o\,
	datad => key_word_3(17),
	combout => \key_word_2~18_combout\);

-- Location: FF_X30_Y20_N19
\key_word_2[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~18_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(17));

-- Location: LCCOMB_X30_Y20_N22
\key_word_1~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~19_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(17)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[17]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datab => \key_in[17]~input_o\,
	datad => key_word_2(17),
	combout => \key_word_1~19_combout\);

-- Location: FF_X30_Y20_N23
\key_word_1[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~19_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(17));

-- Location: LCCOMB_X31_Y20_N10
\key_expansion|k3_out[17]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(17) = key_word_0(17) $ (key_word_3(20) $ (\key_expansion|shifted_word\(17) $ (!key_word_1(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_0(17),
	datab => key_word_3(20),
	datac => \key_expansion|shifted_word\(17),
	datad => key_word_1(17),
	combout => \key_expansion|k3_out\(17));

-- Location: LCCOMB_X31_Y20_N28
\key_word_3[17]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[17]~feeder_combout\ = \key_expansion|k3_out\(17)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(17),
	combout => \key_word_3[17]~feeder_combout\);

-- Location: FF_X31_Y20_N29
\key_word_3[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[17]~feeder_combout\,
	asdata => \key_in[17]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(17));

-- Location: LCCOMB_X30_Y19_N22
\key_word_0~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~16_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(14)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[14]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datab => \key_in[14]~input_o\,
	datad => key_word_1(14),
	combout => \key_word_0~16_combout\);

-- Location: FF_X30_Y19_N23
\key_word_0[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~16_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(14));

-- Location: LCCOMB_X30_Y18_N2
\key_expansion|shifted_word[14]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(14) = key_word_3(18) $ (key_word_1(15))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(18),
	datad => key_word_1(15),
	combout => \key_expansion|shifted_word\(14));

-- Location: LCCOMB_X30_Y18_N10
\key_expansion|k3_out[14]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(14) = key_word_1(14) $ (key_word_3(17) $ (key_word_0(14) $ (!\key_expansion|shifted_word\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(14),
	datab => key_word_3(17),
	datac => key_word_0(14),
	datad => \key_expansion|shifted_word\(14),
	combout => \key_expansion|k3_out\(14));

-- Location: LCCOMB_X30_Y18_N20
\key_word_3[14]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[14]~feeder_combout\ = \key_expansion|k3_out\(14)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(14),
	combout => \key_word_3[14]~feeder_combout\);

-- Location: FF_X30_Y18_N21
\key_word_3[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[14]~feeder_combout\,
	asdata => \key_in[14]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(14));

-- Location: LCCOMB_X35_Y18_N10
\key_expansion|shifted_word[10]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(10) = key_word_1(11) $ (key_word_3(14))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_1(11),
	datad => key_word_3(14),
	combout => \key_expansion|shifted_word\(10));

-- Location: LCCOMB_X33_Y18_N18
\key_expansion|k3_out[10]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(10) = key_word_3(13) $ (key_word_1(10) $ (key_word_0(10) $ (!\key_expansion|shifted_word\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(13),
	datab => key_word_1(10),
	datac => key_word_0(10),
	datad => \key_expansion|shifted_word\(10),
	combout => \key_expansion|k3_out\(10));

-- Location: LCCOMB_X33_Y18_N22
\key_word_3[10]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[10]~feeder_combout\ = \key_expansion|k3_out\(10)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(10),
	combout => \key_word_3[10]~feeder_combout\);

-- Location: FF_X33_Y18_N23
\key_word_3[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[10]~feeder_combout\,
	asdata => \key_in[10]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(10));

-- Location: IOIBUF_X30_Y0_N22
\key_in[8]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(8),
	o => \key_in[8]~input_o\);

-- Location: LCCOMB_X32_Y19_N10
\key_word_0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~10_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_1(8))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[8]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(8),
	datab => \key_in[8]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_0~10_combout\);

-- Location: FF_X32_Y19_N11
\key_word_0[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~10_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(8));

-- Location: LCCOMB_X35_Y19_N30
\key_word_0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~14_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_1(12))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[12]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(12),
	datab => \key_in[12]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_0~14_combout\);

-- Location: FF_X35_Y19_N31
\key_word_0[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~14_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(12));

-- Location: LCCOMB_X35_Y18_N2
\key_expansion|shifted_word[12]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(12) = key_word_1(13) $ (key_word_3(16))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_1(13),
	datad => key_word_3(16),
	combout => \key_expansion|shifted_word\(12));

-- Location: LCCOMB_X35_Y18_N18
\key_expansion|k3_out[12]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(12) = key_word_3(15) $ (key_word_1(12) $ (key_word_0(12) $ (!\key_expansion|shifted_word\(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(15),
	datab => key_word_1(12),
	datac => key_word_0(12),
	datad => \key_expansion|shifted_word\(12),
	combout => \key_expansion|k3_out\(12));

-- Location: LCCOMB_X33_Y18_N26
\key_word_3[12]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[12]~feeder_combout\ = \key_expansion|k3_out\(12)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(12),
	combout => \key_word_3[12]~feeder_combout\);

-- Location: FF_X33_Y18_N27
\key_word_3[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[12]~feeder_combout\,
	asdata => \key_in[12]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(12));

-- Location: LCCOMB_X33_Y18_N20
\key_expansion|shifted_word[8]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(8) = key_word_3(12) $ (key_word_1(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_3(12),
	datad => key_word_1(9),
	combout => \key_expansion|shifted_word\(8));

-- Location: LCCOMB_X33_Y18_N14
\key_expansion|k3_out[8]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(8) = key_word_1(8) $ (key_word_3(11) $ (key_word_0(8) $ (!\key_expansion|shifted_word\(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(8),
	datab => key_word_3(11),
	datac => key_word_0(8),
	datad => \key_expansion|shifted_word\(8),
	combout => \key_expansion|k3_out\(8));

-- Location: LCCOMB_X31_Y18_N28
\key_word_3[8]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[8]~feeder_combout\ = \key_expansion|k3_out\(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(8),
	combout => \key_word_3[8]~feeder_combout\);

-- Location: FF_X31_Y18_N29
\key_word_3[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[8]~feeder_combout\,
	asdata => \key_in[8]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(8));

-- Location: LCCOMB_X31_Y18_N6
\key_word_2~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~9_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(8))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[8]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_3(8),
	datac => \key_in[8]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~9_combout\);

-- Location: FF_X31_Y18_N7
\key_word_2[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~9_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(8));

-- Location: LCCOMB_X35_Y18_N12
\key_word_1~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~10_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(8)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[8]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[8]~input_o\,
	datab => \control_unit|present_state.IDLE~q\,
	datac => key_word_2(8),
	combout => \key_word_1~10_combout\);

-- Location: FF_X35_Y18_N13
\key_word_1[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~10_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(8));

-- Location: LCCOMB_X33_Y18_N2
\key_expansion|shifted_word[7]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(7) = key_word_3(11) $ (key_word_1(8))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_3(11),
	datad => key_word_1(8),
	combout => \key_expansion|shifted_word\(7));

-- Location: LCCOMB_X32_Y21_N10
\key_expansion|k3_out[7]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(7) = key_word_1(7) $ (key_word_0(7) $ (key_word_3(10) $ (!\key_expansion|shifted_word\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(7),
	datab => key_word_0(7),
	datac => key_word_3(10),
	datad => \key_expansion|shifted_word\(7),
	combout => \key_expansion|k3_out\(7));

-- Location: LCCOMB_X32_Y21_N4
\key_word_3[7]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[7]~feeder_combout\ = \key_expansion|k3_out\(7)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(7),
	combout => \key_word_3[7]~feeder_combout\);

-- Location: FF_X32_Y21_N5
\key_word_3[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[7]~feeder_combout\,
	asdata => \key_in[7]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(7));

-- Location: LCCOMB_X31_Y21_N30
\key_word_2~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~5_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_3(4)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[4]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[4]~input_o\,
	datac => key_word_3(4),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~5_combout\);

-- Location: FF_X31_Y21_N31
\key_word_2[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~5_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(4));

-- Location: LCCOMB_X32_Y20_N12
\key_word_1~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~6_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(4)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[4]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[4]~input_o\,
	datab => \control_unit|present_state.IDLE~q\,
	datac => key_word_2(4),
	combout => \key_word_1~6_combout\);

-- Location: FF_X32_Y20_N13
\key_word_1[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~6_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(4));

-- Location: LCCOMB_X32_Y19_N2
\key_word_0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~6_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(4)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[4]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[4]~input_o\,
	datab => key_word_1(4),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_0~6_combout\);

-- Location: FF_X32_Y19_N3
\key_word_0[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~6_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(4));

-- Location: LCCOMB_X32_Y20_N0
\key_expansion|shifted_word[4]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(4) = key_word_1(5) $ (key_word_3(8))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_1(5),
	datad => key_word_3(8),
	combout => \key_expansion|shifted_word\(4));

-- Location: LCCOMB_X32_Y21_N16
\key_expansion|k3_out[4]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(4) = key_word_1(4) $ (key_word_3(7) $ (key_word_0(4) $ (!\key_expansion|shifted_word\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_1(4),
	datab => key_word_3(7),
	datac => key_word_0(4),
	datad => \key_expansion|shifted_word\(4),
	combout => \key_expansion|k3_out\(4));

-- Location: LCCOMB_X32_Y21_N14
\key_word_3[4]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[4]~feeder_combout\ = \key_expansion|k3_out\(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(4),
	combout => \key_word_3[4]~feeder_combout\);

-- Location: IOIBUF_X23_Y29_N22
\key_in[4]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(4),
	o => \key_in[4]~input_o\);

-- Location: FF_X32_Y21_N15
\key_word_3[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[4]~feeder_combout\,
	asdata => \key_in[4]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(4));

-- Location: LCCOMB_X31_Y21_N0
\key_expansion|shifted_word[1]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(1) = key_word_3(5) $ (key_word_1(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_3(5),
	datad => key_word_1(2),
	combout => \key_expansion|shifted_word\(1));

-- Location: LCCOMB_X31_Y21_N2
\key_expansion|k3_out[1]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(1) = key_word_0(1) $ (key_word_3(4) $ (key_word_1(1) $ (\key_expansion|shifted_word\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_0(1),
	datab => key_word_3(4),
	datac => key_word_1(1),
	datad => \key_expansion|shifted_word\(1),
	combout => \key_expansion|k3_out\(1));

-- Location: LCCOMB_X31_Y21_N4
\key_word_3[1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[1]~feeder_combout\ = \key_expansion|k3_out\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(1),
	combout => \key_word_3[1]~feeder_combout\);

-- Location: FF_X31_Y21_N5
\key_word_3[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[1]~feeder_combout\,
	asdata => \key_in[1]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(1));

-- Location: LCCOMB_X31_Y21_N26
\key_word_2~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~2_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(1))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_3(1),
	datac => \key_in[1]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~2_combout\);

-- Location: FF_X31_Y21_N27
\key_word_2[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~2_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(1));

-- Location: LCCOMB_X30_Y21_N6
\key_word_1~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~3_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(1)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datab => \key_in[1]~input_o\,
	datad => key_word_2(1),
	combout => \key_word_1~3_combout\);

-- Location: FF_X30_Y21_N7
\key_word_1[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~3_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(1));

-- Location: LCCOMB_X30_Y21_N20
\key_word_0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~0_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(0)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[0]~input_o\,
	datab => key_word_1(0),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_0~0_combout\);

-- Location: FF_X30_Y21_N21
\key_word_0[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~0_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(0));

-- Location: LCCOMB_X31_Y21_N24
\key_expansion|k3_out[0]~108\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out[0]~108_combout\ = key_word_3(3) $ (key_word_1(1) $ (key_word_3(4) $ (!key_word_0(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(3),
	datab => key_word_1(1),
	datac => key_word_3(4),
	datad => key_word_0(0),
	combout => \key_expansion|k3_out[0]~108_combout\);

-- Location: LCCOMB_X31_Y21_N6
\key_expansion|k3_out[0]~109\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out[0]~109_combout\ = key_word_1(0) $ (\key_expansion|k3_out[0]~108_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_1(0),
	datad => \key_expansion|k3_out[0]~108_combout\,
	combout => \key_expansion|k3_out[0]~109_combout\);

-- Location: LCCOMB_X32_Y18_N4
\key_expansion|k3_out[0]~112\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out[0]~112_combout\ = (\control_unit|count_rounds\(3) & ((\control_unit|count_rounds\(1) & ((\control_unit|count_rounds\(2)))) # (!\control_unit|count_rounds\(1) & (\control_unit|count_rounds\(4))))) # (!\control_unit|count_rounds\(3) & 
-- (\control_unit|count_rounds\(2) & (\control_unit|count_rounds\(1) $ (\control_unit|count_rounds\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|count_rounds\(3),
	datab => \control_unit|count_rounds\(1),
	datac => \control_unit|count_rounds\(4),
	datad => \control_unit|count_rounds\(2),
	combout => \key_expansion|k3_out[0]~112_combout\);

-- Location: LCCOMB_X32_Y18_N10
\key_expansion|k3_out[0]~111\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out[0]~111_combout\ = (\control_unit|count_rounds\(4) & ((\control_unit|count_rounds\(1)) # (\control_unit|count_rounds\(3) $ (!\control_unit|count_rounds\(2))))) # (!\control_unit|count_rounds\(4) & (\control_unit|count_rounds\(1) & 
-- (\control_unit|count_rounds\(3) $ (!\control_unit|count_rounds\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100010001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|count_rounds\(4),
	datab => \control_unit|count_rounds\(1),
	datac => \control_unit|count_rounds\(3),
	datad => \control_unit|count_rounds\(2),
	combout => \key_expansion|k3_out[0]~111_combout\);

-- Location: LCCOMB_X32_Y18_N28
\key_expansion|k3_out[0]~114\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out[0]~114_combout\ = (\control_unit|count_rounds\(5) & ((\key_expansion|k3_out[0]~112_combout\ & ((!\key_expansion|k3_out[0]~111_combout\))) # (!\key_expansion|k3_out[0]~112_combout\ & ((\key_expansion|k3_out[0]~111_combout\) # 
-- (!\control_unit|count_rounds\(0)))))) # (!\control_unit|count_rounds\(5) & (\key_expansion|k3_out[0]~111_combout\ & ((\key_expansion|k3_out[0]~112_combout\) # (!\control_unit|count_rounds\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101110100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|count_rounds\(5),
	datab => \control_unit|count_rounds\(0),
	datac => \key_expansion|k3_out[0]~112_combout\,
	datad => \key_expansion|k3_out[0]~111_combout\,
	combout => \key_expansion|k3_out[0]~114_combout\);

-- Location: LCCOMB_X32_Y18_N26
\key_expansion|k3_out[0]~113\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out[0]~113_combout\ = (\control_unit|count_rounds\(0) & (!\key_expansion|k3_out[0]~112_combout\ & ((!\key_expansion|k3_out[0]~111_combout\) # (!\control_unit|count_rounds\(5))))) # (!\control_unit|count_rounds\(0) & 
-- (\key_expansion|k3_out[0]~112_combout\ & ((\control_unit|count_rounds\(5)) # (!\key_expansion|k3_out[0]~111_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100001001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|count_rounds\(0),
	datab => \control_unit|count_rounds\(5),
	datac => \key_expansion|k3_out[0]~112_combout\,
	datad => \key_expansion|k3_out[0]~111_combout\,
	combout => \key_expansion|k3_out[0]~113_combout\);

-- Location: LCCOMB_X32_Y21_N24
\key_expansion|k3_out[0]~115\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out[0]~115_combout\ = \key_expansion|k3_out[0]~109_combout\ $ (((\key_expansion|k3_out[0]~110_combout\ & ((\key_expansion|k3_out[0]~113_combout\))) # (!\key_expansion|k3_out[0]~110_combout\ & (\key_expansion|k3_out[0]~114_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_expansion|k3_out[0]~110_combout\,
	datab => \key_expansion|k3_out[0]~109_combout\,
	datac => \key_expansion|k3_out[0]~114_combout\,
	datad => \key_expansion|k3_out[0]~113_combout\,
	combout => \key_expansion|k3_out[0]~115_combout\);

-- Location: LCCOMB_X32_Y21_N8
\key_word_3[0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[0]~feeder_combout\ = \key_expansion|k3_out[0]~115_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out[0]~115_combout\,
	combout => \key_word_3[0]~feeder_combout\);

-- Location: IOIBUF_X30_Y29_N15
\key_in[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(0),
	o => \key_in[0]~input_o\);

-- Location: FF_X32_Y21_N9
\key_word_3[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[0]~feeder_combout\,
	asdata => \key_in[0]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(0));

-- Location: LCCOMB_X31_Y21_N8
\key_word_2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~0_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_3(0)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[0]~input_o\,
	datab => key_word_3(0),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~0_combout\);

-- Location: FF_X31_Y21_N9
\key_word_2[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~0_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(0));

-- Location: LCCOMB_X30_Y21_N24
\key_word_1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~0_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(0)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[0]~input_o\,
	datab => key_word_2(0),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_1~0_combout\);

-- Location: FF_X30_Y21_N25
\key_word_1[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~0_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(0));

-- Location: LCCOMB_X31_Y21_N20
\key_expansion|k3_out[31]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(31) = key_word_3(3) $ (key_word_0(31) $ (key_word_1(0) $ (!\key_expansion|shifted_word\(30))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(3),
	datab => key_word_0(31),
	datac => key_word_1(0),
	datad => \key_expansion|shifted_word\(30),
	combout => \key_expansion|k3_out\(31));

-- Location: LCCOMB_X31_Y18_N4
\key_word_3[31]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[31]~feeder_combout\ = \key_expansion|k3_out\(31)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(31),
	combout => \key_word_3[31]~feeder_combout\);

-- Location: FF_X31_Y18_N5
\key_word_3[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[31]~feeder_combout\,
	asdata => \key_in[31]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(31));

-- Location: LCCOMB_X31_Y18_N16
\key_expansion|shifted_word[27]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(27) = key_word_3(31) $ (key_word_1(28))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_3(31),
	datad => key_word_1(28),
	combout => \key_expansion|shifted_word\(27));

-- Location: LCCOMB_X29_Y18_N2
\key_expansion|k3_out[27]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(27) = key_word_3(30) $ (key_word_1(27) $ (key_word_0(27) $ (!\key_expansion|shifted_word\(27))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(30),
	datab => key_word_1(27),
	datac => key_word_0(27),
	datad => \key_expansion|shifted_word\(27),
	combout => \key_expansion|k3_out\(27));

-- Location: LCCOMB_X29_Y18_N0
\key_word_3[27]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[27]~feeder_combout\ = \key_expansion|k3_out\(27)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(27),
	combout => \key_word_3[27]~feeder_combout\);

-- Location: FF_X29_Y18_N1
\key_word_3[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[27]~feeder_combout\,
	asdata => \key_in[27]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(27));

-- Location: LCCOMB_X32_Y19_N0
\key_expansion|shifted_word[23]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(23) = key_word_1(24) $ (key_word_3(27))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_1(24),
	datad => key_word_3(27),
	combout => \key_expansion|shifted_word\(23));

-- Location: LCCOMB_X32_Y19_N8
\key_expansion|k3_out[23]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(23) = key_word_3(26) $ (key_word_0(23) $ (key_word_1(23) $ (!\key_expansion|shifted_word\(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(26),
	datab => key_word_0(23),
	datac => key_word_1(23),
	datad => \key_expansion|shifted_word\(23),
	combout => \key_expansion|k3_out\(23));

-- Location: LCCOMB_X33_Y19_N10
\key_word_3[23]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[23]~feeder_combout\ = \key_expansion|k3_out\(23)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(23),
	combout => \key_word_3[23]~feeder_combout\);

-- Location: FF_X33_Y19_N11
\key_word_3[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[23]~feeder_combout\,
	asdata => \key_in[23]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(23));

-- Location: LCCOMB_X32_Y19_N30
\key_word_0~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~22_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_1(20))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[20]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datac => key_word_1(20),
	datad => \key_in[20]~input_o\,
	combout => \key_word_0~22_combout\);

-- Location: FF_X32_Y19_N31
\key_word_0[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~22_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(20));

-- Location: LCCOMB_X31_Y20_N18
\key_expansion|k3_out[20]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(20) = \key_expansion|shifted_word\(20) $ (key_word_1(20) $ (key_word_3(23) $ (!key_word_0(20))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_expansion|shifted_word\(20),
	datab => key_word_1(20),
	datac => key_word_3(23),
	datad => key_word_0(20),
	combout => \key_expansion|k3_out\(20));

-- Location: LCCOMB_X31_Y20_N2
\key_word_3[20]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[20]~feeder_combout\ = \key_expansion|k3_out\(20)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(20),
	combout => \key_word_3[20]~feeder_combout\);

-- Location: FF_X31_Y20_N3
\key_word_3[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[20]~feeder_combout\,
	asdata => \key_in[20]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(20));

-- Location: LCCOMB_X31_Y20_N8
\key_expansion|shifted_word[16]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(16) = key_word_3(20) $ (key_word_1(17))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_3(20),
	datad => key_word_1(17),
	combout => \key_expansion|shifted_word\(16));

-- Location: LCCOMB_X30_Y18_N18
\key_expansion|k3_out[16]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(16) = key_word_3(19) $ (key_word_0(16) $ (key_word_1(16) $ (!\key_expansion|shifted_word\(16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(19),
	datab => key_word_0(16),
	datac => key_word_1(16),
	datad => \key_expansion|shifted_word\(16),
	combout => \key_expansion|k3_out\(16));

-- Location: LCCOMB_X30_Y18_N16
\key_word_3[16]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[16]~feeder_combout\ = \key_expansion|k3_out\(16)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(16),
	combout => \key_word_3[16]~feeder_combout\);

-- Location: IOIBUF_X39_Y29_N15
\key_in[16]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(16),
	o => \key_in[16]~input_o\);

-- Location: FF_X30_Y18_N17
\key_word_3[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[16]~feeder_combout\,
	asdata => \key_in[16]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(16));

-- Location: LCCOMB_X30_Y18_N22
\key_word_2~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~17_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(16))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[16]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_3(16),
	datac => \key_in[16]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~17_combout\);

-- Location: FF_X30_Y18_N23
\key_word_2[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~17_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(16));

-- Location: LCCOMB_X30_Y19_N30
\key_word_1~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~18_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(16)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[16]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[16]~input_o\,
	datab => key_word_2(16),
	datac => \control_unit|present_state.IDLE~q\,
	combout => \key_word_1~18_combout\);

-- Location: FF_X30_Y19_N31
\key_word_1[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~18_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(16));

-- Location: IOIBUF_X32_Y29_N8
\key_in[19]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(19),
	o => \key_in[19]~input_o\);

-- Location: LCCOMB_X33_Y18_N16
\key_word_2~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~20_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_3(19))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[19]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => key_word_3(19),
	datac => \control_unit|present_state.IDLE~q\,
	datad => \key_in[19]~input_o\,
	combout => \key_word_2~20_combout\);

-- Location: FF_X33_Y18_N17
\key_word_2[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~20_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(19));

-- Location: LCCOMB_X32_Y20_N24
\key_word_1~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~21_combout\ = (\control_unit|present_state.IDLE~q\ & (key_word_2(19))) # (!\control_unit|present_state.IDLE~q\ & ((\key_in[19]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \control_unit|present_state.IDLE~q\,
	datac => key_word_2(19),
	datad => \key_in[19]~input_o\,
	combout => \key_word_1~21_combout\);

-- Location: FF_X32_Y20_N25
\key_word_1[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~21_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(19));

-- Location: LCCOMB_X32_Y19_N4
\key_word_0~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~21_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(19)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[19]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datac => \key_in[19]~input_o\,
	datad => key_word_1(19),
	combout => \key_word_0~21_combout\);

-- Location: FF_X32_Y19_N5
\key_word_0[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~21_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(19));

-- Location: LCCOMB_X33_Y19_N0
\key_expansion|shifted_word[19]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(19) = key_word_3(23) $ (key_word_1(20))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(23),
	datad => key_word_1(20),
	combout => \key_expansion|shifted_word\(19));

-- Location: LCCOMB_X33_Y19_N30
\key_expansion|k3_out[19]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(19) = key_word_3(22) $ (key_word_0(19) $ (key_word_1(19) $ (!\key_expansion|shifted_word\(19))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(22),
	datab => key_word_0(19),
	datac => key_word_1(19),
	datad => \key_expansion|shifted_word\(19),
	combout => \key_expansion|k3_out\(19));

-- Location: LCCOMB_X33_Y18_N4
\key_word_3[19]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[19]~feeder_combout\ = \key_expansion|k3_out\(19)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(19),
	combout => \key_word_3[19]~feeder_combout\);

-- Location: FF_X33_Y18_N5
\key_word_3[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[19]~feeder_combout\,
	asdata => \key_in[19]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(19));

-- Location: LCCOMB_X30_Y18_N4
\key_expansion|shifted_word[15]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|shifted_word\(15) = key_word_1(16) $ (key_word_3(19))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_word_1(16),
	datad => key_word_3(19),
	combout => \key_expansion|shifted_word\(15));

-- Location: LCCOMB_X30_Y18_N28
\key_expansion|k3_out[15]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_expansion|k3_out\(15) = key_word_3(18) $ (key_word_0(15) $ (\key_expansion|shifted_word\(15) $ (!key_word_1(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_3(18),
	datab => key_word_0(15),
	datac => \key_expansion|shifted_word\(15),
	datad => key_word_1(15),
	combout => \key_expansion|k3_out\(15));

-- Location: LCCOMB_X30_Y18_N14
\key_word_3[15]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_3[15]~feeder_combout\ = \key_expansion|k3_out\(15)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key_expansion|k3_out\(15),
	combout => \key_word_3[15]~feeder_combout\);

-- Location: FF_X30_Y18_N15
\key_word_3[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_3[15]~feeder_combout\,
	asdata => \key_in[15]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \key_word_3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_3(15));

-- Location: LCCOMB_X30_Y18_N8
\key_word_2~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_2~16_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_3(15)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[15]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[15]~input_o\,
	datac => key_word_3(15),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_2~16_combout\);

-- Location: FF_X30_Y18_N9
\key_word_2[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_2~16_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_2(15));

-- Location: LCCOMB_X30_Y19_N8
\key_word_1~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_1~17_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_2(15)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[15]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \key_in[15]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	datad => key_word_2(15),
	combout => \key_word_1~17_combout\);

-- Location: FF_X30_Y19_N9
\key_word_1[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_1~17_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_1[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_1(15));

-- Location: LCCOMB_X30_Y19_N4
\key_word_0~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~17_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(15)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[15]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \key_in[15]~input_o\,
	datac => key_word_1(15),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_0~17_combout\);

-- Location: FF_X30_Y19_N5
\key_word_0[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~17_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(15));

-- Location: LCCOMB_X37_Y18_N6
\round_unit|x_out[31]~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[31]~31_combout\ = data_right(31) $ (key_word_0(31) $ (((data_left(23) & data_left(30)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_right(31),
	datab => data_left(23),
	datac => data_left(30),
	datad => key_word_0(31),
	combout => \round_unit|x_out[31]~31_combout\);

-- Location: LCCOMB_X37_Y18_N22
\round_unit|x_out[31]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(31) = data_left(29) $ (\round_unit|x_out[31]~31_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(29),
	datad => \round_unit|x_out[31]~31_combout\,
	combout => \round_unit|x_out\(31));

-- Location: IOIBUF_X41_Y7_N15
\plaintext[63]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(63),
	o => \plaintext[63]~input_o\);

-- Location: FF_X37_Y18_N23
\data_left[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(31),
	asdata => \plaintext[63]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(31));

-- Location: LCCOMB_X37_Y21_N6
\round_unit|x_out[7]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[7]~7_combout\ = data_right(7) $ (key_word_0(7) $ (((data_left(6) & data_left(31)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_right(7),
	datab => data_left(6),
	datac => key_word_0(7),
	datad => data_left(31),
	combout => \round_unit|x_out[7]~7_combout\);

-- Location: LCCOMB_X37_Y21_N16
\round_unit|x_out[7]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(7) = data_left(5) $ (\round_unit|x_out[7]~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(5),
	datad => \round_unit|x_out[7]~7_combout\,
	combout => \round_unit|x_out\(7));

-- Location: IOIBUF_X37_Y29_N8
\plaintext[39]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(39),
	o => \plaintext[39]~input_o\);

-- Location: FF_X37_Y21_N17
\data_left[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(7),
	asdata => \plaintext[39]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(7));

-- Location: LCCOMB_X36_Y19_N28
\round_unit|x_out[15]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[15]~15_combout\ = data_right(15) $ (key_word_0(15) $ (((data_left(14) & data_left(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_right(15),
	datab => data_left(14),
	datac => key_word_0(15),
	datad => data_left(7),
	combout => \round_unit|x_out[15]~15_combout\);

-- Location: LCCOMB_X36_Y19_N26
\round_unit|x_out[15]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(15) = data_left(13) $ (\round_unit|x_out[15]~15_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(13),
	datad => \round_unit|x_out[15]~15_combout\,
	combout => \round_unit|x_out\(15));

-- Location: IOIBUF_X41_Y8_N15
\plaintext[47]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(47),
	o => \plaintext[47]~input_o\);

-- Location: FF_X36_Y19_N27
\data_left[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(15),
	asdata => \plaintext[47]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(15));

-- Location: IOIBUF_X28_Y29_N1
\plaintext[17]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(17),
	o => \plaintext[17]~input_o\);

-- Location: LCCOMB_X33_Y19_N20
\data_right~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~17_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(17))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[17]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(17),
	datac => \control_unit|present_state.IDLE~q\,
	datad => \plaintext[17]~input_o\,
	combout => \data_right~17_combout\);

-- Location: FF_X33_Y19_N21
\data_right[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~17_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(17));

-- Location: LCCOMB_X33_Y19_N2
\round_unit|x_out[17]~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[17]~17_combout\ = key_word_0(17) $ (data_right(17) $ (((data_left(9) & data_left(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_0(17),
	datab => data_right(17),
	datac => data_left(9),
	datad => data_left(16),
	combout => \round_unit|x_out[17]~17_combout\);

-- Location: LCCOMB_X33_Y19_N28
\round_unit|x_out[17]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(17) = data_left(15) $ (\round_unit|x_out[17]~17_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(15),
	datad => \round_unit|x_out[17]~17_combout\,
	combout => \round_unit|x_out\(17));

-- Location: IOIBUF_X32_Y29_N29
\plaintext[49]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(49),
	o => \plaintext[49]~input_o\);

-- Location: FF_X33_Y19_N29
\data_left[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(17),
	asdata => \plaintext[49]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(17));

-- Location: LCCOMB_X37_Y18_N18
\round_unit|x_out[25]~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[25]~25_combout\ = data_right(25) $ (key_word_0(25) $ (((data_left(24) & data_left(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(24),
	datab => data_right(25),
	datac => data_left(17),
	datad => key_word_0(25),
	combout => \round_unit|x_out[25]~25_combout\);

-- Location: LCCOMB_X37_Y18_N14
\round_unit|x_out[25]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(25) = data_left(23) $ (\round_unit|x_out[25]~25_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(23),
	datad => \round_unit|x_out[25]~25_combout\,
	combout => \round_unit|x_out\(25));

-- Location: IOIBUF_X39_Y0_N8
\plaintext[57]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(57),
	o => \plaintext[57]~input_o\);

-- Location: FF_X37_Y18_N15
\data_left[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(25),
	asdata => \plaintext[57]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(25));

-- Location: LCCOMB_X32_Y19_N12
\key_word_0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~3_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(1)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[1]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	datad => key_word_1(1),
	combout => \key_word_0~3_combout\);

-- Location: FF_X32_Y19_N13
\key_word_0[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~3_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(1));

-- Location: LCCOMB_X37_Y18_N16
\data_right~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~1_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(1)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[1]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	datad => data_left(1),
	combout => \data_right~1_combout\);

-- Location: FF_X37_Y18_N17
\data_right[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~1_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(1));

-- Location: LCCOMB_X37_Y18_N10
\round_unit|x_out[1]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[1]~1_combout\ = key_word_0(1) $ (data_right(1) $ (((data_left(0) & data_left(25)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(0),
	datab => data_left(25),
	datac => key_word_0(1),
	datad => data_right(1),
	combout => \round_unit|x_out[1]~1_combout\);

-- Location: LCCOMB_X37_Y18_N2
\round_unit|x_out[1]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(1) = data_left(31) $ (\round_unit|x_out[1]~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(31),
	datad => \round_unit|x_out[1]~1_combout\,
	combout => \round_unit|x_out\(1));

-- Location: IOIBUF_X41_Y6_N1
\plaintext[33]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(33),
	o => \plaintext[33]~input_o\);

-- Location: FF_X37_Y18_N3
\data_left[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(1),
	asdata => \plaintext[33]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(1));

-- Location: LCCOMB_X38_Y18_N16
\data_right~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~27_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(27)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[27]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[27]~input_o\,
	datac => data_left(27),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~27_combout\);

-- Location: FF_X38_Y18_N17
\data_right[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~27_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(27));

-- Location: LCCOMB_X38_Y18_N28
\round_unit|x_out[27]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[27]~27_combout\ = data_right(27) $ (key_word_0(27) $ (((data_left(19) & data_left(26)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(19),
	datab => data_right(27),
	datac => data_left(26),
	datad => key_word_0(27),
	combout => \round_unit|x_out[27]~27_combout\);

-- Location: LCCOMB_X38_Y18_N26
\round_unit|x_out[27]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(27) = data_left(25) $ (\round_unit|x_out[27]~27_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(25),
	datad => \round_unit|x_out[27]~27_combout\,
	combout => \round_unit|x_out\(27));

-- Location: IOIBUF_X41_Y10_N1
\plaintext[59]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(59),
	o => \plaintext[59]~input_o\);

-- Location: FF_X38_Y18_N27
\data_left[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(27),
	asdata => \plaintext[59]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(27));

-- Location: IOIBUF_X37_Y29_N1
\plaintext[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(3),
	o => \plaintext[3]~input_o\);

-- Location: LCCOMB_X37_Y21_N26
\data_right~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~3_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(3))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(3),
	datac => \plaintext[3]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~3_combout\);

-- Location: FF_X37_Y21_N27
\data_right[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~3_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(3));

-- Location: LCCOMB_X37_Y21_N2
\round_unit|x_out[3]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[3]~3_combout\ = data_right(3) $ (key_word_0(3) $ (((data_left(2) & data_left(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(2),
	datab => data_left(27),
	datac => data_right(3),
	datad => key_word_0(3),
	combout => \round_unit|x_out[3]~3_combout\);

-- Location: LCCOMB_X37_Y21_N20
\round_unit|x_out[3]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(3) = data_left(1) $ (\round_unit|x_out[3]~3_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(1),
	datad => \round_unit|x_out[3]~3_combout\,
	combout => \round_unit|x_out\(3));

-- Location: IOIBUF_X41_Y21_N15
\plaintext[35]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(35),
	o => \plaintext[35]~input_o\);

-- Location: FF_X37_Y21_N21
\data_left[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(3),
	asdata => \plaintext[35]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(3));

-- Location: IOIBUF_X41_Y21_N1
\plaintext[5]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(5),
	o => \plaintext[5]~input_o\);

-- Location: LCCOMB_X37_Y21_N30
\data_right~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~5_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(5)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[5]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \plaintext[5]~input_o\,
	datac => data_left(5),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~5_combout\);

-- Location: FF_X37_Y21_N31
\data_right[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~5_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(5));

-- Location: LCCOMB_X37_Y21_N28
\round_unit|x_out[4]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[4]~4_combout\ = data_right(4) $ (key_word_0(4) $ (((data_left(3) & data_left(28)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_right(4),
	datab => data_left(3),
	datac => data_left(28),
	datad => key_word_0(4),
	combout => \round_unit|x_out[4]~4_combout\);

-- Location: LCCOMB_X37_Y21_N22
\round_unit|x_out[4]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(4) = data_left(2) $ (\round_unit|x_out[4]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(2),
	datad => \round_unit|x_out[4]~4_combout\,
	combout => \round_unit|x_out\(4));

-- Location: IOIBUF_X41_Y5_N22
\plaintext[36]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(36),
	o => \plaintext[36]~input_o\);

-- Location: FF_X37_Y21_N23
\data_left[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(4),
	asdata => \plaintext[36]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(4));

-- Location: LCCOMB_X37_Y21_N18
\round_unit|x_out[5]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[5]~5_combout\ = data_right(5) $ (key_word_0(5) $ (((data_left(29) & data_left(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(29),
	datab => data_right(5),
	datac => data_left(4),
	datad => key_word_0(5),
	combout => \round_unit|x_out[5]~5_combout\);

-- Location: LCCOMB_X37_Y21_N4
\round_unit|x_out[5]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(5) = data_left(3) $ (\round_unit|x_out[5]~5_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(3),
	datad => \round_unit|x_out[5]~5_combout\,
	combout => \round_unit|x_out\(5));

-- Location: IOIBUF_X32_Y29_N22
\plaintext[37]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(37),
	o => \plaintext[37]~input_o\);

-- Location: FF_X37_Y21_N5
\data_left[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(5),
	asdata => \plaintext[37]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(5));

-- Location: LCCOMB_X37_Y21_N0
\round_unit|x_out[6]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[6]~6_combout\ = data_right(6) $ (key_word_0(6) $ (((data_left(5) & data_left(30)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_right(6),
	datab => data_left(5),
	datac => key_word_0(6),
	datad => data_left(30),
	combout => \round_unit|x_out[6]~6_combout\);

-- Location: LCCOMB_X37_Y21_N14
\round_unit|x_out[6]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(6) = data_left(4) $ (\round_unit|x_out[6]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(4),
	datad => \round_unit|x_out[6]~6_combout\,
	combout => \round_unit|x_out\(6));

-- Location: IOIBUF_X41_Y25_N15
\plaintext[38]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(38),
	o => \plaintext[38]~input_o\);

-- Location: FF_X37_Y21_N15
\data_left[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(6),
	asdata => \plaintext[38]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(6));

-- Location: IOIBUF_X32_Y0_N22
\plaintext[8]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(8),
	o => \plaintext[8]~input_o\);

-- Location: LCCOMB_X36_Y19_N16
\data_right~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~8_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(8))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[8]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(8),
	datac => \plaintext[8]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~8_combout\);

-- Location: FF_X36_Y19_N17
\data_right[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~8_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(8));

-- Location: LCCOMB_X36_Y19_N6
\round_unit|x_out[8]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[8]~8_combout\ = data_right(8) $ (key_word_0(8) $ (((data_left(0) & data_left(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(0),
	datab => data_right(8),
	datac => key_word_0(8),
	datad => data_left(7),
	combout => \round_unit|x_out[8]~8_combout\);

-- Location: LCCOMB_X36_Y19_N0
\round_unit|x_out[8]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(8) = data_left(6) $ (\round_unit|x_out[8]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(6),
	datad => \round_unit|x_out[8]~8_combout\,
	combout => \round_unit|x_out\(8));

-- Location: IOIBUF_X28_Y0_N22
\plaintext[40]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(40),
	o => \plaintext[40]~input_o\);

-- Location: FF_X36_Y19_N1
\data_left[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(8),
	asdata => \plaintext[40]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(8));

-- Location: LCCOMB_X36_Y20_N4
\round_unit|x_out[9]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[9]~9_combout\ = data_right(9) $ (key_word_0(9) $ (((data_left(8) & data_left(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_right(9),
	datab => data_left(8),
	datac => key_word_0(9),
	datad => data_left(1),
	combout => \round_unit|x_out[9]~9_combout\);

-- Location: LCCOMB_X36_Y20_N8
\round_unit|x_out[9]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(9) = \round_unit|x_out[9]~9_combout\ $ (data_left(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \round_unit|x_out[9]~9_combout\,
	datad => data_left(7),
	combout => \round_unit|x_out\(9));

-- Location: IOIBUF_X41_Y9_N15
\plaintext[41]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(41),
	o => \plaintext[41]~input_o\);

-- Location: FF_X36_Y20_N9
\data_left[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(9),
	asdata => \plaintext[41]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(9));

-- Location: IOIBUF_X41_Y27_N22
\plaintext[10]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(10),
	o => \plaintext[10]~input_o\);

-- Location: LCCOMB_X36_Y20_N24
\data_right~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~10_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(10))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[10]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(10),
	datab => \plaintext[10]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~10_combout\);

-- Location: FF_X36_Y20_N25
\data_right[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~10_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(10));

-- Location: LCCOMB_X36_Y20_N6
\round_unit|x_out[10]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[10]~10_combout\ = data_right(10) $ (key_word_0(10) $ (((data_left(2) & data_left(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(2),
	datab => data_right(10),
	datac => data_left(9),
	datad => key_word_0(10),
	combout => \round_unit|x_out[10]~10_combout\);

-- Location: LCCOMB_X36_Y20_N26
\round_unit|x_out[10]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(10) = data_left(8) $ (\round_unit|x_out[10]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(8),
	datad => \round_unit|x_out[10]~10_combout\,
	combout => \round_unit|x_out\(10));

-- Location: IOIBUF_X14_Y29_N1
\plaintext[42]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(42),
	o => \plaintext[42]~input_o\);

-- Location: FF_X36_Y20_N27
\data_left[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(10),
	asdata => \plaintext[42]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(10));

-- Location: LCCOMB_X36_Y20_N0
\round_unit|x_out[11]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[11]~11_combout\ = data_right(11) $ (key_word_0(11) $ (((data_left(10) & data_left(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_right(11),
	datab => key_word_0(11),
	datac => data_left(10),
	datad => data_left(3),
	combout => \round_unit|x_out[11]~11_combout\);

-- Location: LCCOMB_X36_Y20_N16
\round_unit|x_out[11]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(11) = data_left(9) $ (\round_unit|x_out[11]~11_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(9),
	datad => \round_unit|x_out[11]~11_combout\,
	combout => \round_unit|x_out\(11));

-- Location: IOIBUF_X41_Y27_N15
\plaintext[43]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(43),
	o => \plaintext[43]~input_o\);

-- Location: FF_X36_Y20_N17
\data_left[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(11),
	asdata => \plaintext[43]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(11));

-- Location: LCCOMB_X36_Y19_N2
\data_right~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~13_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(13)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[13]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[13]~input_o\,
	datab => data_left(13),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~13_combout\);

-- Location: FF_X36_Y19_N3
\data_right[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~13_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(13));

-- Location: LCCOMB_X36_Y20_N10
\round_unit|x_out[12]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[12]~12_combout\ = data_right(12) $ (key_word_0(12) $ (((data_left(11) & data_left(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_right(12),
	datab => data_left(11),
	datac => key_word_0(12),
	datad => data_left(4),
	combout => \round_unit|x_out[12]~12_combout\);

-- Location: LCCOMB_X36_Y20_N30
\round_unit|x_out[12]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(12) = data_left(10) $ (\round_unit|x_out[12]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(10),
	datad => \round_unit|x_out[12]~12_combout\,
	combout => \round_unit|x_out\(12));

-- Location: IOIBUF_X41_Y4_N8
\plaintext[44]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(44),
	o => \plaintext[44]~input_o\);

-- Location: FF_X36_Y20_N31
\data_left[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(12),
	asdata => \plaintext[44]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(12));

-- Location: LCCOMB_X36_Y19_N20
\round_unit|x_out[13]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[13]~13_combout\ = key_word_0(13) $ (data_right(13) $ (((data_left(12) & data_left(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_0(13),
	datab => data_right(13),
	datac => data_left(12),
	datad => data_left(5),
	combout => \round_unit|x_out[13]~13_combout\);

-- Location: LCCOMB_X36_Y19_N14
\round_unit|x_out[13]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(13) = data_left(11) $ (\round_unit|x_out[13]~13_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(11),
	datad => \round_unit|x_out[13]~13_combout\,
	combout => \round_unit|x_out\(13));

-- Location: IOIBUF_X37_Y0_N1
\plaintext[45]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(45),
	o => \plaintext[45]~input_o\);

-- Location: FF_X36_Y19_N15
\data_left[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(13),
	asdata => \plaintext[45]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(13));

-- Location: LCCOMB_X36_Y19_N18
\round_unit|x_out[14]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[14]~14_combout\ = data_right(14) $ (key_word_0(14) $ (((data_left(13) & data_left(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_right(14),
	datab => data_left(13),
	datac => key_word_0(14),
	datad => data_left(6),
	combout => \round_unit|x_out[14]~14_combout\);

-- Location: LCCOMB_X36_Y19_N8
\round_unit|x_out[14]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(14) = data_left(12) $ (\round_unit|x_out[14]~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(12),
	datad => \round_unit|x_out[14]~14_combout\,
	combout => \round_unit|x_out\(14));

-- Location: IOIBUF_X26_Y0_N22
\plaintext[46]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(46),
	o => \plaintext[46]~input_o\);

-- Location: FF_X36_Y19_N9
\data_left[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(14),
	asdata => \plaintext[46]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(14));

-- Location: LCCOMB_X36_Y19_N4
\data_right~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~16_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(16)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[16]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[16]~input_o\,
	datab => data_left(16),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~16_combout\);

-- Location: FF_X36_Y19_N5
\data_right[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~16_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(16));

-- Location: LCCOMB_X36_Y19_N10
\round_unit|x_out[16]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[16]~16_combout\ = data_right(16) $ (key_word_0(16) $ (((data_left(15) & data_left(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(15),
	datab => data_right(16),
	datac => key_word_0(16),
	datad => data_left(8),
	combout => \round_unit|x_out[16]~16_combout\);

-- Location: LCCOMB_X36_Y19_N24
\round_unit|x_out[16]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(16) = data_left(14) $ (\round_unit|x_out[16]~16_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(14),
	datad => \round_unit|x_out[16]~16_combout\,
	combout => \round_unit|x_out\(16));

-- Location: IOIBUF_X41_Y3_N8
\plaintext[48]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(48),
	o => \plaintext[48]~input_o\);

-- Location: FF_X36_Y19_N25
\data_left[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(16),
	asdata => \plaintext[48]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(16));

-- Location: LCCOMB_X30_Y19_N0
\key_word_0~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~20_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(18)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[18]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \key_in[18]~input_o\,
	datac => key_word_1(18),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \key_word_0~20_combout\);

-- Location: FF_X30_Y19_N1
\key_word_0[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~20_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(18));

-- Location: IOIBUF_X41_Y3_N1
\plaintext[18]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(18),
	o => \plaintext[18]~input_o\);

-- Location: LCCOMB_X37_Y19_N12
\data_right~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~18_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(18))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[18]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(18),
	datac => \plaintext[18]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~18_combout\);

-- Location: FF_X37_Y19_N13
\data_right[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~18_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(18));

-- Location: LCCOMB_X37_Y19_N16
\round_unit|x_out[18]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[18]~18_combout\ = key_word_0(18) $ (data_right(18) $ (((data_left(17) & data_left(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(17),
	datab => key_word_0(18),
	datac => data_left(10),
	datad => data_right(18),
	combout => \round_unit|x_out[18]~18_combout\);

-- Location: LCCOMB_X36_Y19_N30
\round_unit|x_out[18]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(18) = data_left(16) $ (\round_unit|x_out[18]~18_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(16),
	datad => \round_unit|x_out[18]~18_combout\,
	combout => \round_unit|x_out\(18));

-- Location: IOIBUF_X41_Y27_N8
\plaintext[50]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(50),
	o => \plaintext[50]~input_o\);

-- Location: FF_X36_Y19_N31
\data_left[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(18),
	asdata => \plaintext[50]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(18));

-- Location: IOIBUF_X37_Y0_N29
\plaintext[20]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(20),
	o => \plaintext[20]~input_o\);

-- Location: LCCOMB_X36_Y20_N18
\data_right~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~20_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(20))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[20]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(20),
	datac => \plaintext[20]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~20_combout\);

-- Location: FF_X36_Y20_N19
\data_right[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~20_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(20));

-- Location: IOIBUF_X41_Y22_N22
\plaintext[19]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(19),
	o => \plaintext[19]~input_o\);

-- Location: LCCOMB_X35_Y19_N2
\data_right~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~19_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(19))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[19]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(19),
	datac => \plaintext[19]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~19_combout\);

-- Location: FF_X35_Y19_N3
\data_right[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~19_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(19));

-- Location: LCCOMB_X35_Y19_N20
\round_unit|x_out[19]~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[19]~19_combout\ = key_word_0(19) $ (data_right(19) $ (((data_left(18) & data_left(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_0(19),
	datab => data_right(19),
	datac => data_left(18),
	datad => data_left(11),
	combout => \round_unit|x_out[19]~19_combout\);

-- Location: LCCOMB_X35_Y19_N28
\round_unit|x_out[19]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(19) = data_left(17) $ (\round_unit|x_out[19]~19_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(17),
	datad => \round_unit|x_out[19]~19_combout\,
	combout => \round_unit|x_out\(19));

-- Location: IOIBUF_X41_Y4_N1
\plaintext[51]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(51),
	o => \plaintext[51]~input_o\);

-- Location: FF_X35_Y19_N29
\data_left[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(19),
	asdata => \plaintext[51]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(19));

-- Location: LCCOMB_X36_Y20_N20
\round_unit|x_out[20]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[20]~20_combout\ = data_right(20) $ (key_word_0(20) $ (((data_left(12) & data_left(19)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(12),
	datab => data_right(20),
	datac => data_left(19),
	datad => key_word_0(20),
	combout => \round_unit|x_out[20]~20_combout\);

-- Location: LCCOMB_X36_Y20_N12
\round_unit|x_out[20]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(20) = data_left(18) $ (\round_unit|x_out[20]~20_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(18),
	datad => \round_unit|x_out[20]~20_combout\,
	combout => \round_unit|x_out\(20));

-- Location: IOIBUF_X41_Y27_N1
\plaintext[52]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(52),
	o => \plaintext[52]~input_o\);

-- Location: FF_X36_Y20_N13
\data_left[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(20),
	asdata => \plaintext[52]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(20));

-- Location: LCCOMB_X37_Y19_N10
\round_unit|x_out[21]~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[21]~21_combout\ = data_right(21) $ (key_word_0(21) $ (((data_left(20) & data_left(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_right(21),
	datab => key_word_0(21),
	datac => data_left(20),
	datad => data_left(13),
	combout => \round_unit|x_out[21]~21_combout\);

-- Location: LCCOMB_X37_Y19_N20
\round_unit|x_out[21]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(21) = data_left(19) $ (\round_unit|x_out[21]~21_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(19),
	datad => \round_unit|x_out[21]~21_combout\,
	combout => \round_unit|x_out\(21));

-- Location: IOIBUF_X41_Y11_N1
\plaintext[53]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(53),
	o => \plaintext[53]~input_o\);

-- Location: FF_X37_Y19_N21
\data_left[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(21),
	asdata => \plaintext[53]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(21));

-- Location: IOIBUF_X41_Y8_N22
\plaintext[23]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(23),
	o => \plaintext[23]~input_o\);

-- Location: LCCOMB_X37_Y19_N2
\data_right~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~23_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(23)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[23]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \plaintext[23]~input_o\,
	datac => data_left(23),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~23_combout\);

-- Location: FF_X37_Y19_N3
\data_right[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~23_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(23));

-- Location: LCCOMB_X37_Y19_N18
\round_unit|x_out[23]~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[23]~23_combout\ = data_right(23) $ (key_word_0(23) $ (((data_left(22) & data_left(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(22),
	datab => data_right(23),
	datac => data_left(15),
	datad => key_word_0(23),
	combout => \round_unit|x_out[23]~23_combout\);

-- Location: LCCOMB_X37_Y19_N8
\round_unit|x_out[23]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(23) = data_left(21) $ (\round_unit|x_out[23]~23_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(21),
	datad => \round_unit|x_out[23]~23_combout\,
	combout => \round_unit|x_out\(23));

-- Location: IOIBUF_X41_Y8_N1
\plaintext[55]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(55),
	o => \plaintext[55]~input_o\);

-- Location: FF_X37_Y19_N9
\data_left[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(23),
	asdata => \plaintext[55]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(23));

-- Location: LCCOMB_X37_Y19_N28
\round_unit|x_out[24]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[24]~24_combout\ = key_word_0(24) $ (data_right(24) $ (((data_left(23) & data_left(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_word_0(24),
	datab => data_right(24),
	datac => data_left(23),
	datad => data_left(16),
	combout => \round_unit|x_out[24]~24_combout\);

-- Location: LCCOMB_X37_Y19_N30
\round_unit|x_out[24]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(24) = data_left(22) $ (\round_unit|x_out[24]~24_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(22),
	datad => \round_unit|x_out[24]~24_combout\,
	combout => \round_unit|x_out\(24));

-- Location: IOIBUF_X41_Y7_N1
\plaintext[56]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(56),
	o => \plaintext[56]~input_o\);

-- Location: FF_X37_Y19_N31
\data_left[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(24),
	asdata => \plaintext[56]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(24));

-- Location: LCCOMB_X38_Y18_N30
\data_right~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~26_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(26)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[26]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[26]~input_o\,
	datac => data_left(26),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~26_combout\);

-- Location: FF_X38_Y18_N31
\data_right[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~26_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(26));

-- Location: LCCOMB_X38_Y18_N10
\round_unit|x_out[26]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[26]~26_combout\ = key_word_0(26) $ (data_right(26) $ (((data_left(25) & data_left(18)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(25),
	datab => key_word_0(26),
	datac => data_right(26),
	datad => data_left(18),
	combout => \round_unit|x_out[26]~26_combout\);

-- Location: LCCOMB_X38_Y18_N4
\round_unit|x_out[26]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(26) = data_left(24) $ (\round_unit|x_out[26]~26_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(24),
	datad => \round_unit|x_out[26]~26_combout\,
	combout => \round_unit|x_out\(26));

-- Location: IOIBUF_X41_Y2_N15
\plaintext[58]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(58),
	o => \plaintext[58]~input_o\);

-- Location: FF_X38_Y18_N5
\data_left[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(26),
	asdata => \plaintext[58]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(26));

-- Location: LCCOMB_X38_Y18_N18
\round_unit|x_out[28]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[28]~28_combout\ = data_right(28) $ (key_word_0(28) $ (((data_left(27) & data_left(20)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_right(28),
	datab => key_word_0(28),
	datac => data_left(27),
	datad => data_left(20),
	combout => \round_unit|x_out[28]~28_combout\);

-- Location: LCCOMB_X38_Y18_N12
\round_unit|x_out[28]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(28) = data_left(26) $ (\round_unit|x_out[28]~28_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(26),
	datad => \round_unit|x_out[28]~28_combout\,
	combout => \round_unit|x_out\(28));

-- Location: IOIBUF_X37_Y0_N8
\plaintext[60]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(60),
	o => \plaintext[60]~input_o\);

-- Location: FF_X38_Y18_N13
\data_left[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(28),
	asdata => \plaintext[60]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(28));

-- Location: IOIBUF_X41_Y26_N1
\plaintext[22]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(22),
	o => \plaintext[22]~input_o\);

-- Location: LCCOMB_X37_Y19_N24
\data_right~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~22_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(22)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[22]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \plaintext[22]~input_o\,
	datac => data_left(22),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~22_combout\);

-- Location: FF_X37_Y19_N25
\data_right[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~22_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(22));

-- Location: LCCOMB_X31_Y19_N4
\key_word_0~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_word_0~24_combout\ = (\control_unit|present_state.IDLE~q\ & ((key_word_1(22)))) # (!\control_unit|present_state.IDLE~q\ & (\key_in[22]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_in[22]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	datad => key_word_1(22),
	combout => \key_word_0~24_combout\);

-- Location: FF_X31_Y19_N5
\key_word_0[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_word_0~24_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \key_word_0[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_word_0(22));

-- Location: LCCOMB_X37_Y19_N0
\round_unit|x_out[22]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[22]~22_combout\ = data_right(22) $ (key_word_0(22) $ (((data_left(14) & data_left(21)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(14),
	datab => data_right(22),
	datac => key_word_0(22),
	datad => data_left(21),
	combout => \round_unit|x_out[22]~22_combout\);

-- Location: LCCOMB_X37_Y19_N26
\round_unit|x_out[22]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(22) = data_left(20) $ (\round_unit|x_out[22]~22_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(20),
	datad => \round_unit|x_out[22]~22_combout\,
	combout => \round_unit|x_out\(22));

-- Location: IOIBUF_X41_Y3_N22
\plaintext[54]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(54),
	o => \plaintext[54]~input_o\);

-- Location: FF_X37_Y19_N27
\data_left[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(22),
	asdata => \plaintext[54]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(22));

-- Location: LCCOMB_X37_Y21_N24
\data_right~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~30_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(30)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[30]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[30]~input_o\,
	datab => \control_unit|present_state.IDLE~q\,
	datad => data_left(30),
	combout => \data_right~30_combout\);

-- Location: FF_X37_Y21_N25
\data_right[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~30_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(30));

-- Location: LCCOMB_X37_Y18_N0
\round_unit|x_out[30]~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[30]~30_combout\ = data_right(30) $ (key_word_0(30) $ (((data_left(29) & data_left(22)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(29),
	datab => data_left(22),
	datac => data_right(30),
	datad => key_word_0(30),
	combout => \round_unit|x_out[30]~30_combout\);

-- Location: LCCOMB_X37_Y18_N8
\round_unit|x_out[30]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(30) = data_left(28) $ (\round_unit|x_out[30]~30_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(28),
	datad => \round_unit|x_out[30]~30_combout\,
	combout => \round_unit|x_out\(30));

-- Location: IOIBUF_X41_Y25_N8
\plaintext[62]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(62),
	o => \plaintext[62]~input_o\);

-- Location: FF_X37_Y18_N9
\data_left[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(30),
	asdata => \plaintext[62]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(30));

-- Location: LCCOMB_X37_Y18_N20
\round_unit|x_out[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[0]~0_combout\ = data_right(0) $ (key_word_0(0) $ (((data_left(31) & data_left(24)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(31),
	datab => data_right(0),
	datac => data_left(24),
	datad => key_word_0(0),
	combout => \round_unit|x_out[0]~0_combout\);

-- Location: LCCOMB_X37_Y18_N12
\round_unit|x_out[0]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(0) = data_left(30) $ (\round_unit|x_out[0]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(30),
	datad => \round_unit|x_out[0]~0_combout\,
	combout => \round_unit|x_out\(0));

-- Location: IOIBUF_X41_Y10_N8
\plaintext[32]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(32),
	o => \plaintext[32]~input_o\);

-- Location: FF_X37_Y18_N13
\data_left[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(0),
	asdata => \plaintext[32]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(0));

-- Location: LCCOMB_X36_Y18_N20
\data_right~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~0_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(0)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[0]~input_o\,
	datab => data_left(0),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~0_combout\);

-- Location: FF_X36_Y18_N21
\data_right[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~0_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(0));

-- Location: LCCOMB_X37_Y18_N28
\round_unit|x_out[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[2]~2_combout\ = data_right(2) $ (key_word_0(2) $ (((data_left(1) & data_left(26)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_right(2),
	datab => data_left(1),
	datac => key_word_0(2),
	datad => data_left(26),
	combout => \round_unit|x_out[2]~2_combout\);

-- Location: LCCOMB_X37_Y18_N4
\round_unit|x_out[2]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(2) = data_left(0) $ (\round_unit|x_out[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(0),
	datad => \round_unit|x_out[2]~2_combout\,
	combout => \round_unit|x_out\(2));

-- Location: IOIBUF_X41_Y2_N1
\plaintext[34]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(34),
	o => \plaintext[34]~input_o\);

-- Location: FF_X37_Y18_N5
\data_left[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(2),
	asdata => \plaintext[34]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(2));

-- Location: IOIBUF_X41_Y3_N15
\plaintext[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(2),
	o => \plaintext[2]~input_o\);

-- Location: LCCOMB_X37_Y18_N26
\data_right~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~2_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(2))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datab => data_left(2),
	datac => \plaintext[2]~input_o\,
	combout => \data_right~2_combout\);

-- Location: FF_X37_Y18_N27
\data_right[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~2_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(2));

-- Location: IOIBUF_X41_Y25_N22
\plaintext[4]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(4),
	o => \plaintext[4]~input_o\);

-- Location: LCCOMB_X37_Y21_N8
\data_right~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~4_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(4))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[4]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(4),
	datac => \plaintext[4]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~4_combout\);

-- Location: FF_X37_Y21_N9
\data_right[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~4_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(4));

-- Location: IOIBUF_X37_Y29_N15
\plaintext[6]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(6),
	o => \plaintext[6]~input_o\);

-- Location: LCCOMB_X37_Y21_N12
\data_right~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~6_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(6)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[6]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \plaintext[6]~input_o\,
	datac => data_left(6),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~6_combout\);

-- Location: FF_X37_Y21_N13
\data_right[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~6_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(6));

-- Location: LCCOMB_X37_Y21_N10
\data_right~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~7_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(7)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[7]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[7]~input_o\,
	datac => data_left(7),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~7_combout\);

-- Location: FF_X37_Y21_N11
\data_right[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~7_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(7));

-- Location: LCCOMB_X36_Y20_N14
\data_right~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~9_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(9)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[9]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[9]~input_o\,
	datab => data_left(9),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~9_combout\);

-- Location: FF_X36_Y20_N15
\data_right[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~9_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(9));

-- Location: IOIBUF_X35_Y0_N8
\plaintext[11]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(11),
	o => \plaintext[11]~input_o\);

-- Location: LCCOMB_X36_Y20_N22
\data_right~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~11_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(11))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[11]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datab => data_left(11),
	datad => \plaintext[11]~input_o\,
	combout => \data_right~11_combout\);

-- Location: FF_X36_Y20_N23
\data_right[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~11_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(11));

-- Location: IOIBUF_X41_Y20_N15
\plaintext[12]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(12),
	o => \plaintext[12]~input_o\);

-- Location: LCCOMB_X36_Y20_N28
\data_right~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~12_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(12))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[12]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(12),
	datab => \plaintext[12]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~12_combout\);

-- Location: FF_X36_Y20_N29
\data_right[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~12_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(12));

-- Location: IOIBUF_X35_Y0_N22
\plaintext[14]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(14),
	o => \plaintext[14]~input_o\);

-- Location: LCCOMB_X36_Y19_N12
\data_right~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~14_combout\ = (\control_unit|present_state.IDLE~q\ & ((data_left(14)))) # (!\control_unit|present_state.IDLE~q\ & (\plaintext[14]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \plaintext[14]~input_o\,
	datac => data_left(14),
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~14_combout\);

-- Location: FF_X36_Y19_N13
\data_right[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~14_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(14));

-- Location: IOIBUF_X37_Y0_N15
\plaintext[15]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(15),
	o => \plaintext[15]~input_o\);

-- Location: LCCOMB_X36_Y19_N22
\data_right~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~15_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(15))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[15]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(15),
	datac => \plaintext[15]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~15_combout\);

-- Location: FF_X36_Y19_N23
\data_right[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~15_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(15));

-- Location: IOIBUF_X41_Y12_N22
\plaintext[21]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(21),
	o => \plaintext[21]~input_o\);

-- Location: LCCOMB_X37_Y19_N6
\data_right~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~21_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(21))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[21]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => data_left(21),
	datac => \plaintext[21]~input_o\,
	datad => \control_unit|present_state.IDLE~q\,
	combout => \data_right~21_combout\);

-- Location: FF_X37_Y19_N7
\data_right[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~21_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(21));

-- Location: IOIBUF_X35_Y29_N22
\plaintext[28]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(28),
	o => \plaintext[28]~input_o\);

-- Location: LCCOMB_X38_Y18_N6
\data_right~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~28_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(28))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[28]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(28),
	datab => \plaintext[28]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	combout => \data_right~28_combout\);

-- Location: FF_X38_Y18_N7
\data_right[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~28_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(28));

-- Location: LCCOMB_X38_Y18_N20
\round_unit|x_out[29]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out[29]~29_combout\ = data_right(29) $ (key_word_0(29) $ (((data_left(28) & data_left(21)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(28),
	datab => data_right(29),
	datac => data_left(21),
	datad => key_word_0(29),
	combout => \round_unit|x_out[29]~29_combout\);

-- Location: LCCOMB_X38_Y18_N2
\round_unit|x_out[29]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \round_unit|x_out\(29) = data_left(27) $ (\round_unit|x_out[29]~29_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(27),
	datad => \round_unit|x_out[29]~29_combout\,
	combout => \round_unit|x_out\(29));

-- Location: IOIBUF_X39_Y0_N15
\plaintext[61]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(61),
	o => \plaintext[61]~input_o\);

-- Location: FF_X38_Y18_N3
\data_left[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \round_unit|x_out\(29),
	asdata => \plaintext[61]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \control_unit|ALT_INV_present_state.IDLE~q\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_left(29));

-- Location: IOIBUF_X41_Y6_N15
\plaintext[29]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(29),
	o => \plaintext[29]~input_o\);

-- Location: LCCOMB_X38_Y18_N24
\data_right~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~29_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(29))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[29]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \control_unit|present_state.IDLE~q\,
	datab => data_left(29),
	datac => \plaintext[29]~input_o\,
	combout => \data_right~29_combout\);

-- Location: FF_X38_Y18_N25
\data_right[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~29_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(29));

-- Location: IOIBUF_X41_Y14_N1
\plaintext[31]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(31),
	o => \plaintext[31]~input_o\);

-- Location: LCCOMB_X37_Y18_N30
\data_right~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \data_right~31_combout\ = (\control_unit|present_state.IDLE~q\ & (data_left(31))) # (!\control_unit|present_state.IDLE~q\ & ((\plaintext[31]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => data_left(31),
	datab => \plaintext[31]~input_o\,
	datac => \control_unit|present_state.IDLE~q\,
	combout => \data_right~31_combout\);

-- Location: FF_X37_Y18_N31
\data_right[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_right~31_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \control_unit|ALT_INV_present_state.COMPLETE~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => data_right(31));

ww_ciphertext(0) <= \ciphertext[0]~output_o\;

ww_ciphertext(1) <= \ciphertext[1]~output_o\;

ww_ciphertext(2) <= \ciphertext[2]~output_o\;

ww_ciphertext(3) <= \ciphertext[3]~output_o\;

ww_ciphertext(4) <= \ciphertext[4]~output_o\;

ww_ciphertext(5) <= \ciphertext[5]~output_o\;

ww_ciphertext(6) <= \ciphertext[6]~output_o\;

ww_ciphertext(7) <= \ciphertext[7]~output_o\;

ww_ciphertext(8) <= \ciphertext[8]~output_o\;

ww_ciphertext(9) <= \ciphertext[9]~output_o\;

ww_ciphertext(10) <= \ciphertext[10]~output_o\;

ww_ciphertext(11) <= \ciphertext[11]~output_o\;

ww_ciphertext(12) <= \ciphertext[12]~output_o\;

ww_ciphertext(13) <= \ciphertext[13]~output_o\;

ww_ciphertext(14) <= \ciphertext[14]~output_o\;

ww_ciphertext(15) <= \ciphertext[15]~output_o\;

ww_ciphertext(16) <= \ciphertext[16]~output_o\;

ww_ciphertext(17) <= \ciphertext[17]~output_o\;

ww_ciphertext(18) <= \ciphertext[18]~output_o\;

ww_ciphertext(19) <= \ciphertext[19]~output_o\;

ww_ciphertext(20) <= \ciphertext[20]~output_o\;

ww_ciphertext(21) <= \ciphertext[21]~output_o\;

ww_ciphertext(22) <= \ciphertext[22]~output_o\;

ww_ciphertext(23) <= \ciphertext[23]~output_o\;

ww_ciphertext(24) <= \ciphertext[24]~output_o\;

ww_ciphertext(25) <= \ciphertext[25]~output_o\;

ww_ciphertext(26) <= \ciphertext[26]~output_o\;

ww_ciphertext(27) <= \ciphertext[27]~output_o\;

ww_ciphertext(28) <= \ciphertext[28]~output_o\;

ww_ciphertext(29) <= \ciphertext[29]~output_o\;

ww_ciphertext(30) <= \ciphertext[30]~output_o\;

ww_ciphertext(31) <= \ciphertext[31]~output_o\;

ww_ciphertext(32) <= \ciphertext[32]~output_o\;

ww_ciphertext(33) <= \ciphertext[33]~output_o\;

ww_ciphertext(34) <= \ciphertext[34]~output_o\;

ww_ciphertext(35) <= \ciphertext[35]~output_o\;

ww_ciphertext(36) <= \ciphertext[36]~output_o\;

ww_ciphertext(37) <= \ciphertext[37]~output_o\;

ww_ciphertext(38) <= \ciphertext[38]~output_o\;

ww_ciphertext(39) <= \ciphertext[39]~output_o\;

ww_ciphertext(40) <= \ciphertext[40]~output_o\;

ww_ciphertext(41) <= \ciphertext[41]~output_o\;

ww_ciphertext(42) <= \ciphertext[42]~output_o\;

ww_ciphertext(43) <= \ciphertext[43]~output_o\;

ww_ciphertext(44) <= \ciphertext[44]~output_o\;

ww_ciphertext(45) <= \ciphertext[45]~output_o\;

ww_ciphertext(46) <= \ciphertext[46]~output_o\;

ww_ciphertext(47) <= \ciphertext[47]~output_o\;

ww_ciphertext(48) <= \ciphertext[48]~output_o\;

ww_ciphertext(49) <= \ciphertext[49]~output_o\;

ww_ciphertext(50) <= \ciphertext[50]~output_o\;

ww_ciphertext(51) <= \ciphertext[51]~output_o\;

ww_ciphertext(52) <= \ciphertext[52]~output_o\;

ww_ciphertext(53) <= \ciphertext[53]~output_o\;

ww_ciphertext(54) <= \ciphertext[54]~output_o\;

ww_ciphertext(55) <= \ciphertext[55]~output_o\;

ww_ciphertext(56) <= \ciphertext[56]~output_o\;

ww_ciphertext(57) <= \ciphertext[57]~output_o\;

ww_ciphertext(58) <= \ciphertext[58]~output_o\;

ww_ciphertext(59) <= \ciphertext[59]~output_o\;

ww_ciphertext(60) <= \ciphertext[60]~output_o\;

ww_ciphertext(61) <= \ciphertext[61]~output_o\;

ww_ciphertext(62) <= \ciphertext[62]~output_o\;

ww_ciphertext(63) <= \ciphertext[63]~output_o\;

ww_done <= \done~output_o\;
END structure;


