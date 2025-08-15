% Tiene esta forma:
%            Kc * a * (T * jw + 1)
% Gc(jw) = ------------------------
%               a * T * jw + 1
%
% 0.2 < a < 0.4 para un buen diseño
%
% Como este diseño produce atenuación en las bajas frecuencias, se toma 
% Compensador de adelanto RF
% Kc = 1 / a
%             T * jw + 1
% Gc(jw) = ----------------
%           a * T * jw + 1
%
% Ejemplo 9.1 Ogata 3ra edición:
g = tf(4, [1 2 0]);
% se quiere Kv = 20, MF de al menos 50 y MG de al menos 10
%                  T * s + 1          4 * K
% Kv = lim  s * ---------------- * ------------ = 20
%      s->0      a * T * s + 1       s (s + 2)
%
% K = 10 para cumplir con requisito de estado estacionario
%
[gm, pm, wgm, wpm] = margin(10*g)
margin(10*g);
pause
% Se tiene MG infinito y MF = 18 grados
mfd = 50; % margen de fase deseado
mseg = 6; % margen de seguridad
phi_max = mfd - pm + mseg; % fase máxima que podrá adelantar el compensador
%
% Hallando alpha:
alpha = (1 - sin(phi_max*pi/180)) / (1 + sin(phi_max*pi/180));
%
% Hallando tau:
mod = -20*log10(sqrt(alpha)) % modificación que va a provocar el compensador en la ganancia
bode(10*g) 
grid
wm = input('wm = '); % valor de w para el cual la atenuación es -mod
tau = 1/(sqrt(alpha)*wm);
%
% Graficando
gc=tf([tau 1], [alpha*tau 1]);
margin(10*g*gc);
% el MF da 50.6. Se cumple el requisito

