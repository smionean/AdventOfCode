--+-------------------------------------------------------------------------+--
--|                                                                         |--
--|                                                                         |--
--|                          github.com/smionean                            |--
--|                                                                         |--
--|                                                                         |--
--+-------------------------------------------------------------------------+--
--|   * Project name : Advent of Code 2025 : 03
--|   * Name : Simon Beàn
--|   * Date : Thu Dec  3 21:01:26 EST 2026
--|
--|   * Filename : day03.adb
--|
--|   * Description (fr) : Défi Calnedrier de l'Avent 2026
--|                        Jour 03
--|
--|                 (en) : Advent Of Code Challenge 2026
--|                        Day 03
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
with Ada.Containers.Vectors;
with Ada.Strings.Unbounded;    use Ada.Strings.Unbounded;
with Ada.Strings.Fixed;        use Ada.Strings.Fixed;

procedure Day03 is

   package Forest_Vector is new
     Ada.Containers.Vectors
       (Index_Type   => Positive,
        Element_Type => Unbounded_String);

   type Point is record
      X : Natural := 0;
      Y : Natural := 0;
   end record;

   function Get_Manathan
     (X                : in Natural;
      Y                : in Natural;
      Delta_X          : in Natural;
      Delta_Y          : in Natural;
      Forest_Dimension : in Natural;
      P2               : out Point;
      P3               : out Point;
      P4               : out Point) return Boolean is
   begin
      if X + Delta_X - 1 - Delta_Y < 1
        or else Y + Delta_Y + Delta_X - 1 < 1
        or else X - Delta_Y < 1
        or else Y + Delta_X - 1 < 1
        or else X + Delta_X - 1 > Forest_Dimension
        or else Y + Delta_Y > Forest_Dimension
        or else X + Delta_X - 1 - Delta_Y > Forest_Dimension
        or else Y + Delta_Y + Delta_X - 1 > Forest_Dimension
      then
         return False;
      end if;
      P2 := (X + Delta_X - 1, Y + Delta_Y);
      P3 := (X + Delta_X - 1 - Delta_Y, Y + Delta_Y + Delta_X - 1);
      P4 := (X - Delta_Y, Y + Delta_X - 1);
      return True;
   end Get_Manathan;

   function Count_Squares
     (Forest      : in Forest_Vector.Vector;
      Square_Size : in Natural;
      Is_Manathan : in Boolean := False) return Natural
   is
      Count                    : Natural := 0;
      Forest_Dimension         : Natural := Natural (Forest.Length);
      P2                       : Point;
      P3                       : Point;
      P4                       : Point;
      Square_Size_Manathan_Min : Natural := 1;
      Square_Size_Manathan_Max : Natural := Square_Size - 1;
      D                        : Natural := 1;
   begin
      for Y in Forest.First_Index .. Forest.Last_Index loop
         declare
            Line_Of_Forest : String := To_String (Forest.Element (Y));
            Is_Valid       : Boolean := False;
         begin
            for X in 1 .. Line_Of_Forest'Length loop
               if Line_Of_Forest (X) = '#' then
                  if Is_Manathan
                    or else
                      (X + Square_Size - 1 <= Forest_Dimension
                       and then Y + Square_Size - 1 <= Forest_Dimension)
                  then
                     if not Is_Manathan then
                        Square_Size_Manathan_Min := Square_Size;
                        Square_Size_Manathan_Max := Square_Size;
                        D := 0;
                     end if;
                     for Delta_X in
                       Square_Size_Manathan_Min .. Square_Size_Manathan_Max
                     loop
                        Is_Valid :=
                          Get_Manathan
                            (X,
                             Y,
                             Delta_X + D,
                             Square_Size - Delta_X,
                             Forest_Dimension,
                             P2,
                             P3,
                             P4);
                        if Is_Valid then
                           declare
                              Line_Of_Forest_2 : String :=
                                To_String (Forest.Element (P2.Y));
                              Line_Of_Forest_3 : String :=
                                To_String (Forest.Element (P3.Y));
                              Line_Of_Forest_4 : String :=
                                To_String (Forest.Element (P4.Y));
                           begin
                              if Line_Of_Forest_2 (P2.X) = '#'
                                and then Line_Of_Forest_3 (P3.X) = '#'
                                and then Line_Of_Forest_4 (P4.X) = '#'
                              then
                                 Count := Count + 1;
                              end if;
                           end;
                        end if;
                     end loop;

                  end if;
               end if;
            end loop;
         end;
      end loop;
      return Count;
   end Count_Squares;

   procedure Execute (fichier : in String) is
      Input            : File_Type;
      Reponse          : Integer := 0;
      Reponse_2        : Integer := 0;
      Forest           : Forest_Vector.Vector := Forest_Vector.Empty_Vector;
      Forest_Dimension : Natural := 0;
   begin
      Open (File => Input, Mode => In_File, Name => fichier);
      -- Get Data
      while not End_Of_File (Input) loop
         declare
            Line : String := Get_Line (Input);
         begin
            Forest.Append (To_Unbounded_String (Line));
            if Line'Length > Forest_Dimension then
               Forest_Dimension := Line'Length;
            end if;
         end;
      end loop;

      for Square_Size in 2 .. Forest_Dimension loop
         Reponse := Reponse + Count_Squares (Forest, Square_Size);
         Reponse_2 := Reponse_2 + Count_Squares (Forest, Square_Size, True);
      end loop;

      --  Tous les carrés = carrés droits + carrés inclinés
      Reponse_2 := Reponse + Reponse_2;

      Put_Line ("Forest_Dimension : " & Forest_Dimension'Img);
      Close (Input);

      Put_Line ("Results (part1) : " & Reponse'Img);
      Put_Line ("Results (part2) : " & Reponse_2'Img);
   end Execute;

begin
   Put_Line ("TEST");
   Execute ("data/test.txt");

   New_Line;
   Put_Line ("CHALLENGE DAY 03");
   Execute ("data/input.txt");
end Day03;
