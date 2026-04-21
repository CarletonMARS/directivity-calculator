function plot_3D_pattern(mag, theta, phi, is_dB, plt_title)
    patternCustom(mag, theta, phi); 
    title(plt_title); 

    ax = gca; 
    ax.FontName = 'Times New Roman';
    ax.FontSize = 18; 

    cb = colorbar; 
    label_str = "Magnitude"; if is_dB, label_str = "Magnitude (dB)"; end
    cb.Label.String = label_str; 
    cb.Label.FontSize = 18;
end