%% Proteus R-L Yük & Flyback Diyot Analizi (Cyberpunk Dark Tema)
clear; clc; close all;

% Veriyi oku (Sütun sırası farklı çıkarsa txt başlığına göre 2-3-4'ü değiştir)
data = readmatrix('rl_flyback_data.txt');
t_ms  = data(:, 1) * 1000;  % Zamanı milisaniyeye (ms) çevir
V_out2 = data(:, 2);        % M_OUT2(2)
I_m    = data(:, 3);        % IM(2) - Motor Akımı
V_out1 = data(:, 4);        % M_OUT1(1)

%% Cyberpunk Renk Paleti
bg_black    = [0.05 0.06 0.07];
ax_darkgrn  = [0.07 0.11 0.09];
grid_green  = [0.18 0.38 0.27];
txt_white   = [0.95 0.96 0.95];
neon_purple = [0.78 0.28 1.00];  % Mor (M_OUT1)
neon_mint   = [0.15 0.95 0.65];  % Neon Yeşil/Turkuaz (M_OUT2)
cyber_yel   = [1.00 0.85 0.10];  % Sarı (Motor Akımı)

%% Grafiği Çizdir
fig = figure('Color', bg_black, 'Position', [100, 100, 920, 480]);
ax = axes('Parent', fig);

% Sol Eksen: Motor Uç Gerilimleri (V)
yyaxis left
plot(t_ms, V_out1, '-',  'Color', neon_purple, 'LineWidth', 1.6); hold on;
plot(t_ms, V_out2, '-',  'Color', neon_mint,   'LineWidth', 1.6);
ylabel('Motor Uç Gerilimleri (V)', 'FontWeight', 'bold', 'Color', txt_white);
ylim([-2 14.5]);
ax.YColor = txt_white;

% Sağ Eksen: R-L Bobin Akımı (A)
yyaxis right
plot(t_ms, I_m, '-', 'Color', cyber_yel, 'LineWidth', 2.2);
ylabel('Bobin Akımı I_M (A)', 'FontWeight', 'bold', 'Color', cyber_yel);
ylim([-0.2 1.8]);
ax.YColor = cyber_yel;

% Ortak Ayarlar
grid on;
set(ax, 'Color', ax_darkgrn, 'XColor', txt_white, ...
    'GridColor', grid_green, 'GridAlpha', 0.65, 'LineWidth', 1.1);
xlabel('Zaman (ms)', 'FontWeight', 'bold', 'Color', txt_white);
xlim([0 5]);
title('R-L Yük (6 \Omega, 2 mH) PWM Anahtarlama ve Flyback Koruması', ...
    'FontSize', 12, 'FontWeight', 'bold', 'Color', txt_white);

lgd = legend('M\_OUT1 (V)', 'M\_OUT2 (V)', 'Bobin Akımı I_M (A)', ...
    'Location', 'northeast');
set(lgd, 'Color', bg_black, 'TextColor', txt_white, 'EdgeColor', grid_green, 'LineWidth', 1);

exportgraphics(fig, 'matlab_rl_flyback.png', 'Resolution', 300, 'BackgroundColor', bg_black);