{Una agencia dedicada a la venta de autos ha organizado su stock y, tiene la información de
los autos en venta. Implementar un programa que:

    a) Genere la información de los autos (patente, año de fabricación (2015..2026), marca,
color y modelo, finalizando con marca ‘MMM’) y los almacene en dos estructuras de
datos:
        i) Una estructura eficiente para la búsqueda por patente.

        ii) Una estructura eficiente para la búsqueda por marca.

    b) Invoque un módulo que reciba la estructura generada en el inciso a) i) y una marca y
retorne la cantidad de autos de dicha marca que posee la agencia.

    c) Invoque a un módulo que reciba la estructura generada en el inciso a) ii) y una marca y
retorne la cantidad de autos de dicha marca que posee la agencia.

    d) Invoque a un módulo que reciba el árbol generado en el inciso a) i) y retorne una
estructura con la información de los autos agrupados por año de fabricación.

    e) Invoque a un módulo que reciba el árbol generado en el inciso a) i) y una patente y
devuelva el modelo del auto con dicha patente.

    f) Invoque a un módulo que reciba el árbol generado en el inciso a) ii) y una patente y
devuelva el color del auto con dicha patente.}

program ejercicio2;
type
	rango_fabricacion = 2015..2026;
	auto = record
		patente: integer;
		anio: rango_fabricacion;
		marca: string;
		color: string;
		modelo: string;
	end;
	
	arbol_patente =  ^nodo1;
	nodo1 = record
		dato: auto;
		HI: arbol_patente;
		HD: arbol_patente;
	end;
	
	auto_marca = record
		patente: integer;
		anio: rango_fabricacion;
		color: string;
		modelo: string;
	end;
	
	lista_marca = ^nodo_marca;
	nodo_marca = record
		dato: auto_marca;
		sig: lista_marca;
	end;
	
	marca = record
		nombre: string;
		info: lista_marca;
	end;
	
	arbol_marca = ^nodo2;
	nodo2 = record
		dato: marca;
		HI: arbol_marca;
		HD: arbol_marca;
	end;
	
	autos_F = record
		patente: integer;
		marca: string;
		color: string;
		modelo: string;
	end;
	
	lista_autos = ^nodoF;
	nodoF = record
		dato:autos_F;
		sig: lista_autos;
	end;
	
	vector = array[rango_fabricacion] of lista_autos; 
	
	
procedure cargarArboles(var a: arbol_patente; var a2: arbol_marca);

	procedure leerAuto(var a: auto);
	var
		vMarca: array[1..9] of string = ('Toyota', 'Jaguar', 'Suzuki', 'Honda', 'Mercedes', 'MMM', 'Ferrari', 'Mclaren', 'Aston Martin');
		vColor: array[1..5] of string = ('Blanco', 'Rojo', 'Azul', 'Negro', 'Gris');
		vModelo: array[1..5] of string = ('Pickup', 'Minivan', 'Convertible', 'Sedan', 'SUV');
		
	begin
		a.marca := vMarca[random(9) + 1];
		if(a.marca <> 'MMM') then begin
			a.patente:= random(50) + 1;
			a.anio:= random(2026 - 2015 + 1) + 2015;
			a.color:= vColor[random(5)+1];
			a.modelo:= vModelo[random(5)+1];
		end;
	end;

	procedure insertarElemento(var a: arbol_patente; au: auto);
	begin
		if(a = nil) then begin
			new(a);
			a^.dato:=au;
			a^.HI:= nil;
			a^.HD:= nil;
		end
		else begin
			if( au.patente < a^.dato.patente) then 
				insertarElemento(a^.HI, au)
			else
				insertarElemento(a^.HD, au);
		end;
	end;

	procedure agregarAdelante(var l: lista_marca; au:auto);
	var
		nue: lista_marca;
	begin
		new(nue);
		nue^.dato.patente:= au.patente;
		nue^.dato.anio:= au.anio;
		nue^.dato.color:= au.color;
		nue^.dato.modelo:= au.modelo;
		nue^.sig:= l;
		l:= nue;
	end;

	procedure insertarElementoMarca(var a:arbol_marca; au: auto);
	begin
		if(a = nil) then begin
			new(a);
			a^.dato.nombre:= au.marca;
			a^.dato.info:= nil;
			agregarAdelante(a^.dato.info, au);
			a^.HI:= nil;
			a^.HD:= nil;
		end
		else begin
			if(au.marca = a^.dato.nombre) then
				agregarAdelante(a^.dato.info, au)
			else begin
				if(au.marca < a^.dato.nombre) then
					insertarElementoMarca(a^.HI, au)
				else
					insertarElementoMarca(a^.HD, au);
			end;
		end;
	end;
var
	au: auto;
begin
	a:= nil;
	a2:= nil;
	leerAuto(au);
	while(au.marca <> 'MMM') do begin
		insertarElemento(a, au);
		insertarElementoMarca(a2, au);
		leerAuto(au);
	end;
end;

function contadorIncisoB(a:arbol_patente; marca: string):integer;
begin
	if(a = nil) then contadorIncisoB:= 0
	else begin
		if(a^.dato.marca = marca) then
			contadorIncisoB:= 1 + contadorIncisoB(a^.HI, marca) + contadorIncisoB(a^.HD, marca)
		else 
			contadorIncisoB:= contadorIncisoB(a^.HI, marca) + contadorIncisoB(a^.HD, marca);
	end;
end;

function contadorIncisoC(a: arbol_marca; nom: string): integer;
	function contador(l: lista_marca): integer;
	begin
		if(l=nil) then contador:= 0
		else 
			contador:= 1 + contador(l^.sig);
	end;
begin
	if(a = nil) then contadorIncisoC:= 0
	else begin 
		if(a^.dato.nombre = nom) then
			contadorIncisoC:= contador(a^.dato.info)
		else begin
			if(nom > a^.dato.nombre) then 
				contadorIncisoC:= contadorIncisoC(a^.HD, nom) 
			else 
				contadorIncisoC:= contadorIncisoC(a^.HI, nom);
		end;
	end;
end;


function buscarPatente(a: arbol_patente; pan: integer):string;
begin
	if(a = nil) then buscarPatente:= 'No fue encontrado'
	else begin
		if(a^.dato.patente = pan) then
			buscarPatente:= a^.dato.modelo
		else begin
			if(pan < a^.dato.patente) then
				buscarPatente:= buscarPatente(a^.HI, pan)
			else 
					buscarPatente:= buscarPatente(a^.HD, pan);
		end;
	end;
end;

function IncisoF(a: arbol_marca; pan: integer): string;
	function buscar(l: lista_marca; pan: integer): string;
	begin
		if(l = nil) then buscar:= 'No fue encontrado'
		else begin
			if(l^.dato.patente = pan) then 
				buscar:= l^.dato.color
			else 
				buscar:= buscar(l^.sig, pan)
		end;
	end;
	
var
	aux: string;
begin
	if(a = nil) then IncisoF:= 'No fue encontrado'
	else begin
		aux:= buscar(a^.dato.info, pan);
		if(aux <> 'No fue encontrado') then 
			IncisoF:= aux
		else begin
			aux:= IncisoF(a^.HI, pan);
			if(aux <> 'No fue encontrado') then
				IncisoF:= aux
			else
				IncisoF:= IncisoF(a^.HD, pan);
		end;
	end;
end;




{--- IMPRIMIR ARBOLES ---}

procedure imprimirArbol(a: arbol_patente);
begin
	if(a <> nil) then begin
		imprimirArbol(a^.HI);
		writeln('Patente: ', a^.dato.patente,
				'| Año de fabricacion: ', a^.dato.anio, 
				'| Marca: ', a^.dato.marca,
				'| Color: ', a^.dato.color,
				'| Modelo: ', a^.dato.modelo);
		imprimirArbol(a^.HD);
	end;
end;

procedure imprimirArbolDos(a: arbol_marca);
	procedure imprimirLista(l:lista_marca);
	begin
		while(l<> nil) do begin
			writeln('Patente: ', l^.dato.patente,
					' | Anio de fabricacion: ', l^.dato.anio,
					' | Color: ', l^.dato.color,
					' | Modelo: ', l^.dato.modelo);
			l:= l^.sig;
		end;
	end;
	
begin
	if(a <> nil) then begin
		imprimirArbolDos(a^.HI);
		writeln('Marca: ', a^.dato.nombre);
		imprimirLista(a^.dato.info);
		imprimirArbolDos(a^.HD);
	end;
end;


procedure cargarVector(a: arbol_patente; var v: vector);
	procedure inicializar(var v: vector);
	var
		i: integer;
	begin
		for i:= 2015 to 2026 do 
			v[i]:= nil;
	end;

	procedure agregarAdelanteVector(var l: lista_autos; au: auto);
	var
		nue: lista_autos;
	begin
		new(nue);
		nue^.dato.patente:= au.patente;
		nue^.dato.marca:= au.marca;
		nue^.dato.color:= au.color;
		nue^.dato.modelo:= au.modelo;
		nue^.sig:= l;
		l:= nue;
	end;
begin
	if(a<>nil) then begin
		agregarAdelanteVector(v[a^.dato.anio], a^.dato);
		cargarVector(a^.HI, v);
		cargarVector(a^.HD, v);
	end;
end;

procedure imprimirAutosAgrupados(v: vector);

	{ Subprocedimiento recursivo: Imprime los autos de la lista de un año específico }
	procedure imprimirLista(l: lista_autos);
	begin
		{ Caso base: cuando l llega a nil, no hacemos nada y corta la recursión } 
		if (l <> nil) then begin
			writeln('   - Patente: ', l^.dato.patente, 
					' | Marca: ', l^.dato.marca, 
					' | Color: ', l^.dato.color, 
					' | Modelo: ', l^.dato.modelo);
			
			{ Llamado recursivo "achicando" el problema con el siguiente nodo } 
			imprimirLista(l^.sig);
		end;
	end;

var
	i: rango_fabricacion;
begin
	{ Recorremos secuencialmente los casilleros del vector (años 2015 a 2026) }
	for i := 2015 to 2026 do begin
		{ Si en ese año hay autos cargados (la lista no está vacía) }
		if (v[i] <> nil) then begin
			writeln('Anio de fabricacion: ', i, ':');
			imprimirLista(v[i]); { Invocamos a la impresión recursiva de la lista }
		end;
	end;
end;



var
	a: arbol_patente;
	a2: arbol_marca;
	nom, nom2: string;
	pan: integer;
	v:vector;

BEGIN
	randomize;
	cargarArboles(a, a2); //INCISO A 
	imprimirArbol(a);
	writeln;
	writeln('ARBOL NUMERO 2: ');
	writeln;
	imprimirArbolDos(a2);
	writeln('Ingrese marca');
	readln(nom);
	writeln('Cantidad de autos con marca ', nom, ' : ', contadorIncisoB(a, nom)); //INCISO B
	writeln('Ingrese otra marca');
	readln(nom2);
	writeln('Cantidad de autos con marca (en arbol 2) ', nom2, ' : ', contadorIncisoC(a2, nom2)); //INCISO C
	writeln;
	cargarVector(a, v);
	imprimirAutosAgrupados(v);
	writeln;
	writeln('Ingrese un numero de patente');
	readln(pan);
	writeln('El modelo de la patente ', pan, ' es ', buscarPatente(a, pan)); //INCISO E
	writeln;
	writeln('El auto con patente ', pan, ' es de color ', IncisoF(a2, pan)); //INCISO F
END.

