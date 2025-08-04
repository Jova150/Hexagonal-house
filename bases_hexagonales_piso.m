clear all

Ltt=11800;%Largo total de la teja (entera sin cortar)
St=70;% Ancho de solapamiento cuando la teja se pone una sobre
att=1070;% Ancho de la teja sin solapar
AnchoPerfilExterior=100; %perfil 
AnchoPerfilInterior=100;
Vte=1100;%Vuelo techo

A35e=3.5*att-3*St;
a2tu=2*att-St;
alfa=atand((Ltt/3)/a2tu)

Htt=A35e/cosd(alfa)
theta=acosd(cosd(atand((Ltt/3)/a2tu))/cosd(60))592

RadioCubiertoTecho=Htt*cosd(theta)
RadioBaseExterior=RadioCubiertoTecho-(Vte+(AnchoPerfilExterior/2))
%A continuación sumo el pedacito que hace falta del espacio para el perfil
%esta sería la distancia mínima, por seguridad le sumo 20 cm = 200 mm
%Por margen de maniobra, igual quedo como con 2700 mm de vuelo eso no sería
%significativo.
RadioBaseInterior=RadioCubiertoTecho-((Ltt/3)*cosd(theta)+(AnchoPerfilInterior/2)+(AnchoPerfilInterior/2)*tand(30)+200)


dibujar_hexagonos_concentricos(RadioCubiertoTecho, RadioBaseExterior, RadioBaseInterior)

diffRadios=RadioBaseExterior-RadioBaseInterior
AnchoHabitacion=diffRadios*sind(60)

ALtt=Htt*sind(alfa)
%Este vuelo superior no tiene en cuenta la inclinción del techo
vueloSuperior=ALtt-(Ltt/3)