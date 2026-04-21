function [phi, theta, D, D_dB] = compute_directivity(phi, theta, Emag, quantity)
    
    % Filter theta values
    % We want theta only in the range [0, 180] deg
    tol = 1e-6;
    idx = (theta >= (0 - tol)) & (theta <= (180 + tol));

    phi   = phi(idx);
    theta = theta(idx);
    Emag  = Emag(idx);

    % Radiation intensity (power pattern)
    if quantity == "field"
        U = abs(Emag).^2;
    elseif quantity == "power" 
        U = abs(Emag);
    else
        error("input.quantity must be 'field' or 'power'");
    end

    % Normalize (important for directivity)
    U_norm = U / max(U);

    theta_rad = deg2rad(theta);
    phi_rad   = deg2rad(phi);

    % Grid resolution estimate
    N = length(unique(theta));
    M = length(unique(phi));

    % Radiated power (numerical integration approximation)
    Prad = (pi/N) * (2*pi/M) * sum(U_norm .* sin(theta_rad));

    % ============================
    % COMPUTE DIRECTIVITY
    % ============================
    D = (4*pi * U_norm) / Prad;
    D_dB = 10*log10(D);

    fprintf("Computed directivity succesfully\n")
    fprintf("D_max (dB) = %.2f\n", max(D_dB)); 
end