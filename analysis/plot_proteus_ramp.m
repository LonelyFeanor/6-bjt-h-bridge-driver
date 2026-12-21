%% Proteus PWM Rampa Simülasyon Verisi (Uniform Resampling)
clear; clc; close all;

% 1) Veriyi oku ve tekrar eden zaman noktalarını temizle
data = readmatrix('proteus_ramp_data.txt');
[t_raw, idx] = unique(data(:, 1));
V_motor_raw  = data(idx, 2) - data(idx, 3);  % V_A - V_B
I_m_raw      = data(idx, 4);                 % Motor akımı I(+)

% 2) Eşit aralıklı (10 kHz) zaman eksenine aktar (Gerçek zaman ortalaması için)
t_uni = linspace(t_raw(1), t_raw(end), 50000)';
V_uni = interp1(t_raw, V_motor_raw, t_uni, 'linear');
I_uni = interp1(t_raw, I_m_raw,     t_uni, 'linear');

% 3) 50 ms pencere (500 örnek) ile PWM dalgalanmasını süz
V_smooth = movmean(V_uni, 500);
I_smooth = movmean(I_uni, 500);

%% Cyberpunk Renk Paleti
bg_black    = [0.05 0.06 0.07];
ax_darkgrn  = [0.07 0.11 0.09];
grid_green  = [0.18 0.38 0.27];
txt_white   = [0.95 0.96 0.95];
neon_purple = [0.78 0.28 1.00];
cyber_yel   = [1.00 0.85 0.10];

%% Grafiği Çizdir
fig = figure('Color', bg_black, 'Position', [100, 100, 920, 480]);
ax = axes('Parent', fig);

yyaxis left
plot(t_uni, V_smooth, '-', 'Color', neon_purple, 'LineWidth', 2.4);
ylabel('Ortalama Motor Gerilimi (V)', 'FontWeight', 'bold', 'Color', neon_purple);
ylim([-13 13]);
ax.YColor = neon_purple;

yyaxis right
plot(t_uni, I_smooth, '--', 'Color', cyber_yel, 'LineWidth', 2.4);
ylabel('Ortalama Motor Akımı (A)', 'FontWeight', 'bold', 'Color', cyber_yel);
ylim([-1.2 1.2]);
ax.YColor = cyber_yel;

grid on;
set(ax, 'Color', ax_darkgrn, 'XColor', txt_white, ...
    'GridColor', grid_green, 'GridAlpha', 0.65, 'LineWidth', 1.1);
xlabel('Zaman (s)', 'FontWeight', 'bold', 'Color', txt_white);
title('6-BJT H-Köprüsü Çift Yönlü PWM Rampa Testi (Proteus \rightarrow MATLAB)', ...
    'FontSize', 12, 'FontWeight', 'bold', 'Color', txt_white);

lgd = legend('Ortalama Motor Gerilimi (V_A - V_B)', 'Ortalama Motor Akımı (I_M)', ...
    'Location', 'northeast');
set(lgd, 'Color', bg_black, 'TextColor', txt_white, 'EdgeColor', grid_green, 'LineWidth', 1);

exportgraphics(fig, 'matlab_pwm_ramp.png', 'Resolution', 300, 'BackgroundColor', bg_black);