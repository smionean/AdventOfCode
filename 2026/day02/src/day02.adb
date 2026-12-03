--+-------------------------------------------------------------------------+--
--|                                                                         |--
--|                                                                         |--
--|                          github.com/smionean                            |--
--|                                                                         |--
--|                                                                         |--
--+-------------------------------------------------------------------------+--
--|   * Project name : Advent of Code 2025 : 02
--|   * Name : Simon Beàn
--|   * Date : Wed Dec  2 17:28:51 EST 2026
--|
--|   * Filename : day02.adb
--|
--|   * Description (fr) : Défi Calnedrier de l'Avent 2026
--|                        Jour 02
--|
--|                 (en) : Advent Of Code Challenge 2026
--|                        Day 02
--|
--|   #AdaAdventOfCode25
--|
--+-------------------------------------------------------------------------+--
--|   * Changelog *
--|
--|
--+-------------------------------------------------------------------------+--

with Ada.Text_IO;              use Ada.Text_IO;
with Ada.Text_IO.Text_Streams; use Ada.Text_IO.Text_Streams;
with Ada.Strings.Fixed;
with Ada.Strings.Maps;

procedure Day02 is
   type Waitpoint is (R, O, Y, G, B, V);

   Waitpoint_Matrix_Distance :
     constant array (Waitpoint, Waitpoint) of Natural :=
       ((6, 1, 2, 3, 4, 5),
        (5, 6, 1, 2, 3, 4),
        (4, 5, 6, 1, 2, 3),
        (3, 4, 5, 6, 1, 2),
        (2, 3, 4, 5, 6, 1),
        (1, 2, 3, 4, 5, 6));

   procedure Add_New_Program_Line
     (Program_Line     : in String;
      New_Program_Line : in out String;
      Waitpoint_Char   : in Character;
      Position         : in out Natural)
   is
      N : Natural := 0;
   begin
      N :=
        Ada.Strings.Fixed.Count
          (Program_Line, Ada.Strings.Maps.To_Set (Waitpoint_Char));
      if N > 0 then
         for I in Position + 1 .. Position + N loop
            New_Program_Line (I) := Waitpoint_Char;
         end loop;
         Position := Position + N;
      end if;
   end Add_New_Program_Line;

   function Execute_Program_Line (Program_Line : in String) return Natural is
      Reponse     : Natural := 0;
      Waitpoint_1 : Waitpoint;
      Waitpoint_2 : Waitpoint;
   begin
      for I in Program_Line'First .. Program_Line'Last - 1 loop
         Waitpoint_1 := Waitpoint'Value (Program_Line (I .. I));
         Waitpoint_2 := Waitpoint'Value (Program_Line (I + 1 .. I + 1));
         Reponse :=
           Reponse + Waitpoint_Matrix_Distance (Waitpoint_1, Waitpoint_2);
      end loop;
      return Reponse;
   end Execute_Program_Line;

   procedure Execute (fichier : in String) is
      Input     : File_Type;
      Reponse   : Integer := 1;
      Reponse_2 : Integer := 0;
   begin
      Open (File => Input, Mode => In_File, Name => fichier);
      -- Get Data
      while not End_Of_File (Input) loop
         declare
            Program_Line     : String := Get_Line (Input);
            New_Program_Line : String (1 .. Program_Line'Length + 1) :=
              (others => 'r');
            Waitpoint_1      : Waitpoint;
            Waitpoint_2      : Waitpoint;
            N                : Natural := 0;
            X                : Natural := 0;
         begin
            if Program_Line'Length > 0 then
               --  Put_Line ("Program_Line : " & Program_Line);

               Reponse := Execute_Program_Line (Program_Line) + 1;

               X := New_Program_Line'First;
               Add_New_Program_Line (Program_Line, New_Program_Line, 'r', X);
               Add_New_Program_Line (Program_Line, New_Program_Line, 'v', X);
               Add_New_Program_Line (Program_Line, New_Program_Line, 'b', X);
               Add_New_Program_Line (Program_Line, New_Program_Line, 'g', X);
               Add_New_Program_Line (Program_Line, New_Program_Line, 'y', X);
               Add_New_Program_Line (Program_Line, New_Program_Line, 'o', X);

               Reponse_2 := Execute_Program_Line (New_Program_Line);

            end if;
         end;
      end loop;
      Close (Input);

      Put_Line ("Results (part1) : " & Reponse'Img);
      Put_Line ("Results (part2) : " & Reponse_2'Img);
   end Execute;

begin
   Put_Line ("TEST");
   Execute ("data/test.txt");

   New_Line;
   Put_Line ("CHALLENGE DAY 02");
   Execute ("data/input.txt");
end Day02;
