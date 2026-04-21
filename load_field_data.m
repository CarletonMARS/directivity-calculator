function [phi, theta, Emag, Emag_dB] = load_field_data(input)

% =========================================================
% Validate inputs
% =========================================================
valid_field_types = ["cartesian", "spherical", "total"];
valid_formats     = ["complex", "magnitude"];
valid_scales      = ["linear", "dB"];
valid_quantities  = ["field", "power"];

if ~any(input.field_type == valid_field_types)
    error("input.field_type must be 'cartesian', 'spherical', or 'total'");
end

if ~any(input.data_format == valid_formats)
    error("input.data_format must be 'complex' or 'magnitude'");
end

if ~any(input.scale == valid_scales)
    error("input.scale must be 'linear' or 'dB'");
end

if ~any(input.quantity == valid_quantities)
    error("input.quantity must be 'field' or 'power'");
end

fprintf("Loading field data...\n");

% =========================================================
% MAIN SWITCH
% =========================================================
switch input.field_type

    % =====================================================
    % CARTESIAN
    % =====================================================
    case "cartesian"

        Ex = readmatrix(input.paths.Ex);
        Ey = readmatrix(input.paths.Ey);
        Ez = readmatrix(input.paths.Ez);

        phi   = Ex(:,1);
        theta = Ex(:,2);

        switch input.data_format

            % -----------------------------------------
            % COMPLEX
            % -----------------------------------------
            case "complex"

                Ex_c = Ex(:,3) + 1j*Ex(:,4);
                Ey_c = Ey(:,3) + 1j*Ey(:,4);
                Ez_c = Ez(:,3) + 1j*Ez(:,4);

            % -----------------------------------------
            % MAGNITUDE
            % -----------------------------------------
            case "magnitude"

                Ex_mag = Ex(:,3);
                Ey_mag = Ey(:,3);
                Ez_mag = Ez(:,3);

                if input.scale == "dB"

                    if input.quantity == "field"
                        Ex_mag = 10.^(Ex_mag./20);
                        Ey_mag = 10.^(Ey_mag./20);
                        Ez_mag = 10.^(Ez_mag./20);

                    elseif input.quantity == "power"
                        Ex_mag = 10.^(Ex_mag./10);
                        Ey_mag = 10.^(Ey_mag./10);
                        Ez_mag = 10.^(Ez_mag./10);

                    else
                        error("input.quantity must be 'field' or 'power'");
                    end

                end

                Ex_c = Ex_mag;
                Ey_c = Ey_mag;
                Ez_c = Ez_mag;

        end

        Emag = sqrt(abs(Ex_c).^2 + abs(Ey_c).^2 + abs(Ez_c).^2);

        fprintf("Loaded Ex, Ey, Ez successfully.\n");


    % =====================================================
    % SPHERICAL
    % =====================================================
    case "spherical"

        Etheta = readmatrix(input.paths.Etheta);
        Ephi   = readmatrix(input.paths.Ephi);

        phi   = Etheta(:,1);
        theta = Etheta(:,2);

        switch input.data_format

            % -----------------------------------------
            % COMPLEX
            % -----------------------------------------
            case "complex"

                Eth_c = Etheta(:,3) + 1j*Etheta(:,4);
                Eph_c = Ephi(:,3)   + 1j*Ephi(:,4);

            % -----------------------------------------
            % MAGNITUDE
            % -----------------------------------------
            case "magnitude"

                Eth_mag = Etheta(:,3);
                Eph_mag = Ephi(:,3);

                if input.scale == "dB"

                    if input.quantity == "field"
                        Eth_mag = 10.^(Eth_mag./20);
                        Eph_mag = 10.^(Eph_mag./20);

                    elseif input.quantity == "power"
                        Eth_mag = 10.^(Eth_mag./10);
                        Eph_mag = 10.^(Eph_mag./10);

                    else
                        error("input.quantity must be 'field' or 'power'");
                    end

                end

                Eth_c = Eth_mag;
                Eph_c = Eph_mag;

        end

        Emag = sqrt(abs(Eth_c).^2 + abs(Eph_c).^2);

        fprintf("Loaded Etheta and Ephi successfully.\n");


    % =====================================================
    % TOTAL
    % =====================================================
    case "total"

        Etotal = readmatrix(input.paths.Etotal);

        phi   = Etotal(:,1);
        theta = Etotal(:,2);

        switch input.data_format

            % -----------------------------------------
            % COMPLEX
            % -----------------------------------------
            case "complex"

                E_c = Etotal(:,3) + 1j*Etotal(:,4);
                Emag = abs(E_c);

            % -----------------------------------------
            % MAGNITUDE
            % -----------------------------------------
            case "magnitude"

                raw = Etotal(:,3);

                if input.scale == "dB"

                    if input.quantity == "field"
                        Emag = 10.^(raw./20);

                    elseif input.quantity == "power"
                        Emag = 10.^(raw./10);

                    else
                        error("input.quantity must be 'field' or 'power'");
                    end

                else
                    Emag = raw;
                end

        end

        fprintf("Loaded total field successfully.\n");

end

% =========================================================
% Ensure column vectors
% =========================================================
phi   = phi(:);
theta = theta(:);
Emag  = Emag(:);

if input.quantity == "field"
    Emag_dB = 20*log10(Emag);
elseif input.quantity == "power"
    Emag_dB = 10*log10(Emag);
else
    error("input.quantity must be 'field' or 'power'");
end

if input.angle_units == "radians"
    phi   = rad2deg(phi); 
    theta = rad2deg(theta);
elseif input.angle_units ~= "degrees"
     error("input.angle_units must be 'degrees' or 'radians'");
end

%disp(theta); 

fprintf("Done loading data.\n");

end