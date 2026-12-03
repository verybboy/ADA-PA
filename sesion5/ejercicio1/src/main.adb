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
   task type lector is
      entry leer(datoEntrada: out SensorDato);
   end lector;

   task type escritor is
      entry escribir(datoSalida: in ActuadorDato);
   end escritor;


   task type AlgoritmoControl(entrada:access Lector; salida:access Escritor);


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


   task body lector is
      entrada: SensorLector;
   begin
      entrada.iniciar;
      loop
         accept leer(datoEntrada: out SensorDato) do
            entrada.leer(datoEntrada);
         end leer;
      end loop;
   end lector;

   task body escritor is
      salida: ActuadorEscritor;
   begin
      salida.iniciar;
      loop
         accept escribir(datoSalida: in ActuadorDato) do
            salida.escribir(datoSalida);
         end escribir;
      end loop;
   end escritor;


   l:aliased lector;
   e:aliased escritor;
   control:AlgoritmoControl(l'Access, e'Access);
begin
   --  Insert code here.
   --delay 0.26;
   null;
end Main;



