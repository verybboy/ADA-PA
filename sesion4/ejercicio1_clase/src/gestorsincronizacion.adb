package body GestorSincronizacion is
-- begin
   protected body RecursoCompartido is
   
      entry IniciarLectura when not escritura and not lectura and turnolectura is 
      begin
         lectura:=True;
      end IniciarLectura;
      
      procedure TerminarLectura is
      begin
         lectura := False;
         if IniciarLectura'Count > 0 then
            turnolectura := False;
         end if;
      end TerminarLectura;
      
      entry IniciarEscritura
        when not lectura and not escritura and not turnolectura is
      begin
         escritura := True;
      end IniciarEscritura;
      
      procedure TerminarEscritura is
      begin
         escritura := False;
         if IniciarLectura'Count > 0 then
            turnolectura := True;
         end if;
      end TerminarEscritura;
      
      function TareasEsperandoLectura return Integer is
      begin
         return IniciarLectura'Count;
      end TareasEsperandoLectura;
      
      function TareasEsperandoEscritura return Integer is
      begin
         return IniciarEscritura'Count;
      end TareasEsperandoEscritura;
      
   end RecursoCompartido;
--begin
end GestorSincronizacion;
