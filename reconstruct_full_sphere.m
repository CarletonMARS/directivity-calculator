function [phi_full, theta_full, D_full, D_dB_full] = reconstruct_full_sphere(phi, theta, D, D_dB)

    % =========================================================
    % Ensure column vectors
    % =========================================================
    phi   = phi(:);
    theta = theta(:);
    D     = D(:);
    D_dB  = D_dB(:);
    
    % =========================================================
    % Original data (θ >= 0)
    % =========================================================
    phi_pos   = phi;
    theta_pos = theta;
    D_pos     = D;
    D_dB_pos  = D_dB;
    
    % =========================================================
    % Mirrored data (θ < 0)
    % =========================================================
    theta_neg = -theta;
    
    phi_neg = phi + 180;
    phi_neg = wrapTo180(phi_neg);   % ensure [-180, 180]
    
    D_neg    = D;
    D_dB_neg = D_dB;
    
    % =========================================================
    % Combine
    % =========================================================
    phi_full   = [phi_pos;   phi_neg];
    theta_full = [theta_pos; theta_neg];
    D_full     = [D_pos;     D_neg];
    D_dB_full  = [D_dB_pos;  D_dB_neg];
    
    % =========================================================
    % Remove duplicates (θ = 0 plane)
    % =========================================================
    [unique_pts, idx] = unique([phi_full, theta_full], "rows");
    
    phi_full   = unique_pts(:,1);
    theta_full = unique_pts(:,2);
    D_full     = D_full(idx);
    D_dB_full  = D_dB_full(idx);
    
    % =========================================================
    % Sort (nice for plotting)
    % =========================================================
    [~, sort_idx] = sortrows([phi_full, theta_full], [1 2]);
    
    phi_full   = phi_full(sort_idx);
    theta_full = theta_full(sort_idx);
    D_full     = D_full(sort_idx);
    D_dB_full  = D_dB_full(sort_idx);
    
    fprintf("Reconstruction complete.\n");

end