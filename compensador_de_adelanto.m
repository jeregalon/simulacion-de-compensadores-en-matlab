% El compensador de adelanto se usa cuando se quiere modificar
% apreciablemente los polos que dominan la respuesta
%
% Procedimiento:
%
% 1- Determinar, según las especificaciones del diseño, ¿cuál debe ser la
% localización de los polos dominantes o más influyentes?
%
% 2- Determinar la ubicación del polo y el cero del compensador utilizando
% la condición de fase
%
% 3- Determinar el valor de la ganancia del compensador desde la condición
% de magnitud
%%
% Ejemplo 7_1 del Ogata 3ra edición:
%
g = tf(4,[1 2 0]);
% Se desea que phi y wn de los polos dominantes sea 0.5 y 4
% s1 = -phi*wn + j*wn*sqrt(1-phi^2)
% s1 = -0.5*4 + j*4*sqrt(1-0.5^2)
% s1 = -2 + 3.46j
% s2 = -2 - 3.46j
rlocus(g);
% polos actuales: -1 + 1.73j
%                 -1 - 1.73j
%
% El compensador de adelanto tiene la forma:
%  Kc * (S + Z)
% --------------
%    (S + P)
% Decido colocar un cero en -3
%  Kc * (S + 3)
% --------------
%    (S + P)
%
% Para hallar la localización del polo del compensador utilizo la condición
% de fase
%              4 * Kc * (S + 3)
% G*Gc(s) = -----------------------
%            S * (S + 2) * (S + P)
%
% Condición del ángulo en el polo deseado:
Pd = -2+3.46j;
AngP = pi + angle(Pd+3) - angle(Pd) - angle(Pd+2);
% AngP da 0.7653
P = imag(Pd)/tan(AngP) - real(Pd);
% P da 5.6017
%
gc = tf([1 3], [1 P]);
rlocus(g*gc);
% Kc para los polos deseados es 4.8
%
% Luego, el compensador queda finalmente:
%  4.8 * (S + 3)
% --------------
%  (S + 5.6017)

%%
% Ejemplo 6.6 Ogata 5ta edición
g = tf(10, [1 1 0]);
% Se desea que los polos dominantes del sistema tengan phi = 0.5 y wn = 3
% s1 = -phi*wn + j*wn*sqrt(1-phi^2)
% s1 = -0.5*3 + j*3*sqrt(1-0.5^2)
% s1 = -1.5 + 2.598j
% s2 = -1.5 - 2.598j
rlocus(g);
% los polos reales en lazo cerrado son -0.5 + 3.12j
%                                    y -0.5 - 3.12j
%
% Elijo el cero del compensador en S = -2
%
Pd = -1.5 + 2.598j;
%              10 * Kc * (S + 2)
% G*Gc(s) = -----------------------
%            S * (S + 1) * (S + P)
%
AngP = pi + angle(Pd+2) - angle(Pd) - angle(Pd+1);
% AngP da 0.6669
P = imag(Pd)/tan(AngP) - real(Pd);
% P da 4.8
gc = tf([1 2], [1 P]);
rlocus(g*gc);
% La Kc para obtener el polo deseado es 1.26
%
% Luego, el compensador queda finalmente:
%  1.26 * (S + 2)
% ---------------
%  (S + 4.8)
%
% El compensador de adelanto acelera el tiempo de establecimiento del
% sistema