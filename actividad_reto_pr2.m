
num = [3];
den = [1 2 3];
ts = 0.1;
Gs=tf(num, den);
Gz=tf(num, den, ts);


% --- Definir vector de tiempo total ---
t = 0.1:0.1:40;     % paso de 0.01 s → 4001 muestras aprox.
N = length(t);
Nseg = N/4;        % cada tramo dura 10 segundos

% --- Tramo 1: Rampa de 0 a 10 (0–10 s) ---
t1 = linspace(0, 10, Nseg);
y1 = t1;  % rampa lineal de 0 a 10

% --- Tramo 2: Escalón hasta 15 (10–20 s) ---
y2 = ones(1, Nseg) * 15;

% --- Tramo 3: Seno de 5 Hz (20–30 s) ---
t3 = linspace(0, 10, Nseg);
y3 = 15+15 * sin(2*pi*0.1*t3);  % amplitud 15

% --- Tramo 4: Rampa descendente desde donde quedó (último valor de y3) hasta 10 (30–40 s) ---
t4 = linspace(0, 10, Nseg);
y4 = linspace(y3(end), 10, Nseg);

% --- Unir todos los tramos ---
u = [y1 y2 y3 y4];
t_total = linspace(0, 40, length(u));

% --- Graficar ---

[y2, tt2] = lsim(Gs, u, t_total);
figure;
plot(tt2, y2, '-', 'LineWidth', 1.5); hold on;
plot(t_total, u, '--', 'LineWidth', 1.5);
hold off;
xlabel('Tiempo (s)');
ylabel('Amplitud');
legend('Respuesta al sistema','Señal arbitraria');
title('Entrada y salida');
grid on;