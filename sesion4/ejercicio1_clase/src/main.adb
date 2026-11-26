with Text_IO; use Text_IO;
with GestorSincronizacion; use GestorSincronizacion;

procedure Main is
   task type Lector(idlector : Positive);
   task type Escritor(idescritor: Positive);

   type PtrLector is access Lector; --Puntero a Lector
   type PtrEscritor is access Escritor; --Puntero a Escritor
   type ArrayLectores is array(Positive range <>) of PtrLector;
   type ArrayEscritores is array(Positive range <>) of PtrEscritor;

   gestorsincro : RecursoCompartido(True);

   task body Lector is
      idtarea : Positive := idlector; --idlector();
   begin
      --Put_Line("Iniciando Tarea Lectura ..." & idtarea'Image);
      gestorsincro.IniciarLectura;
      Put_Line("Tarea lectora #" & idtarea'Image & " iniciando acceso para lectura de datos...");
      Put_Line(Integer'Image(gestorsincro.TareasEsperandoLectura) & " tareas esperando por lectura");
      Put_Line(Integer'Image(gestorsincro.TareasEsperandoEscritura) & " tareas esperando por escritura");

      Delay(1.0); -- simulación lectura
      -- temp := gestorsincro.LeeValor;
      gestorsincro.TerminarLectura;
      Put_Line("Tarea lectora #" & idtarea'Image & " ha liberado el acceso a la lectura.");
      Put_Line(Integer'Image(gestorsincro.TareasEsperandoLectura) & " tareas esperando por lectura");
      Put_Line(Integer'Image(gestorsincro.TareasEsperandoEscritura) & " tareas esperando por escritura");

   end Lector;

   task body Escritor is
      idtarea : Positive := idescritor;
   begin
      --Put_Line("Iniciando Tarea Escritura ..." & idtarea'Image);
      gestorsincro.IniciarEscritura;
      Put_Line("Tarea escritora #" & idtarea'Image & " iniciando acceso para escribir datos...");
      Put_Line(Integer'Image(gestorsincro.TareasEsperandoLectura) & " tareas esperando por lectura");
      Put_Line(Integer'Image(gestorsincro.TareasEsperandoEscritura) & " tareas esperando por escritura");

      Delay(2.0);

      gestorsincro.TerminarEscritura;
      Put_Line("Tarea escritora #" & idtarea'Image & " ha liberado el acceso de escritura.");
      Put_Line(Integer'Image(gestorsincro.TareasEsperandoLectura) & " tareas esperando por lectura");
      Put_Line(Integer'Image(gestorsincro.TareasEsperandoEscritura) & " tareas esperando por escritura");

   end Escritor;

   arrlectores : ArrayLectores(1..4);
   arrescritores : ArrayEscritores(1..10);

begin
   for i in arrescritores'Range loop
      arrescritores(i) := new Escritor(i);
   end loop;

   for i in arrlectores'Range loop
      arrlectores(i) := new Lector(i);
   end loop;

end Main;
