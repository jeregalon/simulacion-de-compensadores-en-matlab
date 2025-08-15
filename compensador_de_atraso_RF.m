% Tiene esta forma:
%            Kc * B * (T * jw + 1)
% Gc(jw) = ------------------------
%               B * T * jw + 1
%
% 5 < B < 15 para un buen diseño
%
% Ejemplo 9.2 Ogata 3ra edición
%
g=tf(1,conv([1 1 0], [0.5 1]))
% se quiere Kv = 5, MF de al menos 40 y MG de al menos 10
mfd = 40; % margen de fase deseado
% K = 5 para cumplir requisito de estado estacionario
margin(5*g);
pause
% El MF que se tiene es de -13. El sistema es inestable
mseg = 12; % margen de seguridad. Se elige bien alto porque debido a la 
% inestabilidad del sistema
fase_wcn = -180 + mfd + mseg % fase a la que se quiere la nueva frecuencia 
% de cruce
wcn = input('Inserte frecuencia de cruce nueva: ');
atenuac = input('nueva atenuación: '); % lo que tiene que atenuar en 
% ganancia para lograr la frecuencia de cruce nueva
%
% Hallando beta y tau:
beta=10^(atenuac/20);
tau=10/wcn; % frecuencia de cruce 1/tau 10 veces menor que la frecuencia de 
% cruce nueva
%
% graficando:
gc=tf([tau 1], [beta*tau, 1]);
margin(5*g*gc);
% Se obtiene un MG de 14.5 y un MF de 46.6. Se cumplen los requisitos de
% respuesta de frecuencia
