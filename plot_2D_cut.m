function plot_2D_cut(phi, theta, mag, cut_type, cut_value, angle_range, plot_type)

    % =========================================================
    % Plot Settings/formatting 
    % =========================================================
    font_name = 'Times New Roman'; 
    font_size = 18; 

    linewidth = 2.5; 

    % =========================================================
    % Data
    % =========================================================
    tol = 1e-3;
    
    phi   = phi(:);
    theta = theta(:);
    mag   = mag(:);
    
    % =========================================================
    % Extract cut
    % =========================================================
    switch cut_type
    
        % -----------------------------------------------------
        % Phi cut → sweep theta
        % -----------------------------------------------------
        case "phi"
    
            idx = abs(wrapTo180(phi - cut_value)) < tol;
    
            angle = theta(idx);
            data  = mag(idx);
    
            angle_label = "\theta (deg)";
            title_str = sprintf("Cut: \\phi = %.1f°", cut_value);
    
        % -----------------------------------------------------
        % Theta cut → sweep phi
        % -----------------------------------------------------
        case "theta"
    
            idx = abs(theta - cut_value) < tol;
    
            angle = phi(idx);
            data  = mag(idx);
    
            angle_label = "\phi (deg)";
            title_str = sprintf("Cut: \\theta = %.1f°", cut_value);
    
        otherwise
            error("cut_type must be 'phi' or 'theta'");
    
    end
    
    % =========================================================
    % Apply angular range
    % =========================================================
    if ~isempty(angle_range)
        idx_range = (angle >= angle_range(1)) & (angle <= angle_range(2));
        angle = angle(idx_range);
        data  = data(idx_range);
    end
    
    % =========================================================
    % Sort for clean plotting
    % =========================================================
    [angle, sort_idx] = sort(angle);
    data = data(sort_idx);
    
    % =========================================================
    % Rectangular Plot
    % =========================================================
    if plot_type == "rect" || plot_type == "both"
    
        figure;
        plot(angle, data, LineWidth=linewidth);
        title(title_str);
    
        xlabel(angle_label);
        ylabel("Directivity (dB)");

        ax = gca;
        ax.LineWidth = 1.2; 
        ax.FontName = font_name; 
        ax.FontSize = font_size; 
        ax.Box = 'on'; 
        ax.XAxis.MinorTick = 'on';
        ax.YAxis.MinorTick = 'on';
        ax.TickLength = [0.02 0.02]; 
    
    end
    
    % =========================================================
    % Polar Plot
    % =========================================================
    if plot_type == "polar" || plot_type == "both"
    
        angle_rad = deg2rad(angle);
    
        figure;
        polarplot(angle_rad, data, LineWidth=linewidth);
        title(title_str);
        
        r_step_size = 10; 
        rmin = floor(min(data)/r_step_size)*r_step_size;
        rmax = ceil(max(data)/r_step_size)*r_step_size;
        rticks(rmin:r_step_size:rmax);
        rlim([rmin rmax]);

        pax = gca;
        pax.LineWidth = 2; 
        pax.FontName = font_name; 
        pax.FontSize = font_size; 
        pax.ThetaZeroLocation = 'top';
        pax.ThetaDir = 'counterclockwise';
    end

end