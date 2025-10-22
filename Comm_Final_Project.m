clc;
%##Simulation and Analysis of Small-Scale and Large-Scale Fading in Wireless Communication Systems##

%Step 1: Simulating Large-Scale Fading  

% Parameters
fc = 2.4e9; % Carrier frequency in Hz
c = 3e8;    % Speed of light in m/s
d0 = 100;   % Reference distance in meters
Pt_dBm = 200; % Transmit power in dBm
distances = 1:1:1000; % Distance range in meters
n = 2.7;     % Path loss exponent (typical for urban environments)
sigma_dB = 4; % Standard deviation of shadowing in dB

%Free Space Path Loss at reference distance
lambda = c / fc; 
PL_d0 = 10 * log10((4 * pi * d0 / lambda)^2); % Path loss at reference distance in dB and wavelength lambda

%Path Loss Model
PL_d = PL_d0 + 10 * n * log10(distances / d0); 

%Log-Normal Shadowing
shadowing = sigma_dB * randn(size(distances)); % Gaussian noise with std deviation sigma_dB
PL_total = PL_d + shadowing; 

%Received Signal Strength (RSS)
RSS_dBm = Pt_dBm - PL_total;

%Plottings

%1) Path Loss vs Distance Visualization
figure;
plot(distances, PL_total, 'b', 'LineWidth', 1.5); hold on;% Including shadowing
plot(distances, PL_d, 'r-', 'LineWidth', 1.5); 
grid on;
xlabel('Distance (m)');
ylabel('Path Loss (dB)');
title('Path Loss vs Distance');
legend('With Shadowing','Without Shadowing');

%2) Visualization with Linear Distance (No Log Scale)
figure;
plot(distances, RSS_dBm, 'b', 'LineWidth', 1.5); hold on;
plot(distances, Pt_dBm - PL_d, 'r-', 'LineWidth', 1.5); 
grid on;
xlabel('Distance (m)');
ylabel('Received Signal Strength (dBm)');
title('Large-Scale Fading: RSS over Linear Distance');
legend('With Shadowing', 'Without Shadowing');

%3) Visualization with Logarithmic Distance
figure;
semilogx(distances, RSS_dBm, 'b', 'LineWidth', 1.5); hold on;
semilogx(distances, Pt_dBm - PL_d, 'r-', 'LineWidth', 1.5); 
grid on;
xlabel('Log(Distance) (m)');
ylabel('Received Signal Strength (dBm)');
title('Large-Scale Fading: RSS over Logarithmic Distance');
legend('With Shadowing', 'Without Shadowing');



%Step 2: Simulating Small-Scale Fading 
%Step 3: Combined Simulation 


% Parameters
N = length(distances); 

% Generate Rayleigh Fading
h = rayleigh_fading(N);
r = abs(h); % Rayleigh fading envelope (magnitude)
rayleigh_fading_dB = 20 * log10(r);
%Combine Large-Scale and Small-Scale Fading
RSS_dBm_combined_1 = RSS_dBm + rayleigh_fading_dB;


% Generate Rayleigh Fading with k=5 
h_rician = rician_fading(N,5);           
r_rician = abs(h_rician);        
rician_fading_dB = 20 * log10(r_rician);
%Combine Large-Scale and Small-Scale Fading
RSS_dBm_combined_2 = RSS_dBm + rician_fading_dB;



%plottings

%1) Visualization of Combined Fading using rayleigh
figure;
plot(distances, RSS_dBm_combined_1, 'g', 'LineWidth', 1.5); hold on;
plot(distances, RSS_dBm, 'b--', 'LineWidth', 1.5); % Large-scale fading with shadowing
plot(distances, Pt_dBm - PL_d, 'r-', 'LineWidth', 1.5); % Large-scale fading without shadowing
grid on;
xlabel('Distance (m)');
ylabel('Received Signal Strength (dBm)');
title('Combined Large-Scale and Small-Scale Fading(rayleigh)');
legend('Combined Fading','Large-Scale Fading (With Shadowing)', 'Large-Scale Fading (Without Shadowing)');

% logscale
figure;
semilogx(distances, RSS_dBm_combined_1, 'g', 'LineWidth', 1.5); hold on;
semilogx(distances, RSS_dBm, 'b--', 'LineWidth', 1.5); % Large-scale fading with shadowing
semilogx(distances, Pt_dBm - PL_d, 'r-', 'LineWidth', 1.5); % Large-scale fading without shadowing
grid on;
xlabel('Distance (m)');
ylabel('Received Signal Strength (dBm)');
title('Combined Large-Scale and Small-Scale Fading(rayleigh)');
legend('Combined Fading','Large-Scale Fading (With Shadowing)', 'Large-Scale Fading (Without Shadowing)');

%2) Visualization of Combined Fading using racian k = 5
figure;
plot(distances, RSS_dBm_combined_2, 'g', 'LineWidth', 1.5); hold on;
plot(distances, RSS_dBm, 'b--', 'LineWidth', 1.5); % Large-scale fading with shadowing
plot(distances, Pt_dBm - PL_d, 'r-', 'LineWidth', 1.5); % Large-scale fading without shadowing
grid on;
xlabel('Distance (m)');
ylabel('Received Signal Strength (dBm)');
title('Combined Large-Scale and Small-Scale Fading(racian k=5)');
legend('Combined Fading','Large-Scale Fading (With Shadowing)', 'Large-Scale Fading (Without Shadowing)');

% logscale
figure;
semilogx(distances, RSS_dBm_combined_2, 'g', 'LineWidth', 1.5); hold on;
semilogx(distances, RSS_dBm, 'b--', 'LineWidth', 1.5); % Large-scale fading with shadowing
semilogx(distances, Pt_dBm - PL_d, 'r-', 'LineWidth', 1.5); % Large-scale fading without shadowing
grid on;
xlabel('Distance (m)');
ylabel('Received Signal Strength (dBm)');
title('Combined Large-Scale and Small-Scale Fading(racian k=5)');
legend('Combined Fading','Large-Scale Fading (With Shadowing)', 'Large-Scale Fading (Without Shadowing)');

%%
%Step 2: Simulating Small-Scale Fading
% This part is for simulating the pdf distribution for small scale fadings

% Parameters
N = 10000; % Number of samples

% the Rayleigh fading envelop (implementing from scratch)
h = rayleigh_fading(N);
r = abs(h); 

% Visualize the Rayleigh distribution
figure;
histogram(r, 50, 'Normalization', 'pdf'); % Empirical PDF
hold on;

% the Rayleigh fading envelop (using theoretical equation)
sigma = 1 / sqrt(2); % Standard deviation for normalization
r_envelop = linspace(0, max(r), 1000); % Range of values
pdf = (r_envelop / sigma^2) .* exp(-r_envelop.^2 / (2 * sigma^2)); 

plot(r_envelop, pdf, 'r', 'LineWidth', 2);
legend('Simulated', 'Theoretical');
title('Rayleigh Fading Distribution');
xlabel('Amplitude');
ylabel('Probability Density Function (PDF)');

%% Rician Fading Simulation and Comparison with Rayleigh Fading
% Parameters
N = 10000;                        % Number of samples
K_values = [0, 1, 2, 3, 4];       % Rician K-factor values
sigma_rayleigh = 1 / sqrt(2);     % Rayleigh standard deviation for unit power
r_envelop = linspace(0, 5, 1000); % Range for plotting the PDF

% Compute the Rayleigh PDF 
pdf_rayleigh = (r_envelop / sigma_rayleigh^2) .* exp(-r_envelop.^2 / (2 * sigma_rayleigh^2));


figure;
% Loop through each K-factor value and plot in a subplot
for idx = 1:length(K_values)
    K = K_values(idx);                        % Rician K-factor
    
    h_rician = rician_fading(N, K); 
    r_rician = abs(h_rician);       
    
    subplot(2, 3, idx); 
    hold on;
    
    % Plot the empirical histogram (normalized to PDF)
    histogram(r_rician, 50, 'Normalization', 'pdf', 'DisplayName', ['K = ' num2str(K)], 'FaceAlpha', 0.4);
    
    % Rician PDF (using theoretical equation)
    s = sqrt(K / (K + 1));                    % LOS component amplitude
    sigma_rician = sqrt(1 / (2 * (K + 1)));   % Multipath component standard deviation
    pdf_rician = (r_envelop / sigma_rician^2) .* exp(-(r_envelop.^2 + s^2) / (2 * sigma_rician^2)) ...
        .* besseli(0, r_envelop * s / sigma_rician^2);
    
    %plottings
    plot(r_envelop, pdf_rician, 'LineWidth', 2, 'DisplayName', ['Theoretical K = ' num2str(K)]);
    plot(r_envelop, pdf_rayleigh, 'k--', 'LineWidth', 2, 'DisplayName', 'Rayleigh (K = 0)');
    title(['Rician Fading (K = ' num2str(K) ')']);
    xlabel('Amplitude');
    ylabel('Probability Density Function (PDF)');
    legend;
    grid on;
end

% Adjust layout for the figure
sgtitle('Rician Fading for Different K-Factor Values and Comparison with Rayleigh');


%%
%Step 2: Simulating Small-Scale Fading
%Simulate a multipath environment and its effect on the transmitted signal. 

% Parameters
fs = 1000;                  % Sampling frequency (Hz)
t = 0:1/fs:1-1/fs;          % Time vector (1 second duration)
fc = 5;                     % Signal frequency (Hz)
doppler = 30;               % Doppler frequency (Hz)

% Original sine wave signal
tx_signal = sin(2*pi*fc*t); 

% Rayleigh fading channel
rayleigh_channel = comm.RayleighChannel( ...
    'SampleRate', fs, ...
    'MaximumDopplerShift', doppler, ...
    'PathDelays', [0 1e-5 3e-5], ...
    'AveragePathGains', [0 -3 -6]); % Multipath parameters


rx_signal_rayleigh = rayleigh_channel(tx_signal.');

% Rician fading channel
rician_channel = comm.RicianChannel( ...
    'SampleRate', fs, ...
    'KFactor', 10, ... 
    'MaximumDopplerShift', doppler, ...
    'PathDelays', [0 1e-5 3e-5], ...
    'AveragePathGains', [0 -3 -6]); % Multipath parameters

rx_signal_rician = rician_channel(tx_signal.');

% Extract magnitudes
rx_magnitude_rayleigh = abs(rx_signal_rayleigh);
rx_magnitude_rician = abs(rx_signal_rician);

% Plottings 
figure;

%transmitted signal
subplot(3, 1, 1);
plot(t, tx_signal);
title('Original Transmitted Signal (Sine Wave)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

%received signal magnitude (Rayleigh)
subplot(3, 1, 2);
plot(t, rx_magnitude_rayleigh);
title('Received Signal Magnitude After Rayleigh Fading');
xlabel('Time (s)');
ylabel('Magnitude');
grid on;

%received signal magnitude (Rician)
subplot(3, 1, 3);
plot(t, rx_magnitude_rician);
title('Received Signal Magnitude After Rician Fading');
xlabel('Time (s)');
ylabel('Magnitude');
grid on;



%%
%Evaluate the effect of fading on bit error rate (BER) for different modulation schemes (e.g., BPSK, QPSK). 
% Parameters
n = 10^6;                            % Number of symbols
SNR_dB = 0:1:10;                     % SNR range in dB
bits_bpsk = randi([0, 1], 1, n);     % Random bits for BPSK
bits_qpsk = randi([0, 1], 1, n);     % Random bits for QPSK (pairs of bits)

% Modulate using built-in functions
bpsk_symbols = pskmod(bits_bpsk, 2);  % BPSK modulation (2 symbols)
qpsk_symbols = pskmod(bits_qpsk, 4);  % QPSK modulation (4 symbols)

% Define Rician K-factors
k_factors = [0, 1, 5, 10];        

% BER Storage for both BPSK and QPSK
BER_rician_bpsk = zeros(length(k_factors), length(SNR_dB));
BER_rayleigh_bpsk = zeros(1, length(SNR_dB));
BER_rician_qpsk = zeros(length(k_factors), length(SNR_dB));
BER_rayleigh_qpsk = zeros(1, length(SNR_dB));


% Loop through SNR values
for i = 1:length(SNR_dB)
    snr_lin = 10^(SNR_dB(i) / 10);
    noise_std = sqrt(1 / (2 * snr_lin));
    noise = noise_std * (randn(1, n) + 1j * randn(1, n)); % AWGN noise (complex noise)

    % Rayleigh Fading Channel
    h_rayleigh = rayleigh_fading(n);

    % For BPSK in Rayleigh Channel
    rayleigh_bpsk_received = h_rayleigh .* bpsk_symbols + noise; 
    rayleigh_bpsk_equalized = rayleigh_bpsk_received ./ h_rayleigh; % Equalize the signal
    rayleigh_bpsk_detected = pskdemod(rayleigh_bpsk_equalized, 2);  % Demodulate BPSK
    BER_rayleigh_bpsk(i) = sum(xor(rayleigh_bpsk_detected, bits_bpsk)) / n;

    % For QPSK in Rayleigh Channel
    rayleigh_qpsk_received = h_rayleigh .* qpsk_symbols + noise;  % Rayleigh fading for QPSK
    rayleigh_qpsk_equalized = rayleigh_qpsk_received ./ h_rayleigh; % Equalize the signal
    rayleigh_qpsk_detected = pskdemod(rayleigh_qpsk_equalized, 4);  % Demodulate QPSK
    
    BER_rayleigh_qpsk(i) = sum(xor(rayleigh_qpsk_detected, bits_qpsk)) / n; 

    % Rician Fading Channel
    for k_idx = 1:length(k_factors)
        k = k_factors(k_idx);
        h_racian= rician_fading(n,k);
        RFC = abs(h_racian);

        % BPSK in Rician Channel
        rician_bpsk_received = bpsk_symbols .* RFC + noise;
        rician_bpsk_equalized = rician_bpsk_received ./ RFC;
        rician_bpsk_detected = pskdemod(rician_bpsk_equalized, 2);
        BER_rician_bpsk(k_idx, i) = sum(xor(rician_bpsk_detected, bits_bpsk)) / n;

        % QPSK in Rician Channel
        rician_qpsk_received = qpsk_symbols .* RFC + noise;
        rician_qpsk_equalized = rician_qpsk_received ./ RFC;
        rician_qpsk_detected = pskdemod(rician_qpsk_equalized, 4);   
        
        BER_rician_qpsk(k_idx, i) = sum(xor(rician_qpsk_detected, bits_qpsk)) / n ; % Compare reshaped bits
    end
end

%plottings
%1)BPSK BER
figure;
semilogy(SNR_dB, BER_rayleigh_bpsk, '-r', 'LineWidth', 1.5);
hold on;
for k_idx = 1:length(k_factors)
    semilogy(SNR_dB, BER_rician_bpsk(k_idx, :), '--g', 'LineWidth', 1.5);
end
grid on;
axis([0 10 1e-5 1]);
xlabel('SNR (dB)');
ylabel('BER');
title('BER for BPSK in Rayleigh and Rician Channels');
legend(['BPSK Rayleigh', arrayfun(@(k) sprintf('BPSK K=%d', k), k_factors, 'UniformOutput', false)]);

%2) QPSK BER
figure;
semilogy(SNR_dB, BER_rayleigh_qpsk, '-b', 'LineWidth', 1.5);
hold on;
for k_idx = 1:length(k_factors)
    semilogy(SNR_dB, BER_rician_qpsk(k_idx, :), '--y', 'LineWidth', 1.5);
end
grid on;
axis([0 10 1e-5 1]);
xlabel('SNR (dB)');
ylabel('BER');
title('BER for QPSK in Rayleigh and Rician Channels');
legend(['QPSK Rayleigh', arrayfun(@(k) sprintf('QPSK K=%d', k), k_factors, 'UniformOutput', false)]);


%% BER Performance Analysis for BPSK and PQSK for AWGN
EbNo_dBh = 0:1:10; % Eb/No in dB
EbNo_m = 10.^(EbNo_dBh/10); % Linear scale

% BER for BPSK
BER_BPSKm = 0.5 * erfc(sqrt(EbNo_m));

% BER for PQSK
BER_PQSKh = erfc(sqrt(EbNo_m/2)) - 0.25 * erfc(sqrt(EbNo_m)).^2;

% Plot BER
figure;
semilogy(EbNo_dBh, BER_BPSKm, '-o');
hold on;
semilogy(EbNo_dBh, BER_PQSKh, '-x');
grid on;
legend('BPSK', 'PQSK');
title('BER Performance under Fading');
xlabel('E_b/N_0 (dB)');
ylabel('Bit Error Rate (BER)');

%%
% Function for Rayleigh fading
function h_rayleigh = rayleigh_fading(num_samples)
    h_rayleigh = (randn(1, num_samples) + 1j * randn(1, num_samples)) / sqrt(2);
end

% Function for Rician fading
function h_rician = rician_fading(num_samples, K_factor)
    h_los = sqrt(K_factor / (K_factor + 1)); % LOS component
    h_nlos = sqrt(1 / (2 * (K_factor + 1))) * (randn(1, num_samples) + 1j * randn(1, num_samples)); % NLOS component
    h_rician = h_los + h_nlos;
end
