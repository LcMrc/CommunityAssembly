%==========================================================================
% Simulation of microbial community assembly
% Created by Loïc Marrec
%==========================================================================

clear; close all; clc;

%% Parameters

% Dispersal rates
c_values = logspace(-4, 4, 25);    
alpha = 1;                                          % Dispersal ratio (Dispersal A / Dispersal B)
cA_values = 2 * alpha * c_values / (alpha + 1);     % Species A
cB_values = 2 * c_values / (alpha + 1);             % Species B

% Division rates
rA = 1;     % Species A
rB = 1;     % Species B

% Initial abundances
N0A = 0;    % Species A
N0B = 0;    % Species B

% Carrying capacity
K = 1e5;

% Number of replicates
Nrep = 1e3;

% Preallocate result matrices
NAlist = NaN(length(c_values), Nrep);  % Mean relative abundance
BC = NaN(length(c_values), 1);         % Bimodality coefficient
xAmean = NaN(length(c_values), 1);     % Mean relative abundance
Pcooc = NaN(length(c_values), 1);      % Probability of co-occurrence

%% Main Simulation Loop

for i = 1 : length(c_values)

    [NAlist(i, :), ~] = simulateAssembly(Nrep, rA, rB, cA_values(i), cB_values(i), N0A, N0B, K);
    
    % Calculate metrics
    xAmean(i) = mean(NAlist(i, :)) / K;
    BC(i) = computeBimodalityCoefficient(NAlist(i, :) ./ K);
    [~, ~, Pcooc(i)] = computeProbabilities(NAlist(i, :), K);
    
    % Progress display
    fprintf('Simulation in progress -> c: %d/%d\n', i, length(c_values));
    
end

%% Plot 1: Abundance fluctuation distribution - Low-dispersal regime

figure;
histogram(NAlist(12, :) / K * 100);
set(gca, 'FontName', 'Arial', 'FontSize', 14);
xlabel('Relative abundance of A, N_A/K \times 100');
ylabel('Number of communities');
xlim([0 100]);
title('AFD - Low-dispersal regime');

%% Plot 2: Abundance fluctuation distribution - Intermediate-dispersal regime

figure;
histogram(NAlist(13, :) / K * 100);
set(gca, 'FontName', 'Arial', 'FontSize', 14);
xlabel('Relative abundance of A, N_A/K \times 100');
ylabel('Number of communities');
xlim([0 100]);
title('AFD - Intermediate-dispersal regime');

%% Plot 3: Abundance fluctuation distribution - High-dispersal regime

figure;
histogram(NAlist(14, :) / K * 100);
set(gca, 'FontName', 'Arial', 'FontSize', 14);
xlabel('Relative abundance of A, N_A/K \times 100');
ylabel('Number of communities');
xlim([0 100]);
title('AFD - High-dispersal regime');

%% Plot 4: BC vs Dispersal Rate 

figure;
hold on;
plot(c_values, BC, 'o', 'Color', 'k', 'MarkerFaceColor', 'k');
plot([min(c_values) max(c_values)], [1/3 1/3], '--', 'LineWidth', 1.5, 'Color', 'k');
plot([min(c_values) max(c_values)], [5/9 5/9], '--', 'LineWidth', 1.5, 'Color', 'k');
plot([min(c_values) max(c_values)], [1 1], '--', 'LineWidth', 1.5, 'Color', 'k');
hold off;
set(gca, 'XScale', 'log', 'FontName', 'Arial', 'FontSize', 14);
xlabel('Dispersal rate, c');
ylabel('Bimodality coefficient, BC');
xlim([min(c_values) max(c_values)]);
ylim([0 1]);
title('Bimodality coefficient vs Dispersal rate');

%% Plot 4: BC vs Dispersal Rate 

figure;
hold on;
plot(c_values, Pcooc, 'o', 'Color', 'k', 'MarkerFaceColor', 'k');
plot([min(c_values) max(c_values)], [1/2 1/2], '--', 'LineWidth', 1.5, 'Color', 'k');
hold off;
set(gca, 'XScale', 'log', 'FontName', 'Arial', 'FontSize', 14);
xlabel('Dispersal rate, c');
ylabel('Probability of co-occurrence, P_{cooc}');
xlim([min(c_values) max(c_values)]);
ylim([0 1]);
title('Probability of co-occurrence vs Dispersal rate');