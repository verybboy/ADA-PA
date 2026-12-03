package body Monitor is
   protected body codigoControlador is
      procedure generar(codigo:out Integer) is
         intervalo:Ada.Real_Time.Time_Span:=Ada.Real_Time.Milliseconds(1000);
         hora:Ada.Real_Time.Time;
      begin
         --tardo un segundo en generar la clave
         hora:=Ada.Real_Time.Clock;
         hora:=hora+intervalo;
         dato:=1234;
         codigo:=dato;
         delay until hora;

         --activar el temporizador a los tres segundos
         nextTime:=Clock;
         nextTime:=nextTime+entradaPeriodo;
         Ada.Real_Time.Timing_Events.Set_Handler(entradaJitterControl, nextTime, Timer'Access);
      end generar;


      procedure validar(valor:in Integer) is
      begin
         if valor/=dato then
            Text_IO.Put_Line("Alarma");
         end if;

         --desactivar temporizador
         Ada.Real_Time.Timing_Events.Set_Handler(entradaJitterControl, nextTime, null);
      end validar;



      procedure Timer(event: in out Ada.Real_Time.Timing_Events.Timing_Event) is
      begin
         Text_IO.Put_Line("Alarma");
      end Timer;

   end codigoControlador;
end Monitor;
