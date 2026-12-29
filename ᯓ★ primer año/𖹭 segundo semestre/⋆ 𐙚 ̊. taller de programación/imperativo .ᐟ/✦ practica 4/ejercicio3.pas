{Un centro cultural desea procesar la información de las inscripciones a los talleres que
ofrece. De cada inscripción se conoce: número de inscripción, código de taller, número de
documento del participante y cantidad de clases a las que asistió.
La lectura de las inscripciones finaliza cuando se ingresa el número de inscripción -1.
Implementar un programa que invoque a los siguientes módulos y compruebe el correcto
funcionamiento del mismo.

    a. Un módulo que retorne la información de los talleres en una estructura de datos
eficiente para la búsqueda por código de taller. De cada taller deben almacenarse:
código de taller, cantidad total de participantes inscriptos y cantidad total de
asistencias registradas.

    b. Un módulo que imprima el contenido de la estructura ordenado por código de taller.

    c. Un módulo que retorne el código del taller con mayor cantidad de participantes
inscriptos.

    d. Un módulo que retorne la cantidad de talleres cuyos códigos sean menores que un
valor recibido como parámetro.

    e. Un módulo que retorne la cantidad total de asistencias correspondientes a los talleres
cuyos códigos se encuentren comprendidos entre dos valores recibidos como
parámetros, sin incluir dichos valores.}

program ejercicio3;

type
	inscripcion = record
		numero: integer;
		codigoTaller: integer;
		numDoc: integer;
		cantidad: integer;
	end; 
	
	taller = record
		codigo: integer;
		totalParticipantes: integer;
		asistencias: integer;
	end;
	
	arbol = ^nodo;
	nodo = record
		dato: taller;
		HI: arbol;
		HD: arbol;
	end;

{--- INCISO A ---}
procedure cargarArbol(var a: arbol);
	procedure leerInscripcion(var i: inscripcion);
	begin
		i.numero:= random(50) - 1;
		if(i.numero <> - 1) then begin
			i.codigoTaller:= random(15) + 1;
			i.numDoc:= random(100) + 1;
			i.cantidad:= random(20) + 1;
		end;
	end;

	procedure insertarElemento(var a: arbol; i: inscripcion);
	begin
		if(a = nil) then begin
			new(a);
			a^.dato.codigo:= i.codigoTaller;
			a^.dato.totalParticipantes:= 1;
			a^.dato.asistencias:= i.cantidad; 
			a^.HI:= nil;
			a^.HD:= nil;
		end
		else begin
			if(i.codigoTaller = a^.dato.codigo) then begin
				a^.dato.totalParticipantes:= 1 + a^.dato.totalParticipantes;
				a^.dato.asistencias:= a^.dato.asistencias + i.cantidad;
			end
			else 
				if(i.codigoTaller < a^.dato.codigo) then 
					insertarElemento(a^.HI, i)
				else 
					insertarElemento(a^.HD, i);
		end;
	end;
var
	i: inscripcion;
begin
	leerInscripcion(i);
	while(i.numero <> -1) do begin
		insertarElemento(a, i);
		leerInscripcion(i);
	end;
end;

{--- INCISO B ---}
procedure ImprimirArbol(a: arbol);
begin
	if(a<>nil) then begin
		ImprimirArbol(a^.HI);
		writeln('Codigo de taller: ', a^.dato.codigo,
				'| Total participantes: ', a^.dato.totalParticipantes,
				'| Asistencias registradas: ', a^.dato.asistencias);
		ImprimirArbol(a^.HD);
	end;
end;

{--- INCISO C ---}
procedure maximo(a: arbol; var max, maxTaller: integer);
begin
	if(a <> nil) then begin
		if(a^.dato.totalParticipantes > max) then begin
			max:= a^.dato.totalParticipantes;
			maxTaller:= a^.dato.codigo;
		end;
		maximo(a^.HI, max, maxTaller);
		maximo(a^.HD, max, maxTaller);
	end;
end;


{--- INCISO D ---}
function TalleresMenores(a: arbol; valor: integer): integer;
begin
	if(a = nil) then TalleresMenores:= 0
	else begin
		if(a^.dato.codigo < valor) then 
			TalleresMenores:= 1 + TalleresMenores(a^.HI, valor) + TalleresMenores(a^.HD, valor)
		else 
			TalleresMenores:= TalleresMenores(a^.HI, valor);
	end;
end;

{--- INCISO E ---}
function contadorAsistencias(a: arbol; num1, num2: integer): integer;
var
	suma: integer;
begin
	if(a = nil) then contadorAsistencias:= 0
	else begin
		suma:= 0;
		if(a^.dato.codigo > num1) and (a^.dato.codigo < num2) then 
			suma:= a^.dato.asistencias;
		if(a^.dato.codigo > num1) then
			suma:= suma + contadorAsistencias(a^.HI, num1, num2);
		if(a^.dato.codigo < num2) then 
			suma:= suma + contadorAsistencias(a^.HD, num1, num2);
		contadorAsistencias:= suma;
	end;
end;


var
	a: arbol;
	max, maxCod, valor, num1, num2: integer;

BEGIN
	randomize;
	a:= nil;
	cargarArbol(a);
	ImprimirArbol(a);
	
	max:= -1;
	maxCod:= -1;
	maximo(a, max, maxCod);
	writeln('El taller con más participantes es: ', maxCod);
	
	writeln;
	writeln('Ingrese un valor');
	readln(valor);
	writeln('Cantidad de talleres menor al valor: ', TalleresMenores(a, valor));
	
	writeln;
	writeln('Ingrese un valor:');
	readln(num1);
	writeln('Ingrese otro valor (mayor al anterior): ');
	readln(num2);
	writeln('Cantidad de asistencias: ', contadorAsistencias(a, num1, num2));
END.