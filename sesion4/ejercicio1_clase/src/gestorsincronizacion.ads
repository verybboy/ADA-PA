package GestorSincronizacion is

  protected type RecursoCompartido (TurnoInicialLectura : Boolean := True) is
      entry IniciarLectura;
      entry IniciarEscritura;
      procedure TerminarLectura;
      procedure TerminarEscritura;
      
      function TareasEsperandoLectura return Integer;
      function TareasEsperandoEscritura return Integer;
   private
      lectura:Boolean:=False;
      escritura:Boolean:=False;
      turnolectura:Boolean:=TurnoInicialLectura;
   end RecursoCompartido;

end GestorSincronizacion;
