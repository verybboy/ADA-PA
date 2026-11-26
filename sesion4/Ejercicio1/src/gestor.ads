package gestor is
   protected type Controlador is
      entry iniciarLectura;
      entry iniciarEscritura;
      procedure terminarLectura;
      procedure terminarEscritura;
   private
      NumeroLeyendo:Integer:=0;
      Escribiendo:Boolean:=False;
      TurnoLectura:Boolean:=False;
   end Controlador;
end gestor;
