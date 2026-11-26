with Text_IO;

package body gestor is
   protected body Controlador is
      entry iniciarLectura
        when escribiendo=False and (TurnoLectura=True or iniciarEscritura'Count=0) is
      begin
         NumeroLeyendo:=NumeroLeyendo+1;
         Text_IO.Put_Line("------------Leer "&Integer'Image(iniciarLectura'Count));
         Text_IO.Put_Line("------------Escribir "&Integer'Image(iniciarEscritura'Count));
      end iniciarLectura;

      entry iniciarEscritura
        when escribiendo=False and NumeroLeyendo=0 and (TurnoLectura=False or iniciarLectura'Count=0) is
      begin
         escribiendo:=True;
         Text_IO.Put_Line("------------Leer "&Integer'Image(iniciarLectura'Count));
         Text_IO.Put_Line("------------Escribir "&Integer'Image(iniciarEscritura'Count));
      end iniciarEscritura;

      procedure terminarLectura is
      begin
         NumeroLeyendo:=NumeroLeyendo-1;
         TurnoLectura:=False;
         Text_IO.Put_Line("------------Leer "&Integer'Image(iniciarLectura'Count));
         Text_IO.Put_Line("------------Escribir "&Integer'Image(iniciarEscritura'Count));
      end terminarLectura;

      procedure terminarEscritura is
      begin
         escribiendo:=False;
         TurnoLectura:=True;
         Text_IO.Put_Line("------------Leer "&Integer'Image(iniciarLectura'Count));
         Text_IO.Put_Line("------------Escribir "&Integer'Image(iniciarEscritura'Count));
      end terminarEscritura;
   end Controlador;
end gestor;
