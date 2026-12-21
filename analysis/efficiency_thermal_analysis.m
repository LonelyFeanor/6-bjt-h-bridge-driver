%% H-Köprüsü Güç Kaybı ve Verimlilik Analizi
clear; clc; close all;

Vcc = 12;                     % Besleme gerilimi (V)
I = linspace(0.2, 4.0, 200);  % Motor yük akımı (0.2 A - 4.0 A)

% 1) TIP122 + TIP127 (Darlington BJT) Modeli
Vce_sat_toplam = 1.4 + 0.35 * I;
P_loss_BJT = Vce_sat_toplam .* I;
P_in = Vcc .* I;
P_motor_BJT = P_in - P_loss_BJT;
Eff_BJT = (P_motor_BJT ./ P_in) * 100;

% 2) Referans MOSFET H-Köprüsü Modeli (2x MOSFET seri, Rds(on) = 25 mOhm)
Rds_on_toplam = 2 * 0.025;
P_loss_MOS = (I.^2) * Rds_on_toplam;
P_motor_MOS = P_in - P_loss_MOS;
Eff_MOS = (P_motor_MOS ./ P_in) * 100;

%% Cyberpunk Renk Paleti (RGB 0-1)
bg_black    = [0.05 0.06 0.07];  % Mat siyah dış zemin
ax_darkgrn  = [0.07 0.11 0.09];  % Sönük koyu yeşil eksen içi
grid_green  = [0.18 0.38 0.27];  % Sönük yeşil ızgara & çerçeve
txt_white   = [0.95 0.96 0.95];  % Net beyaz yazılar
neon_purple = [0.78 0.28 1.00];  % Mor (TIP122/127 BJT)
cyber_yel   = [1.00 0.85 0.10];  % Sarı (Referans MOSFET)

%% Grafikleri Çizdir
fig = figure('Color', bg_black, 'Position', [100, 100, 880, 620]);

% Üst Grafik: Isı Kaybı (W)
ax1 = subplot(2,1,1);
plot(I, P_loss_BJT, '-',  'Color', neon_purple, 'LineWidth', 2.4); hold on;
plot(I, P_loss_MOS, '--', 'Color', cyber_yel,   'LineWidth', 2.4);
grid on;
set(ax1, 'Color', ax_darkgrn, 'XColor', txt_white, 'YColor', txt_white, ...
    'GridColor', grid_green, 'GridAlpha', 0.65, 'LineWidth', 1.1);
ylabel('Güç Kaybı / Isı (W)', 'FontWeight', 'bold', 'Color', txt_white);
title('12V H-Köprüsü Yük Altında Isınma ve Verimlilik Analizi', ...
    'FontSize', 12, 'FontWeight', 'bold', 'Color', txt_white);
lgd1 = legend('TIP122/127 (Darlington BJT)', 'Referans MOSFET (R_{DS(on)} = 25 m\Omega)', ...
    'Location', 'northwest');
set(lgd1, 'Color', bg_black, 'TextColor', txt_white, 'EdgeColor', grid_green, 'LineWidth', 1);

% Alt Grafik: Verimlilik (%)
ax2 = subplot(2,1,2);
plot(I, Eff_BJT, '-',  'Color', neon_purple, 'LineWidth', 2.4); hold on;
plot(I, Eff_MOS, '--', 'Color', cyber_yel,   'LineWidth', 2.4);
grid on;
set(ax2, 'Color', ax_darkgrn, 'XColor', txt_white, 'YColor', txt_white, ...
    'GridColor', grid_green, 'GridAlpha', 0.65, 'LineWidth', 1.1);
xlabel('Motor Akımı (A)', 'FontWeight', 'bold', 'Color', txt_white);
ylabel('Verimlilik (%)', 'FontWeight', 'bold', 'Color', txt_white);
ylim([65 102]);
lgd2 = legend('TIP122/127 (Darlington BJT)', 'Referans MOSFET', 'Location', 'southwest');
set(lgd2, 'Color', bg_black, 'TextColor', txt_white, 'EdgeColor', grid_green, 'LineWidth', 1);

exportgraphics(fig, 'matlab_efficiency_loss.png', 'Resolution', 300, 'BackgroundColor', bg_black);