% El compensador de atraso se utiliza cuando NO se quieren cambiar
% apreciablemente los polos dominantes, pero sí la ganancia para mejorar la
% respuesta del sistema en estado estacionario.
%
% El compensador de atraso tiene la forma siguiente:
%       Kc * (S + 1/T)
% Gc = ---------------
%       S + 1/(B * T)
%
% donde B > 1
%
% Paso 1: Se calcula B a través del requisito en estado estacionario:
%
% Kv =  lim  s * Gp
%      s -> 0
%
% Siendo Gp la planta. La Kv deseada, con el controlador incorporado, se
% calcula como:
%                   Kc * (S + 1/T)
% Kv' =  lim   s * --------------- * Gp
%       s -> 0  \    S + 1/(B * T)   /
%                \                  /
%                 \                / 
%                  \              / 
%                   \---> Kv  <--/
%
% Luego, Kv' = Kc * B * Kv
%
%        Kv'
% B = ---------
%      Kc * Kv
%
% Paso 2: Colocar el polo del compensador 10 veces alejado hacia el origen
% del menor de los polos diferentes de cero que tenga la planta
%
% Paso 3: Iterar colocando el polo más lejos todavía hasta obtener una
% respuesta satisfactoria (5 < B < 15 para un diseño adecuado)
%
%% Ejemplo 7.2 Ogata 3ra edición
g = tf(1.06, conv([1 1 0], [1 2]));
% Se desea Kv = 5 sin cambiar apreciablemente los polos dominantes
%                        1.06              1.06
% Kv = lim  S * ----------------------- = ------ = 0.53
%      S->0      S * (S + 1) * (S + 2)       2
%
%      Kv'             5
% B = ---- (Kc = 1) = ---- = 9.43 (se redondea a 10, nunca menor)
%      Kv             0.53
%
% El compensador tiene la forma:
%       Kc * (S + 1/T)
% Gc = ---------------
%       S + 1/(B * T)
% El polo tiene que ser 10 veces más cercano al origen que S = -1
% Entonces, 1/(B * T) = 1/10
%               B * T = 10
%                    T = 10/10 = 1
Z = 1;
P = 1/10;
gc = tf([1 Z], [1 P]);
rlocus(g*gc)
% El sistema se vuelve inestable
%
% Probando con el polo alejado 50 veces hacia el origen:
% Entonces, 1/(B * T) = 1/50
%               B * T = 50
%                    T = 50/10 = 5
Z = 1/5;
P = 1/50;
gc = tf([1 Z], [1 P]);
rlocus(g);
hold on
rlocus(g*gc)
hold off
lc_g=feedback(g, 1);
lc_g_gc=feedback(g*gc, 1);
step(lc_g);
hold on
step(lc_g_gc);
hold off
% No están lo suficientemente cerca
%
% Probando con el polo alejado 100 veces hacia el origen:
% Entonces, 1/(B * T) = 1/100
%               B * T = 100
%                    T = 100/10 = 10
Z = 1/10;
P = 1/100;
gc = tf([1 Z], [1 P]);
rlocus(g);
hold on
rlocus(g*gc)
hold off
lc_g=feedback(g, 1);
lc_g_gc=feedback(g*gc, 1);
step(lc_g);
hold on
step(lc_g_gc);
hold off
%
% No están lo suficientemente cerca
%
% Probando con el polo alejado 150 veces hacia el origen:
% Entonces, 1/(B * T) = 1/150
%               B * T = 150
%                    T = 150/10 = 15
Z = 1/15;
P = 1/150;
gc = tf([1 Z], [1 P]);
rlocus(g);
hold on
rlocus(g*gc)
hold off
lc_g=feedback(g, 1);
lc_g_gc=feedback(g*gc, 1);
step(lc_g);
hold on
step(lc_g_gc);
hold off
%
% Un poquito mejor
%
% Probando con el polo alejado 200 veces hacia el origen:
% Entonces, 1/(B * T) = 1/200
%               B * T = 200
%                    T = 200/10 = 20
Z = 1/20;
P = 1/200;
gc = tf([1 Z], [1 P]);
rlocus(g);
hold on
rlocus(g*gc)
hold off
lc_g=feedback(g, 1);
lc_g_gc=feedback(g*gc, 1);
step(lc_g);
hold on
pause
step(lc_g_gc);
hold off
%
% Probando con el polo alejado 250 veces hacia el origen:
% Entonces, 1/(B * T) = 1/250
%               B * T = 250
%                    T = 250/10 = 25
Z = 1/25;
P = 1/250;
gc = tf([1 Z], [1 P]);
rlocus(g);
hold on
rlocus(g*gc)
hold off
lc_g=feedback(g, 1);
lc_g_gc=feedback(g*gc, 1);
step(lc_g);
hold on
pause
step(lc_g_gc);
hold off
%
% Este es el mejor resultado
