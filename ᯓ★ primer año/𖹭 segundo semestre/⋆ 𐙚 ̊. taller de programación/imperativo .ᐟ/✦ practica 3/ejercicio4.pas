{Implementar un programa que contenga:

    a. Un módulo que lea información de los finales rendidos por los alumnos de la Facultad de
Informática y los almacene en una estructura de datos. La información que se lee es legajo
(1000 a 1050), código de materia (1 a 25), fecha y nota. La lectura de los alumnos finaliza con
legajo 0. La estructura generada debe ser eficiente para la búsqueda por número de legajo y
para cada alumno deben guardarse los finales que rindió en una lista. Nota: No repetir
información!!!

    b. Un módulo que reciba la estructura generada en a. e informe, para cada alumno, su legajo y
su cantidad de finales aprobados (nota mayor o igual a 4).

    c. Un módulo que reciba la estructura generada en a. y un código de materia. El módulo debe
retornar la cantidad de alumnos que aprobó la materia recibida y la cantidad de alumnos que
desaprobó la materia recibida.

    d. Un módulo que reciba la estructura generada en a. y un valor entero. Este módulo debe
retornar la cantidad de alumnos con cantidad de finales rendidos igual al valor entero recibido.}

program ejercicio4;
type
	rango_nota= 1..10;
	rango_materia = 1..25;
	fecha = record
		dia: 1..31; 
		mes:1..12;
		anio: integer;
	end;
	
	alumno = record
		legajo: integer;
		codigo: rango_materia;
		fec: fecha;
		nota: rango_nota;
	end;
	
	finalAlu = record
		codigo:rango_materia;
		fec: fecha;
		nota: rango_nota;
	end;
	
	lista = ^nodo_lista;
	nodo_lista = record
		dato: finalAlu;
		sig: lista;
	end;
	
	aluFinales = record
		legajo: integer;
		finales: lista;
	end;
	arbol = ^nodo;
	nodo = record
		dato:aluFinales;
		HI: arbol;
		HD: arbol;
	end; 
	
procedure leerFecha(var f: fecha);
begin
	f.dia:= random(31) + 1;
	f.mes:= random(12) + 1;
	f.anio:= random(1) + 2026;
end;
	
procedure leerAlumno(var a: alumno);
var
	f:fecha;
begin
	writeln('Ingrese el legajo del alumno');
	readln(a.legajo);
	if(a.legajo <> 0) then begin
		a.codigo:= random(25)+1;
		leerFecha(f);
		a.fec:= f;
		a.nota:= random(10)+1;
	end;
end;

procedure agregarAdelante(var l:lista; a: alumno);
var
	nue: lista;
begin
	new(nue);
	nue^.dato.codigo:= a.codigo;
	nue^.dato.fec:= a.fec;
	nue^.dato.nota:= a.nota;
	nue^.sig:= l;
	l:= nue;
end;

procedure insertarElemento(var a: arbol; alu:alumno);
begin
	if(a= nil) then begin
		new(a);
		a^.dato.legajo:= alu.legajo;
		a^.dato.finales:= nil;
		agregarAdelante(a^.dato.finales, alu);
		a^.HI:= nil;
		a^.HD:= nil;
	end
	else begin
		if(alu.legajo = a^.dato.legajo) then
			agregarAdelante(a^.dato.finales, alu)
		else begin
			if(alu.legajo < a^.dato.legajo) then 
				insertarElemento(a^.HI, alu)
			else 
				insertarElemento(a^.HD, alu);
		end;
	end;
end;
	
procedure cargarAlumno(var a:arbol);
var
	alu: alumno;
begin
	a:= nil;
	leerAlumno(alu);
	while(alu.legajo <> 0) do begin
		insertarElemento(a, alu);
		leerAlumno(alu);
	end;
end;

procedure informarAlumnosConFinalesAprobados(a: arbol);
	function aprobados(l:lista): integer;
	begin
		if(l = nil) then aprobados:=0
		else begin
			if(l^.dato.nota >= 4) then
				aprobados:= 1 + aprobados(l^.sig)
			else
				aprobados:= aprobados(l^.sig);
		end;
	end;
begin
	if(a  <> nil) then begin
		informarAlumnosConFinalesAprobados(a^.HI);
		writeln('Legajo: ', a^.dato.legajo,
				'| Cantidad de finales aprobados: ', aprobados(a^.dato.finales));
		informarAlumnosConFinalesAprobados(a^.HD);
	end;
end;

procedure informarAlumnosAprobadosYDesaprobados(a:arbol; codigo: integer; var aprobo, desaprobo: integer);

	procedure contador(l: lista; codigo: integer; var aprobados, desaprobados: boolean);
	begin
		if(l <> nil) then begin
			if(l^.dato.codigo = codigo) then begin
				if(l^.dato.nota >= 4) then
					aprobados:= true
				else
					desaprobados:= true
			end;
			contador(l^.sig, codigo, aprobados, desaprobados);
		end;
	end;
	
var
	aprob, desap: boolean;
begin
	if(a <> nil) then begin
		informarAlumnosAprobadosYDesaprobados(a^.HI, codigo, aprobo, desaprobo);
		aprob:= false;
		desap:= false;
		contador(a^.dato.finales, codigo, aprob, desap);
		if(aprob) then
			aprobo:= aprobo + 1
		else if(desap) then
			desaprobo:= desaprobo + 1;
		informarAlumnosAprobadosYDesaprobados(a^.HD,codigo, aprobo, desaprobo);
	end;
end;


function finalesRendidos(a: arbol; valor: integer): integer;
	function contadorFinales(l:lista):integer;
	begin
		if(l= nil) then contadorFinales:= 0
		else
			contadorFinales:= 1 + contadorFinales(l^.sig);
	end;
begin
	if(a = nil) then finalesRendidos:=0
	else begin
		if(contadorFinales(a^.dato.finales) = valor) then
			finalesRendidos:= 1 + finalesRendidos(a^.HI, valor) + finalesRendidos(a^.HD, valor)
		else 
			finalesRendidos:=finalesRendidos(a^.HI, valor) + finalesRendidos(a^.HD, valor);
	end;
end;

procedure imprimirLista(l: lista);
begin
	while(l <> nil) do begin
		writeln('Materia: ', l^.dato.codigo,
				'| Fecha: ', l^.dato.fec.dia, '/', l^.dato.fec.mes, '/', l^.dato.fec.anio,
				'| Nota: ', l^.dato.nota);
		l:= l^.sig;
	end;
end;

procedure imprimirArbol(a: arbol);
begin
	if(a <> nil ) then begin
		imprimirArbol(a^.HI);
		writeln('Legajo: ', a^.dato.legajo);
		imprimirLista(a^.dato.finales);
		imprimirArbol(a^.HD);
	end;
end;
	
var
	a: arbol;
	codigo,aprobo,desaprobo, valor: integer;
	
BEGIN
	randomize;
	aprobo:= 0;
	desaprobo:= 0;
	cargarAlumno(a);
	imprimirArbol(a);
	informarAlumnosConFinalesAprobados(a);
	writeln('Ingrese un codigo (1 al 25)');
	readln(codigo);
	informarAlumnosAprobadosYDesaprobados(a, codigo, aprobo, desaprobo);
	writeln('Cantidad de alumons que aprobaron sus finales: ', aprobo);
	writeln('Cantidad de alumnos que desaprobaron sus fainles: ', desaprobo);
	writeln;
	writeln('Ingrese un valor');
	readln(valor);
	writeln('Cantidad de alumnos con finales rendidos igual al valor ', valor, ': ', finalesRendidos(a, valor));
END.

