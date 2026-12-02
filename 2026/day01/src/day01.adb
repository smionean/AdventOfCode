--+-------------------------------------------------------------------------+--
--|                                                                         |--
--|                                                                         |--
--|                          github.com/smionean                            |--
--|                                                                         |--
--|                                                                         |--
--+-------------------------------------------------------------------------+--
--|   * Project name : Advent of Code 2026 : 01
--|   * Name : Simon Beàn
--|   * Date : Tue Dec  1 20:21:06 EST 2026
--|
--|   * Filename : day01.adb
--|
--|   * Description (fr) : Défi Calnedrier de l'Avent 2026
--|                        Jour 01
--|
--|                 (en) : Advent Of Code Challenge 2026
--|                        Day 01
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
with Ada.Containers.Ordered_Maps;

procedure Day01 is

   type List_ID is array (1 .. 3) of Natural;
   package Dict_ID is new
     Ada.Containers.Ordered_Maps
       (Key_Type     => Natural,
        Element_Type => Natural);
   use Dict_ID;

   procedure Find_Max (Dict : in Dict_ID.Map; A_List_ID : out List_ID) is
      C : Dict_ID.Cursor;
   begin
      A_List_ID := (0, 0, 0);
      for C in Dict.Iterate loop
         if A_List_ID (1) = 0
           or else Element (C) > Dict.Element (A_List_ID (1))
         then
            A_List_ID (3) := A_List_ID (2);
            A_List_ID (2) := A_List_ID (1);
            A_List_ID (1) := Key (C);
         elsif A_List_ID (2) = 0
           or else Element (C) > Dict.Element (A_List_ID (2))
         then
            A_List_ID (3) := A_List_ID (2);
            A_List_ID (2) := Key (C);
         elsif A_List_ID (3) = 0
           or else Element (C) > Dict.Element (A_List_ID (3))
         then
            A_List_ID (3) := Key (C);
         end if;
      end loop;
   end Find_Max;

   procedure Find_Min (Dict : in Dict_ID.Map; A_List_ID : out List_ID) is
      C : Dict_ID.Cursor;
   begin
      A_List_ID := (Natural'Last, Natural'Last, Natural'Last);
      for C in Dict.Iterate loop
         if A_List_ID (1) = Natural'Last
           or else Element (C) < Dict.Element (A_List_ID (1))
         then
            A_List_ID (3) := A_List_ID (2);
            A_List_ID (2) := A_List_ID (1);
            A_List_ID (1) := Key (C);
         elsif A_List_ID (2) = Natural'Last
           or else Element (C) < Dict.Element (A_List_ID (2))
         then
            A_List_ID (3) := A_List_ID (2);
            A_List_ID (2) := Key (C);
         elsif A_List_ID (3) = Natural'Last
           or else Element (C) < Dict.Element (A_List_ID (3))
         then
            A_List_ID (3) := Key (C);
         end if;
      end loop;
   end Find_Min;

   procedure Execute (fichier : in String) is
      Input         : File_Type;
      Reponse       : Integer := 0;
      Reponse_2     : Integer := 0;
      A_List_ID_Max : List_ID := (0, 0, 0);
      A_List_ID_Min : List_ID := (Natural'Last, Natural'Last, Natural'Last);
      Dict          : Dict_ID.Map := Dict_ID.Empty_Map;
      --C         : Dict_ID.Cursor;

   begin
      Open (File => Input, Mode => In_File, Name => fichier);
      -- Get Data
      while not End_Of_File (Input) loop
         declare
            ID : Natural := Natural'Value (Get_Line (Input));
            Nb : Natural := 0;
         begin
            if Dict.Contains (ID) then
               Dict.Replace (ID, Dict.Element (ID) + 1);
            else
               Dict.Insert (ID, 1);
            end if;
            Nb := Dict.Element (ID);

         end;
      end loop;

      --  put_line ("Dict : ");
      --  for C in Dict.Iterate loop
      --     Put_Line
      --       (Natural'Image (Key (C)) & " => " & Natural'Image (Element (C)));
      --  end loop;

      Find_Max (Dict, A_List_ID_Max);

      put_line ("Max 1 : " & Natural'Image (A_List_ID_Max (1)));
      put_line ("Max 2 : " & Natural'Image (A_List_ID_Max (2)));
      put_line ("Max 3 : " & Natural'Image (A_List_ID_Max (3)));

      Reponse := A_List_ID_Max (1) * A_List_ID_Max (2) * A_List_ID_Max (3);

      Find_Min (Dict, A_List_ID_Min);

      New_Line;
      put_line ("Min 1 : " & Natural'Image (A_List_ID_Min (1)));
      put_line ("Min 2 : " & Natural'Image (A_List_ID_Min (2)));
      put_line ("Min 3 : " & Natural'Image (A_List_ID_Min (3)));

      Reponse_2 := A_List_ID_Min (1) * A_List_ID_Min (2) * A_List_ID_Min (3);

      Close (Input);

      Put_Line ("Results (part1) : " & Reponse'Img);
      Put_Line ("Results (part2) : " & Reponse_2'Img);
   end Execute;

begin
   Put_Line ("TEST");
   Execute ("data/test.txt");

   New_Line;
   Put_Line ("CHALLENGE DAY 01");
   Execute ("data/input.txt");
end Day01;
