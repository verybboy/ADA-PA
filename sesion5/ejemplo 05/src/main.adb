with Text_IO;
with Ada.Real_Time;
with Ada.Real_Time.Timing_Events;
with System;
use Ada.Real_Time;
use Ada.Real_Time.Timing_Events;
with SensorLectorP;
use SensorLectorP;
with ActuadorEscritorP;
use ActuadorEscritorP;

procedure Main is
   task type AlgoritmoControl(entrada:access SensorLector; salida:access ActuadorEscritor);
   task body AlgoritmoControl is
      datoEntrada:SensorDato;
      datoSalida:ActuadorDato;
   begin
      loop
         entrada.leer(datoEntrada);
         --procesar datos
         salida.escribir(datoSalida);
      end loop;
   end AlgoritmoControl;


   sl:aliased SensorLector;
   ae:aliased  ActuadorEscritor;
   control:AlgoritmoControl(sl'Access, ae'Access);
begin
   --  Insert code here.
   sl.iniciar;
   --delay 0.26;
   ae.iniciar;
   -- ¿Se ejecuta en paralelo al Algoritmo de Control?
end Main;



