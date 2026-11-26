with Ada.Real_Time
with ada.Calendar;
with Text_IO;
use Ada.Real_Time;

procedure Main is

	task type emisora;
	task type receptora is
		entry mensaje(val: Integer);
	end receptora;

	e:emisora;
	r:receptora;

	task body emisora is
		time:Ada.Real Time.Time;
		Intervalo:Ada:Real_Time.Time_Span:=Ada.Real_Time.Milliseconds(10000);
		a: Integer :=1;
	begin
		select
			delay 30.0;
		then abort
			time:=Ada.Real_Time.Clock+Intervalo;
			loop
				delay until time;
				time:=time+Intervalo;
				Text_IO.Put_Line("Tiempo "&Ada.Calendar.Day_Duration'Image(Ada.Calendar.Seconds(Ada.Calendar.Clock)));
				r.mensaje(a);
				a := a + 1;
			end loop;
		end select;
	end emisora;

	task body receptora is
		valor: Integer;
	begin
		loop
			select
				accept mensaje(val: Integer) do
					valor := val;
					Text_IO.PutLine("Mensaje: " & valor'Image);
				end mensaje;
			or
				delay 15.0;
				exit;
				-- abort receptora;
			end select;
		end loop;
	end receptora;

begin
	null;
end Main;
