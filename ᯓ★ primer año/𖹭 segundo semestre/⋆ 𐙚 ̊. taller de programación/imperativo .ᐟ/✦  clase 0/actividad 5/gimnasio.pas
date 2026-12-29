{Un gimnasio necesita procesar las asistencias de sus clientes. Cada asistencia tiene día, mes, año,
número de cliente (entre 1 y 500) y la actividad realizada (valor entre 1 y 5). 

a. Implemente un módulo que retorne una lista de asistencias de clientes un gimnasio. Las asistencias 
dentro de la lista deben quedar ordenadas de menor a mayor por número de cliente. Generar aleatoriamente
los valores hasta generar un valor cero para el número de cliente. 

b. Implemente un módulo que reciba la lista generada en a) e imprima todos los valores de la lsita en el mismo 
orden que están almacenados.

c. Implemente un módulo que reciba la lista generada en a) y un número de cliente y retorne la cantidad de
asistencias del cliente recibido. Mostrar el resultado desde el programa principal.

d. Implemente un módulo que reciba la lista generada en a) y retorna la activadad con mayor cantidad de asistencias. 
Mostrar el resultado desde el programa principal.}

program gimnasio;
type    
    vector = array[1..5] of integer;

    gym = record
        dia: integer;
        mes: integer;
        anio: integer;
        numCli: integer;
        numAct: integer;
    end;

    lista = ^nodo;
    nodo = record
        dato: gym;
        sig: lista;
    end;

{--- INCISO A ---}

procedure vectorContador(var v: vector);
var
    i: integer;
begin
    for i:= 1 to 5 do 
        v[i]:= 0
end;

procedure CargarRegistro(var r: gym);
begin
    r.numCli:= random(501);
    if(r.numCli <> 0) then begin
        r.dia:= random(31) + 1;
        r.mes:= random(12) + 1;
        r.anio:= random(2026 - 2000 + 1) + 2000;
        r.numAct:= random(5) + 1;
    end;
end;

procedure AgregarALista(r: gym; var l: lista);
var
    act, ant, nue: lista;
begin
    new(nue);
    nue^.dato.dia:= r.dia;
    nue^.dato.mes:= r.mes;
    nue^.dato.anio:= r.anio;
    nue^.dato.numCli:= r.numCli;
    nue^.dato.numAct:= r.numAct;

    act:= l;
    ant:= nil;

    while(act <> nil) and (act^.dato.numCli < nue^.dato.numCli) do begin
        ant:= act;
        act:= act^.sig;
    end;

    if(ant = nil) then begin
        nue^.sig:= l;
        l:=nue;
    end
    else begin
        nue^.sig:= act;
        ant^.sig:= nue;
    end;
end;

procedure CargarListaOrdenada(var l: lista);
var
    r:gym;
begin
    CargarRegistro(r);
    while(r.numCli <> 0) do begin
        AgregarALista(r, l);
        CargarRegistro(r);
    end;
end;

{--- INCISO B ---}
procedure ImprimirListaOrdenada(l: lista);
begin
    while(l <> nil) do begin
        writeln(l^.dato.dia);
        writeln(l^.dato.mes);
        writeln(l^.dato.anio);
        writeln(l^.dato.numCli);
        writeln(l^.dato.numAct);
        l:= l^.sig;
    end;
end;

{--- INCISO C ---}
function cantAsistencias(l: lista; num: integer): integer;
var
	cant: integer;
begin
	cant:= 0;
	while(l <> nil) and (l^.dato.numCli <= num) do begin
		if(l^.dato.numCli = num) then begin
			cant:= cant + 1;
			l:= l^.sig;
		end
		else 
			l:= l^.sig;
	end;
	cantAsistencias:= cant;
end;


{--- INCISO D ---}
function maxAsistencias(v: vector; l: lista): integer;
var
	max, i: integer;
begin
	max:= -1;
	while (l <> nil) do 
	begin
		v[l^.dato.numAct]:= v[l^.dato.numAct] + 1;
		l:= l^.sig;
	end;
	
	for i:=1 to 5 do 
		if(v[i] > max) then begin
			max:= v[i];	
			maxAsistencias:= i;
		end;
end;


var
	l: lista;
	cant,num, maxAct: integer;
	v: vector;

BEGIN
	randomize;
	l:= nil;
	cant:= 0;
	vectorContador(v);
	CargarListaOrdenada(l);
	ImprimirListaOrdenada(l);
	writeln('Numero de cliente');
	readln(num);
	cant:= cantAsistencias(l,num);
	writeln('El cliente', ' ', num, ' ', 'tiene ', ' ', cant, ' ', 'asistencias');
	maxAct:= maxAsistencias(v, l);
	writeln('Actividad con mayor asistencias',' ' , maxAct);
END.