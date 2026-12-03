with Ada.Real_Time;
use Ada.Real_Time;
with Monitor;
With Text_IO;

procedure Main is
   task type control;

   c:Monitor.codigoControlador; --¿Esta es la creacion del objeto protegido?
   task body control is
      package Integer_IO is new Text_IO.Integer_IO(Integer);
      tiempo:Ada.Real_Time.Time;
      intervalo:Ada.Real_Time.Time_Span:=Ada.Real_Time.Milliseconds(5000);
      codigo:Integer;
   begin
      tiempo:=Ada.Real_Time.clock;
      
      tiempo:=tiempo+intervalo;
      
      loop
         c.generar(codigo);
         Text_IO.Put_Line("Código "&codigo'img);
         Text_IO.Flush;
         Integer_IO.Get(codigo); --Lee código (el dato)
         c.validar(codigo); -- Valida codigo (el dato)
         delay until tiempo;
         tiempo:=tiempo+intervalo;
      end loop;
   end control;
   
   tarea:control; --¿Aquí se lanza la tarea?
begin
   null;
end Main;



