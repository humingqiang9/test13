-- math_operations.adb
-- Тело пакета Ada, реализующее основные математические операции.

package body Math_Operations is

   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   function Divide(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Деление на ноль!";
      end if;
      return A / B;
   end Divide;

   procedure Square(X : in out Integer) is
   begin
      X := X * X;
   end Square;

end Math_Operations;