{Netflix ha publicado la lista de películas que estarán disponibles durante el mes de septiembre de 2025. De cada
película se conoce: código de película, código de género (1: acción, 2: aventura, 3: drana, 4: suspenso, 5: comedia,
6: bélico, 7: documental y 8: terror) y puntaje promedio otorgado por las críticas. Implementar un programa que invoque 
a módulos para cada uno de los siguientes puntos: 

    a. Lea los datos de películas, almacenarlos por orden de llegada y agrupados por 
código de género, y retornar en una estructura de datos adecuada. La lectura 
finaliza cuando se lee el código de la película -1. 

    b. Genere y retorne en un vector, para cada género, el código de película con 
mayor puntaje obtenido entre todas las críticas, a partir de la estructura 
generada en a). 

    c. Ordene los elementos del vector generado en b) por puntaje utilizando el 
método visto en la teoría. 

    d. Muestre el código de película con mayor puntaje y el código de película con 
menor puntaje, del vector obtenido en el punto c)}

program ejercicio3;

type
	ranG = 1..8;

	pelicula = record
		cod: integer;
		genero: ranG;
		puntaje: real;
	end;
	
	peliMax = record
		cod: integer;
		puntaje: real;
	end;
	
	lista = ^nodo;
	nodo = record
		dato: pelicula;
		sig: lista;
	end;
	vectorL = array[ranG] of lista;
	vectorG = array[ranG] of peliMax;
	
procedure inicializarVectores(var VL: vectorL; var VG: vectorG);
var
	i: integer;
begin
	for i:= 1 to 8 do begin
		VL[i]:= nil;
		VG[i].cod:= 0;
		VG[i].puntaje:= 0;
	end;
end;
	
procedure cargarVectorLista(var VL: vectorL);

	procedure leerPeli(var p: pelicula);
	begin
		p.cod:= random(100) - 1;
		if(p.cod <> -1) then begin
			p.genero:= random(8) + 1;
			p.puntaje:= random(100);
		end;
	end;
	
	procedure agregarAtras(var v: vectorL; p: pelicula);
	var 
		aux, ult: lista;
	begin
		new(aux);
		aux^.dato:= p;
		aux^.sig:= nil;
		if(v[p.genero] = nil) then begin
			v[p.genero]:= aux;
		end
		else begin
			ult:= v[p.genero];
			while(ult^.sig  <> nil) do 
				ult:= ult^.sig;
			ult^.sig:= aux;
		end;
	end;

var
	p:pelicula;
	
begin
	leerPeli(p);
	while(p.cod  <> -1)do begin
		agregarAtras(VL, p);
		leerPeli(p);
	end;
end;


{--- INCISO B ---}

procedure mayorPuntaje(var VG: vectorG; VL: vectorL);


	procedure devolverMP(var v: vectorG; l: lista; i: integer);
	begin
		v[i].puntaje:= -1;
		while(l<>nil) do begin
			if(l^.dato.puntaje > v[i].puntaje) then begin
				v[i].cod:= l^.dato.cod;
				v[i].puntaje:= l^.dato.puntaje; 
			end;
			l:=l^.sig;
		end;
	end;
	
var
	i: ranG;
	l: lista;
begin
	for i:= 1 to 8 do begin
		l:= VL[i];
		devolverMP(VG, l, i);
	end;
end;

procedure imprimirVectorG(v: vectorG);
var
	i: integer;
begin
	for i:=1 to 8 do begin
		writeln('-------------------------------');
		write('CODIGO DEL GENERO:',i, ' ', v[i].cod);
	end;
end;

{--- INCISO C ---}
procedure seleccion(var v: vectorG);
var
	i, j: integer;
	pos: ranG;
	item: peliMax;
begin
	for i:= 1 to 8-1 do begin
		pos:= i;
		for j:=(i+1) to 8 do 
			if(v[j].puntaje < v[pos].puntaje) then pos:= j;
			
		item:= v[pos];
		v[pos]:= v[i];
		v[i]:= item;
	end;
end;

procedure imprimirVectorGORDENADO(v: vectorG);
var
	i: integer;
begin
	for i:=1 to 8 do begin
		writeln('-------------------------------');
		write('PUNTAJE DEL GENERO:',i, ' ', v[i].puntaje);
	end;
end;


var
	VL: vectorL;
	VG: vectorG;

BEGIN
	randomize; 
	{--- INCISO A ---}
	inicializarVectores(VL, VG); 
	cargarVectorLista(VL);
	
	{--- INCISO B ---}
	mayorPuntaje(VG, VL);
	imprimirVectorG(VG);
	
	{--- INCISO C ---}
	writeln;
	seleccion(VG);
	imprimirVectorGORDENADO(VG);
	
	{--- INCISO D ---}
	writeln;
	writeln('EL CODIGO DE LA PELICULA CON MAYOR PUNTAJE ES ', ' ', VG[8].cod);
	writeln('EL CODIGO DE LA PELICULA CON MENOS PUNTAJE ES ', ' ', VG[1].cod);
END.

