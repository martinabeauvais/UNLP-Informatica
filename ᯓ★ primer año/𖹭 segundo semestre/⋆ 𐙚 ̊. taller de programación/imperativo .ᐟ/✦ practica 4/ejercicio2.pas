{Descargar el programa ImperativoEjercicioClase3.pas de la clase anterior e incorporar lo
necesario para:

    i. Informar el número de socio más grande. Debe invocar a un módulo recursivo que
retorne dicho valor.

    ii. Informar los datos del socio con el número de socio más chico. Debe invocar a un
módulo recursivo que retorne dicho socio.

    iii. Leer un valor entero e informar si existe o no existe un socio con ese valor. Debe
invocar a un módulo recursivo que reciba el valor leído y retornar verdadero o falso.

    iv. Leer dos valores e informar la cantidad de socios cuyos códigos se encuentran
comprendidos entre los valores leídos. Debe invocar a un módulo recursivo que reciba
los valores leídos y retorne la cantidad solicitada.}

Program ejercicio2;

type 
    rangoEdad = 12..100;
    rangoSocio = 100..150;
    cadena15 = string [15];
    socio = record
        numero: rangoSocio;
        nombre: cadena15;
        edad: rangoEdad;
    end;
    arbol = ^nodoArbol;
    nodoArbol = record
        dato: socio;
        HI: arbol;
        HD: arbol;
    end;
    conjunto = set of rangoSocio;

procedure GenerarArbol (var a: arbol);

    Procedure CargarSocio (var s: socio; var conj: conjunto);
    var vNombres:array [0..9] of string= ('Ana', 'Jose', 'Luis', 'Ema', 'Ariel', 'Pedro', 'Lena', 'Lisa', 'Martin', 'Lola'); 
    
    begin
        s.numero:= random (51) + 100;
        while (s.numero in conj) do 
            s.numero:= random (51) + 100;
        If (s.numero <> 100) then begin
            conj:= conj + [s.numero];
            s.nombre:= vNombres[random(10)];
            s.edad:= 12 + random (79);
        end;
    end;  

    Procedure InsertarElemento (var a: arbol; elem: socio);
    Begin
        if (a = nil) then begin
            new(a);
            a^.dato:= elem; 
            a^.HI:= nil; 
            a^.HD:= nil;
        end
        else if (elem.numero < a^.dato.numero) then InsertarElemento(a^.HI, elem)
            else InsertarElemento(a^.HD, elem); 
    End;

var unSocio: socio;  
    conj: conjunto;
Begin
    writeln;
    writeln ('----- Ingreso de socios y armado del arbol ----->');
    writeln;
    a:= nil;
    conj:=[];
    CargarSocio (unSocio, conj);
    while (unSocio.numero <> 100) do begin
        writeln ('Numero generado: ', unSocio.numero);
        InsertarElemento (a, unSocio);
        CargarSocio (unSocio, conj);
    end;
    writeln;
    writeln ('//////////////////////////////////////////////////////////');
    writeln;
end;

procedure InformarSociosOrdenCreciente (a: arbol);

    procedure InformarDatosSociosOrdenCreciente (a: arbol);
    begin
        if (a <> nil) then begin
            InformarDatosSociosOrdenCreciente (a^.HI);
            writeln ('Numero: ', a^.dato.numero, ' Nombre: ', a^.dato.nombre, ' Edad: ', a^.dato.edad);
            InformarDatosSociosOrdenCreciente (a^.HD);
        end;
    end;

Begin
    writeln;
    writeln ('----- Socios en orden creciente por numero de socio ----->');
    writeln;
    InformarDatosSociosOrdenCreciente (a);
    writeln;
    writeln ('//////////////////////////////////////////////////////////');
    writeln;
end;


procedure InformarNumeroSocioConMasEdad (a: arbol);

    procedure actualizarMaximo(var maxValor,maxElem : integer; nuevoValor, nuevoElem : integer);
	begin
        if (nuevoValor >= maxValor) then
        begin
            maxValor := nuevoValor;
            maxElem := nuevoElem;
        end;
	end;
	procedure NumeroMasEdad (a: arbol; var maxEdad: integer; var maxNum: integer);
	begin
        if (a <> nil) then
        begin
            actualizarMaximo(maxEdad,maxNum,a^.dato.edad,a^.dato.numero);
            numeroMasEdad(a^.hi, maxEdad,maxNum);
            numeroMasEdad(a^.hd, maxEdad,maxNum);
        end; 
	end;

var maxEdad, maxNum: integer;
begin
    writeln;
    writeln ('----- Informar Numero Socio Con Mas Edad ----->');
    writeln;
    maxEdad := -1;
    NumeroMasEdad (a, maxEdad, maxNum);
    if (maxEdad = -1) then writeln ('Arbol sin elementos')
    else begin
        writeln;
        writeln ('Numero de socio con mas edad: ', maxNum);
        writeln;
    end;
    writeln;
    writeln ('//////////////////////////////////////////////////////////');
    writeln;
end;

procedure AumentarEdadNumeroImpar (a: arbol);

    function AumentarEdad (a: arbol): integer;
    var resto: integer;
    begin
        if (a = nil) 
        then AumentarEdad:= 0
        else begin
                resto:= a^.dato.edad mod 2;
                if (resto = 1) then a^.dato.edad:= a^.dato.edad + 1;
                AumentarEdad:= resto + AumentarEdad (a^.HI) + AumentarEdad (a^.HD);
            end;  
    end;

begin
    writeln;
    writeln ('----- Cantidad de socios con edad aumentada ----->');
    writeln;
    writeln ('Cantidad: ', AumentarEdad (a));
    writeln;
    writeln;
    writeln ('//////////////////////////////////////////////////////////');
    writeln;
end;

procedure InformarSociosOrdenDecreciente(a: arbol);
begin
	if(a <> nil) then begin
		InformarSociosOrdenDecreciente(a^.HD);
		writeln('Numero:', a^.dato.numero, '|', 'Nombre:', a^.dato.nombre, '|', 'Edad:', a^.dato.edad);
		InformarSociosOrdenDecreciente(a^.HI);
	end;
end;

procedure InformarExistenciaNombreSocio(a: arbol);
	function buscarSocio(a: arbol; nom: string): boolean;
	begin
		if(a = nil) then buscarSocio:= false
		else begin
			if(a^.dato.nombre = nom) then
				buscarSocio:= true
			else begin
				buscarSocio:= buscarSocio(a^.HI, nom) or buscarSocio(a^.HD, nom);
			end;
		end;
	end;

var
	nom: string;
	ok: boolean;
begin
	ok:= false;
	writeln('Ingrese un nombre');
	readln(nom);
	ok:= buscarSocio(a, nom);
	if(ok) then writeln('VERDADERO')
	else writeln('FALSO');
end;

{Informar la cantidad de socios. Debe invocar a un módulo recursivo que retorne dicha cantidad. }
function cantidadSocios(a: arbol): integer;
	begin
		if(a = nil) then cantidadSocios:= 0
		else 
			cantidadSocios:= 1 + cantidadSocios(a^.HI) + cantidadSocios(a^.HD);
	end;

procedure InformarCantidadSocios(a: arbol);
var
	cant: integer;
begin
	writeln;
	writeln('//////////////////////////////////////');
	writeln('--- Cantidad de socios ---');
	cant:= cantidadSocios(a);
	writeln(cant);
end;

procedure InformarPromedioDeEdad(a: arbol);
{Informar el promedio de edad de los socios. Debe invocar al módulo recursivo del inciso vii e invocar a un módulo recursivo que retorne la suma de las edades de los socios.}
	function sumaTotal(a: arbol): integer;
	begin
		if(a = nil) then sumaTotal:= 0
		else
			sumaTotal:= a^.dato.edad + sumaTotal(a^.HI) + sumaTotal(a^.HD);
	end;
	
var
	prom: real;
begin
	prom:= (sumaTotal(a)/cantidadSocios(a));
	writeln;
	writeln('//////////////////////////////////');
	writeln('--- Promedio de edades ----');
	writeln(prom:0:2);
end;

{PRACTICA 4: INCISO 2 
* i. Informar el número de socio más grande. Debe invocar a un módulo recursivo que
retorne dicho valor.
ii. Informar los datos del socio con el número de socio más chico. Debe invocar a un
módulo recursivo que retorne dicho socio.
iii. Leer un valor entero e informar si existe o no existe un socio con ese valor. Debe
invocar a un módulo recursivo que reciba el valor leído y retornar verdadero o falso.
iv. Leer dos valores e informar la cantidad de socios cuyos códigos se encuentran
comprendidos entre los valores leídos. Debe invocar a un módulo recursivo que reciba
los valores leídos y retorne la cantidad solicitada.
}

{i. Informar el número de socio más grande. Debe invocar a un módulo recursivo que
retorne dicho valor.}
function NumeroDeSocioMasGrande(a: arbol): integer;
begin
	if(a = nil) then NumeroDeSocioMasGrande:= -1
	else begin
		if(a^.HD = nil) then 
			NumeroDeSocioMasGrande:= a^.dato.numero
		else 
			NumeroDeSocioMasGrande:= NumeroDeSocioMasGrande(a^.HD);
	end;	
end;

procedure InformarNumeroDeSocioMasChico(a: arbol);
	function minimo(a: arbol): arbol;
	begin
		if(a = nil) then minimo:= nil
		else begin
			if(a^.HI = nil) then
				minimo:= a
			else
				minimo:= minimo(a^.HI);
		end;
	end;
var
	min: arbol;
begin
	min:= minimo(a);
	if(min = nil) then
		writeln('No hay socios ingresados.')
	else 
		writeln('Nombre del socio:', min^.dato.nombre, ' | Número de socio más chico es:', min^.dato.numero, ' | Edad: ', min^.dato.edad);
end;

{iii. Leer un valor entero e informar si existe o no existe un socio con ese valor. Debe
invocar a un módulo recursivo que reciba el valor leído y retornar verdadero o falso.}
procedure InformarExistenciaDeSocio(a: arbol);

	function existe(a: arbol; num: integer): boolean;
	begin
		if(a = nil) then existe:= false
		else begin
			if(a^.dato.numero = num) then
				existe:= true
			else begin
				if(num < a^.dato.numero) then 
					existe:= existe(a^.HI, num)
				else
					existe:= existe(a^.HD, num);
			end;
		end;
	end;
var
	num: integer;
	ok: boolean;
begin
	writeln;
	writeln('Ingrese numero de socio:');
	readln(num);
	ok:= existe(a, num);
	if(ok) then
		writeln('El socio con numero ', num, 'existe')
	else
		writeln('El socio no existe');
end;

{iv. Leer dos valores e informar la cantidad de socios cuyos códigos se encuentran
comprendidos entre los valores leídos. Debe invocar a un módulo recursivo que reciba
los valores leídos y retorne la cantidad solicitada.}

procedure InformarCantidadDeSocios(a: arbol);

	function contador(a: arbol; num1, num2: integer): integer;
	begin
		if(a = nil) then contador:= 0
		else begin
			if(a^.dato.numero > num1) and (a^.dato.numero < num2) then
				contador:= 1 + contador(a^.HI, num1, num2) + contador(a^.HD, num1, num2)	
			else begin
				if(a^.dato.numero > num1) then
					contador:= contador(a^.HI, num1, num2)
				else 
					if(a^.dato.numero < num2) then
						contador:= contador(a^.HD, num1, num2)
			end;
		end;
	end;
var
	num1, num2: integer;
begin
	writeln;
	writeln('Ingrese un valor: ');
	readln(num1);
	writeln('Ingrese un valor (mayor al anterior ingresado):');
	readln(num2);
	writeln('La cantidad de socios entre ambos numeros es ', contador(a, num1, num2));
end;


var 
    a: arbol; 
Begin
    randomize;
    GenerarArbol (a);
    InformarSociosOrdenCreciente (a);
    InformarSociosOrdenDecreciente (a); 
    InformarNumeroSocioConMasEdad (a);
    AumentarEdadNumeroImpar (a);
    InformarSociosOrdenCreciente (a);
    InformarExistenciaNombreSocio (a);
    InformarCantidadSocios (a);
    InformarPromedioDeEdad (a);
    writeln('El número de socio más grande es:', NumeroDeSocioMasGrande(a));
    InformarNumeroDeSocioMasChico(a);
    InformarExistenciaDeSocio(a);
    InformarCantidadDeSocios(a);
End.

