{Una veterinaria desea procesar la información de las consultas realizadas durante el año.
De cada consulta se conoce: número de consulta, número de historia clínica de la mascota,
fecha, tipo de consulta y costo de la consulta. La lectura de las consultas finaliza cuando se
ingresa el número de consulta -1.

Implementar un programa que invoque a los siguientes módulos y compruebe el correcto
funcionamiento del mismo.

    a. Un módulo que retorne la información de las historias clínicas en un árbol binario de
búsqueda ordenado por número de historia clínica. Para cada historia clínica se debe
almacenar una lista con las consultas realizadas a la mascota correspondiente.

    b. Un módulo que imprima recursivamente todas las historias clínicas en orden creciente
de número.

    c. Un módulo que reciba el árbol y retorne el número de historia clínica con mayor
cantidad de consultas.

    d. Un módulo que reciba el árbol y un número de historia clínica. Debe retornar la
cantidad total de consultas realizadas a dicha mascota. 

    e. Un módulo que reciba el árbol y un valor de costo. Debe retornar la cantidad de
consultas cuyo costo supera el valor recibido.

    f. Un módulo que reciba el árbol y dos números de historia clínica. Debe retornar el costo
total de las consultas correspondientes a las historias clínicas comprendidas entre
ambos números, inclusive.

    g. Un módulo que reciba el árbol y genere una nueva estructura ordenada por número de
historia clínica, donde cada historia aparezca una única vez junto con el costo total
acumulado de sus consultas.}

program Actividad5;
type
	fecha = record
		dia: 1..31;
		mes: 1..12;
		anio: integer;
	end;
	consulta = record
		numero: integer;
		historiaCli: integer;
		fec: fecha;
		tipo: string;
		costo: real;
	end;
	
	mascota = record
		numero: integer;
		fec: fecha;
		tipo: string;
		costo: real;
	end;
	
	lista = ^nodoLi;
	nodoLi = record
		dato: mascota;
		sig: lista;
	end;
	
	animal = record
		numCli: integer;
		info: lista;
	end;
	
	arbol = ^nodo;
	nodo = record
		dato: animal;
		HI: arbol;
		HD: arbol;
	end;
	
	{--- INCISO G ---}
	incisoG = record
		numCli: integer;
		totalCosto: real;
	end;
	
	arbol2 =^nodo2;
	nodo2 = record
		dato: incisoG;
		HI: arbol2;
		HD: arbol2;
	end;
	
	
procedure cargarArbol(var a: arbol);
	procedure leerFecha(var f: fecha);
	begin
		f.dia:= random(31) + 1;
		f.mes:= random(12) + 1;
		f.anio:= random(1) + 2026;
	end;
		
	procedure leerConsulta(var c: consulta);
	var vConsulta:array [0..9] of string= ('Fiebre', 'Temblor', 'Vomito', 'Desparasitar', 'Vacuna', 'Dermatologia', 'Cardiologia', 'Cirugia', 'Oncologia', 'Oftalmologia'); 
		f: fecha;
	begin
		c.numero:= random(50) - 1;
		if(c.numero <> - 1) then begin
			c.historiaCli:= random(25) + 1;
			leerFecha(f);
			c.fec:= f;
			c.tipo:= vConsulta[random(10)];
			c.costo:= random(100) + 1;
		end;
	end;

	procedure agregarAdelante(var l: lista; c: consulta);
	var
		nue: lista;
	begin
		new(nue);
		nue^.dato.numero:= c.numero;
		nue^.dato.fec:= c.fec;
		nue^.dato.tipo:= c.tipo;
		nue^.dato.costo:= c.costo;
		nue^.sig:= l;
		l:= nue;
	end;


	procedure insertarElemento(var a: arbol; c: consulta);
	begin
		if(a = nil) then begin
			new(a);
			a^.dato.numCli:= c.historiaCli;
			a^.dato.info:= nil;
			agregarAdelante(a^.dato.info, c);
			a^.HI:= nil;
			a^.HD:= nil;
		end
		else begin
			if(c.historiaCli = a^.dato.numCli) then 
				agregarAdelante(a^.dato.info, c)
			else begin
				if(c.historiaCli < a^.dato.numCli) then 
					insertarElemento(a^.HI, c)
				else 
					insertarElemento(a^.HD, c);
			end;
		end;
	end;
var
	c: consulta;
begin
	leerConsulta(c);
	while(c.numero <> -1) do begin
		insertarElemento(a, c);
		leerConsulta(c);
	end;
end;


{--- INCISO B ---}
procedure imprimirLista(l: lista);
begin
	while(l <> nil) do begin
		writeln('| Numero de consulta: ', l^.dato.numero,
				'| Fecha: ', l^.dato.fec.dia, '/', l^.dato.fec.mes, '/', l^.dato.fec.anio,
				'| Tipo de consulta: ', l^.dato.tipo,
				'| Costo: ', l^.dato.costo:0:2);
		l:= l^.sig;
	end;
end;

procedure enOrden(a: arbol);
begin
	if(a <> nil) then begin
		enOrden(a^.HI);
		writeln('Numero mascota: ', a^.dato.numCli);
		imprimirLista(a^.dato.info);
		enOrden(a^.HD);
	end;
end;

{--- INCISO C ---}
function HistoriaClinicaConMayorConsultas(a: arbol): integer;
	function contador(l: lista): integer;
	begin
		if(l = nil) then contador:= 0
		else 
			contador:= 1 + contador(l^.sig);
	end;
	
	procedure buscarMaximo(a: arbol; var max, maxNum: integer);
	var
		cant: integer;
	begin
		if(a <> nil) then begin
			cant:= contador(a^.dato.info);
			if(cant > max) then begin
				max:= cant;
				maxNum:= a^.dato.numCli;
			end;
			buscarMaximo(a^.HI, max, maxNum);
			buscarMaximo(a^.HD, max, maxNum);
		end;
	end;
var
	max, maxNum: integer;
begin
	max:= -1;
	maxNum:= -1;
	buscarMaximo(a, max, maxNum);
	HistoriaClinicaConMayorConsultas:= maxNum;
end;

{--- INCISO D ---}
function CantidadTotalDeConsultas(a: arbol; num: integer):integer;
	function contadorConsultas(l: lista): integer;
	begin
		if(l=nil) then contadorConsultas:= 0
		else
			contadorConsultas:= 1 + contadorConsultas(l^.sig);
	end;
begin
	if(a = nil) then CantidadTotalDeConsultas:= 0
	else begin
		if(a^.dato.numCli = num) then
			CantidadTotalDeConsultas:= contadorConsultas(a^.dato.info)
		else begin 
			if(a^.dato.numCli < num) then 
				CantidadTotalDeConsultas:= CantidadTotalDeConsultas(a^.HD, num)
			else
				CantidadTotalDeConsultas:= CantidadTotalDeConsultas(a^.HI, num);
		end;
	end;
end;

{--- INCISO E ---}
function CantidadDeCostoSuperior(a: arbol; valor: integer): integer;

	function contadorLista(l: lista; num: integer): integer;
	begin
		if(l = nil) then contadorLista:= 0
		else begin
			if(l^.dato.costo > num)then 
				contadorLista:= 1 + contadorLista(l^.sig, num)
			else
				contadorLista:= contadorLista(l^.sig, num);
		end;
	end;
begin
	if(a = nil) then CantidadDeCostoSuperior:= 0
	else begin
		CantidadDeCostoSuperior:= contadorLista(a^.dato.info, valor) + CantidadDeCostoSuperior(a^.HI, valor) + CantidadDeCostoSuperior(a^.HD, valor);
	end;
end;

{--- INCISO F ---}
function total(l:lista): real;
begin
	if(l = nil) then total:= 0
	else begin
		total:= l^.dato.costo + total(l^.sig);
	end;
end;
	
function MontoTotalEntreDosHistoriasClinicas(a: arbol; num1, num2: integer): real;
var
	suma: real;
begin
	if(a = nil) then MontoTotalEntreDosHistoriasClinicas:= 0
	else begin
		suma:= 0;
		if(a^.dato.numCli >= num1) and (a^.dato.numCli <= num2) then 
			suma:= total(a^.dato.info) + MontoTotalEntreDosHistoriasClinicas(a^.HI, num1, num2) + MontoTotalEntreDosHistoriasClinicas(a^.HD, num1, num2)
		else begin 
			if(a^.dato.numCli >= num1) then 
				suma:= suma + MontoTotalEntreDosHistoriasClinicas(a^.HI, num1, num2)
			else 
				if(a^.dato.numCli <= num2) then 
					suma:= suma + MontoTotalEntreDosHistoriasClinicas(a^.HD, num1, num2);
		end;
		MontoTotalEntreDosHistoriasClinicas:= suma;
	end;
end;

{--- INCISO G ---}
procedure generarNuevoArbol(a: arbol; var a2: arbol2);
begin
	if(a = nil) then 
		a2:= nil
	else begin
		new(a2);
		a2^.dato.numCli:= a^.dato.numCli;
		a2^.dato.totalCosto:= total(a^.dato.info);
		
		generarNuevoArbol(a^.HI, a2^.HI);
		generarNuevoArbol(a^.HD, a2^.HD);
	end;
end;

var
	a:arbol;
	valor, num1, num2: integer;
BEGIN
	randomize;
	a:= nil;
	cargarArbol(a);
	enOrden(a);
	writeln;
	writeln('El numero de historia clinica con mayor cantidad de consultas es: ', HistoriaClinicaConMayorConsultas(a));
	writeln;
	writeln('Ingrese un valor:');
	readln(valor);
	writeln('Cantidad de consultas cuyo costo supera el valor ingresado: ', CantidadDeCostoSuperior(a, valor));
	writeln('Ingrese un numero de historia clinica:');
	readln(num1);
	writeln('Ingrese un numero de historia clinica (mayor al anterior):');
	readln(num2);
	writeln('Monto total entre ambas historias: ', MontoTotalEntreDosHistoriasClinicas(a, num1, num2));
END.