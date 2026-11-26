with Text_IO;
with gestor;
use gestor;

procedure Main is

   task type leer;
   task type escribir;
   type listaLeer is array (1..10) of leer;
   type listaEscribir is array (1..4) of escribir;

   c:Controlador;

   task body leer is
   begin
      c.iniciarLectura;
      Text_IO.Put_Line("Leo");
      c.terminarLectura;
   end leer;

   task body escribir is
   begin
      c.iniciarEscritura;
      Text_IO.Put_Line("Escribir");
      c.terminarEscritura;
   end escribir;

   l:listaLeer;
   e:listaEscribir;
begin
   null;
end Main;



