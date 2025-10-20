
clc, clear, close all

num = [3];
den = [1 2 3];
ts = 0.1;

Gs=tf(num, den);
Gz=tf(num, den, ts);


delay=2;
Gz=tf(num, den, 'InputDelay', delay);


%impulse(Gs);
%figure()
%step(Gs)

[y,t] = step(Gs);
%figure();
%plot(t,y)

t = [0.1:0.1:30];
N = length(t);
a1 = ones(1, N/3)*5;
a2 = zeros(1, N/3)*15;
a3 = ones(1, N/3)*10;


u = [a2 a1 a3]';
[y1, tt1] = lsim(Gs, u, t);

plot(tt1, y1);





t1 = [0.1:0.1:40];
N1 = length(t1);
b1 = ones(1, N1/4)*5;
b2 = zeros(1, N1/4)*10;
b3 = linspace(15, 25, N1/4);
b4 = ones(1, N1/4)*25;

u2 = [b2 b1 b3 b4]';
[y2, tt2] = lsim(Gs, u2, t1);

plot(tt2, y2);
figure();
plot(t1, u2, '--');










clc; clear; close all;


%%%%%%%%%%%%% MAXIMOS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%




% --- Definición del sistema continuo ---
num = [3];
den = [1 2 3];
ts = 0.1;
Gs = tf(num, den);
Gz = tf(num, den, ts);

% --- Añadir retardo ---
delay = 2;
Gz = tf(num, den, 'InputDelay', delay);

%% ============================================================
% 1) RESPUESTA AL IMPULSO
% =============================================================
figure;
[y_imp, t_imp] = impulse(Gs);
plot(t_imp, y_imp, 'LineWidth', 1.2)
title('Respuesta al impulso')
xlabel('Tiempo (s)')
ylabel('Amplitud')
grid on

% Marcar el punto máximo
[max_imp, idx_imp] = max(y_imp);
hold on
plot(t_imp(idx_imp), max_imp, 'ro', 'MarkerSize', 8, 'LineWidth', 1.5)
text(t_imp(idx_imp), max_imp, sprintf('Máx = %.2f', max_imp), ...
    'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right')
hold off


%% ============================================================
% 2) RESPUESTA AL ESCALÓN
% =============================================================
figure;
[y_step, t_step] = step(Gs);
plot(t_step, y_step, 'LineWidth', 1.2)
title('Respuesta al escalón')
xlabel('Tiempo (s)')
ylabel('Amplitud')
grid on

% Marcar el punto máximo
[max_step, idx_step] = max(y_step);
hold on
plot(t_step(idx_step), max_step, 'ro', 'MarkerSize', 8, 'LineWidth', 1.5)
text(t_step(idx_step), max_step, sprintf('Máx = %.2f', max_step), ...
    'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right')
hold off


%% ============================================================
% 3) RESPUESTA CON RETARDO Y SEÑAL DEFINIDA POR TRAMOS
% =============================================================
t = 0.1:0.1:30;
N = length(t);

% Crear señal de entrada: 0 -> 1 -> 0 -> 1 por tramos
a1 = ones(1, N/3)*1;
a2 = zeros(1, N/3)*1;
a3 = ones(1, N/3)*1;
u = [a2 a1 a3]';

[y1, tt1] = lsim(Gz, u, t);

figure;
plot(tt1, y1, 'LineWidth', 1.2)
title('Respuesta con retardo')
xlabel('Tiempo (s)')
ylabel('Amplitud')
grid on

% Marcar el punto máximo
[max_ret, idx_ret] = max(y1);
hold on
plot(tt1(idx_ret), max_ret, 'ro', 'MarkerSize', 8, 'LineWidth', 1.5)
text(tt1(idx_ret), max_ret, sprintf('Máx = %.2f', max_ret), ...
    'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right')
hold off
