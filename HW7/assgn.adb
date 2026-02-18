package body Assgn is 
    
    procedure Init_Array (Arr: in out BINARY_ARRAY) is
   begin
      for I in Arr'Range loop
         Arr(I) := BINARY_NUMBER(Random mod 2);
      end loop;
   end Init_Array;

   procedure Print_Bin_Array (Arr: in BINARY_ARRAY) is
   begin
      for I in Arr'Range loop
         Put(Arr(I)'Image);
      end loop;
      New_Line;
   end Print_Bin_Array;

   procedure Reverse_Bin_Arr (Arr: in out BINARY_ARRAY) is
      Temp : BINARY_NUMBER;
   begin
      for I in 1 .. Arr'Length / 2 loop
         Temp := Arr(I);
         Arr(I) := Arr(Arr'Last - I + 1);
         Arr(Arr'Last - I + 1) := Temp;
      end loop;
   end Reverse_Bin_Arr;

   function Int_To_Bin (Num: in INTEGER) return BINARY_ARRAY is
      Bin : BINARY_ARRAY := (others => 0);
   begin
      for I in reverse Bin'Range loop
         Bin(I) := BINARY_NUMBER(Num mod 2);
         Num := Num / 2;
      end loop;
      return Bin;
   end Int_To_Bin;

   function Bin_To_Int (Arr: in BINARY_ARRAY) return INTEGER is
      Int : INTEGER := 0;
   begin
      for I in Arr'Range loop
         Int := Int * 2 + INTEGER(Arr(I));
      end loop;
      return Int;
   end Bin_To_Int;

   function "+" (Left, Right: in BINARY_ARRAY) return BINARY_ARRAY is
      Sum : BINARY_ARRAY := (others => 0);
      Carry : BINARY_NUMBER := 0;
   begin
      for I in reverse Left'Range loop
         Sum(I) := (Left(I) + Right(I) + Carry) mod 2;
         Carry := (Left(I) + Right(I) + Carry) / 2;
      end loop;
      return Sum;
   end "+";

   function "+" (Left: in INTEGER; Right: in BINARY_ARRAY) return BINARY_ARRAY is
   begin
      return Int_To_Bin(Left) + Right;
   end "+";

   function "-" (Left, Right: in BINARY_ARRAY) return BINARY_ARRAY is
      Diff : BINARY_ARRAY := (others => 0);
      Borrow : BINARY_NUMBER := 0;
   begin
      for I in reverse Left'Range loop
         if Left(I) - Borrow >= Right(I) then
            Diff(I) := Left(I) - Borrow - Right(I);
            Borrow := 0;
         else
            Diff(I) := Left(I) + 2 - Borrow - Right(I);
            Borrow := 1;
         end if;
      end loop;
      return Diff;
   end "-";

   function "-" (Left: in INTEGER; Right: in BINARY_ARRAY) return BINARY_ARRAY is
   begin
      return Int_To_Bin(Left) - Right;
   end "-";

end Assgn;