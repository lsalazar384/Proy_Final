clc;
clear all;
close all;

BMS_data=readtable('p4_aceleracion.csv');

%% Espectros de la señal

t =table2array(BMS_data(:,1));
Acel_Veh =table2array(BMS_data(:,2));

subplot(4,1,1);
plot(t,Acel_Veh, 'b');
xlabel('tiempo (t)'); ylabel('aceleración (g)');
legend('Aceleracion original del vehiculo')

Acel_Veh_f = abs(fft(Acel_Veh));
subplot(4,1,2);
plot(Acel_Veh_f, 'r');
xlabel('frecuencia (Hz)'); ylabel('aceleración (g)');
legend('Espectro en frecuencia de la aceleracion del vehiculo')

%% Filtro de la señal pasa bajas

Acel_Veh_lp = lowpass(Acel_Veh,0.85,2);
subplot(4,1,3);
plot(t, Acel_Veh_lp, 'k');
xlabel('tiempo (t)'); ylabel('aceleración (g)');
legend('Senal de aceleracion del vehiculo filtrada')

Acel_Veh_f_lp = abs(fft(Acel_Veh_lp));
subplot(4,1,4);
plot(Acel_Veh_f_lp, 'g');
xlabel('frecuencia (Hz)'); ylabel('aceleración (g)');
legend('Espectro en frecuencia de la aceleración del vehiculo filtrada')



