% THIS IS MY MAIN SCRIPT NOW

clc; clear; close all;

% =========================================================================
% Define antenna plot sets
% =========================================================================

plot_idx = 0; 

% Plot Modes:
%   - "overlay"  --> all curves go on one plot 
%   - "separate" --> separate figure for each plot 
plot_mode = "separate"; 

% -----------------------------------------
% Vivaldi LWA
% -----------------------------------------
plot_idx = plot_idx + 1;
plot_sets(plot_idx).name = "Vivaldi LWA";
plot_sets(plot_idx).input.angle_units = "degrees";
plot_sets(plot_idx).input.field_type  = "total";
plot_sets(plot_idx).input.quantity    = "field";
plot_sets(plot_idx).input.data_format = "magnitude";
plot_sets(plot_idx).input.scale       = "dB";

plot_sets(plot_idx).input.paths.Etotal = "Data/Vivaldi LWA/Etotal.csv";

% -----------------------------------------
% Comb-line LWA
% -----------------------------------------
plot_idx = plot_idx + 1;
plot_sets(plot_idx).name = "Data/Comb-Line LWA";
plot_sets(plot_idx).input.angle_units = "degrees";
plot_sets(plot_idx).input.field_type  = "total";
plot_sets(plot_idx).input.quantity    = "field";
plot_sets(plot_idx).input.data_format = "magnitude";
plot_sets(plot_idx).input.scale       = "dB";

plot_sets(plot_idx).input.paths.Etotal = "Data/Comb-line LWA/Dtotal.csv";
plot_sets(plot_idx).input.paths.Ex     = "Data/Comb-line LWA/Ex.csv";
plot_sets(plot_idx).input.paths.Ey     = "Data/Comb-line LWA/Ey.csv";
plot_sets(plot_idx).input.paths.Ez     = "Data/Comb-line LWA/Ez.csv";
plot_sets(plot_idx).input.paths.Etheta = "Data/Comb-line LWA/Etheta.csv";
plot_sets(plot_idx).input.paths.Ephi   = "Data/Comb-line LWA/Ephi.csv";

% -----------------------------------------
% ITO Reflectarray
% -----------------------------------------
plot_idx = plot_idx + 1;
plot_sets(plot_idx).name = "Data/ITO Reflectarray";
plot_sets(plot_idx).input.angle_units = "degrees";
plot_sets(plot_idx).input.field_type  = "spherical";
plot_sets(plot_idx).input.quantity    = "field";
plot_sets(plot_idx).input.data_format = "magnitude";
plot_sets(plot_idx).input.scale       = "dB";

plot_sets(plot_idx).input.paths.Etotal = "Data/ITO Reflectarray/Etotal.csv";
plot_sets(plot_idx).input.paths.Ephi   = "Data/ITO Reflectarray/Ephi.csv";
plot_sets(plot_idx).input.paths.Etheta = "Data/ITO Reflectarray/Etheta.csv";
plot_sets(plot_idx).input.paths.Ex     = "Data/ITO Reflectarray/Ex.csv";
plot_sets(plot_idx).input.paths.Ey     = "Data/ITO Reflectarray/Ey.csv";
plot_sets(plot_idx).input.paths.Ez     = "Data/ITO Reflectarray/Ez.csv";

% -----------------------------------------
% Conical Horn
% -----------------------------------------
plot_idx = plot_idx + 1;
plot_sets(plot_idx).name = "Conical Horn";
plot_sets(plot_idx).input.angle_units = "degrees";
plot_sets(plot_idx).input.field_type  = "cartesian";
plot_sets(plot_idx).input.quantity    = "field";
plot_sets(plot_idx).input.data_format = "magnitude";
plot_sets(plot_idx).input.scale       = "dB";

plot_sets(plot_idx).input.paths.Etotal = "Data/Conical Horn/Etotal.csv";
plot_sets(plot_idx).input.paths.Ephi   = "Data/Conical Horn/Ephi.csv";
plot_sets(plot_idx).input.paths.Etheta = "Data/Conical Horn/Etheta.csv";
plot_sets(plot_idx).input.paths.Ex     = "Data/Conical Horn/Ex.csv";
plot_sets(plot_idx).input.paths.Ey     = "Data/Conical Horn/Ey.csv";
plot_sets(plot_idx).input.paths.Ez     = "Data/Conical Horn/Ez.csv";


% =========================================================================
% Loop over antennas
% =========================================================================
for i = 1:length(plot_sets)

    fprintf("\n=====================================\n");
    fprintf("Processing: %s\n", plot_sets(i).name);
    fprintf("=====================================\n");

    input = plot_sets(i).input;

    % =====================================================
    % LOAD FIELD DATA
    % =====================================================
    % fprintf("*** LOADING CSV FILES ***\n");

    [phi, theta, Emag, Emag_dB] = load_field_data(input);

    % =====================================================
    % COMPUTE DIRECTIVITY
    % =====================================================
    % fprintf("\n*** COMPUTING DIRECTIVITY ***\n");

    [phi_d, theta_d, D, D_dB] = compute_directivity(phi, theta, Emag, input.quantity);

    % =====================================================
    % RECONSTRUCT FULL SPHERE
    % =====================================================

    [phi_full, theta_full, D_full, D_dB_full] = reconstruct_full_sphere(phi_d, theta_d, D, D_dB);

    % =====================================================
    % 2D PLOT
    % =====================================================
    
    if plot_mode == "overlay"
        figure(1); 
        plot_2D_cut_rect_overlay(phi_full, theta_full, D_dB_full, "phi", 0, [-180 180], plot_sets(i).label); 

        figure(2); 
        plot_2D_cut_polar_overlay(phi_full, theta_full, D_dB_full, "phi", 0, [-180 180], plot_sets(i).label); 
    else
        plot_2D_cut(phi_full, theta_full, D_dB_full, "phi", 0, [-180 180], "both");
    end

    % =====================================================
    % 3D PLOT
    % =====================================================
    
    figure; 
    plot_3D_pattern(D_dB_full, theta_full, phi_full, true, plot_sets(i).name);
end

fprintf("\n*** DONE! ***\n");