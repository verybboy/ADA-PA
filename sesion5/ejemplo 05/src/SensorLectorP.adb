package body SensorLectorP is
      protected body SensorLector is
      procedure iniciar is
      begin
         datoDisponible:=False; --Para cuando se lea la primera vez el dato ya esté actualizado
         nextTime:=Clock+entradaPeriodo; --Definir el tiempo cuando va a lanzar el evento
         Ada.Real_Time.Timing_Events.Set_Handler(entradaJitterControl, nextTime, Timer'Access); --Aqui programa el evento, la hora a la que se lanza y el evento, y eso lo va a hacer cada X tiempo
      end iniciar;

      entry leer(dato:out SensorDato)
        when datoDisponible is
      begin
         dato:=leyendo;
         datoDisponible:=False;
         Text_IO.Put_Line("Leer");
      end leer;

      procedure Timer(event:in out Ada.Real_Time.Timing_Events.Timing_Event) is
      begin
         --obtener el dato y cargarlo en leyendo
         datoDisponible:=True;
         nextTime:=nextTime+entradaPeriodo;
         Ada.Real_Time.Timing_Events.Set_Handler(entradaJitterControl, nextTime, Timer'Access);
      end Timer;

   end SensorLector;
end SensorLectorP;


