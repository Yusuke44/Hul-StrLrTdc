library IEEE, mylib;
use IEEE.STD_LOGIC_1164.ALL;

entity DCR_NetAssign_strhul is
  generic(
    kNumInputMZN  : integer:= 32
  );
  Port (
    mznInU  : in  std_logic_vector(kNumInputMZN-1 downto 0);
    dcrOutU : out std_logic_vector(kNumInputMZN-1 downto 0)
    );
end DCR_NetAssign_strhul;

architecture Behavioral of DCR_NetAssign_strhul is

begin
  dcrOutU(0)  <= NOT mznInU(15);
  dcrOutU(1)  <= mznInU(13);
  dcrOutU(2)  <= mznInU(11);
  dcrOutU(3)  <= NOT mznInU(9);
  dcrOutU(4)  <= mznInU(7);
  dcrOutU(5)  <= mznInU(5);
  dcrOutU(6)  <= mznInU(3);
  dcrOutU(7)  <= mznInU(1);
  dcrOutU(8)  <= mznInU(31);
  dcrOutU(9)  <= NOT mznInU(29);
  dcrOutU(10) <= mznInU(27);
  dcrOutU(11) <= NOT mznInU(25);
  dcrOutU(12) <= mznInU(23);
  dcrOutU(13) <= mznInU(21);
  dcrOutU(14) <= mznInU(19);
  dcrOutU(15) <= mznInU(17);
  dcrOutU(16) <= NOT mznInU(14);
  dcrOutU(17) <= mznInU(12);
  dcrOutU(18) <= mznInU(10);
  dcrOutU(19) <= mznInU(8);
  dcrOutU(20) <= mznInU(6);
  dcrOutU(21) <= mznInU(4);
  dcrOutU(22) <= mznInU(2);
  dcrOutU(23) <= mznInU(0);
  dcrOutU(24) <= mznInU(30);
  dcrOutU(25) <= NOT mznInU(28);
  dcrOutU(26) <= NOT mznInU(26);
  dcrOutU(27) <= mznInU(24);
  dcrOutU(28) <= mznInU(22);
  dcrOutU(29) <= mznInU(20);
  dcrOutU(30) <= mznInU(18);
  dcrOutU(31) <= mznInU(16);

end Behavioral;
