function [Y, H] = filtrofreq2d(imagen, ventana, filtro, varargin)

X = im2double(imagen);
[M, N, O] = size(imagen);
H = zeros(M, N);

% Ventana de filtro
switch ventana
    case 'Gauss'
        sigma = varargin{1};
        for h = 1 : M
            dx = (h - M / 2) / (N / 2);
            for k = 1: N 
                dy = (k - N / 2) / (N / 2);
                dxy = sqrt((dx^2) + (dy^2));
                
                %if dxy / sigma < 1
                    H(h,k) = exp(- (dxy ^ 2) / (2 * sigma ^ 2));
                %end
            end
        end
    case 'GaussMod'
        K = varargin{1};
        n = varargin{2};
        for h = 1 : M
            dx = (h - M / 2) / (N / 2);
            for k = 1: N 
                dy = (k - N / 2) / (N / 2);
                dxy = sqrt((dx^2) + (dy^2));
                H(h,k) = exp(- (dxy ^ n) / K);
            end
        end
    case 'Barlett'
        sigma = varargin{1};
        for h = 1 : M
            dx = (h - M / 2) / (N / 2);
            for k = 1: N 
                dy = (k - N / 2) / (N / 2);
                dxy = sqrt((dx^2) + (dy^2));
                if dxy / sigma < 1
                    H(h,k) = 1 - (dxy / sigma);
                end
            end
        end
    case 'Coseno'
        sigma = varargin{1};
        for h = 1 : M
            dx = (h - M / 2) / (N / 2);
            for k = 1: N 
                dy = (k - N / 2) / (N / 2);
                if (abs(dx) < sigma && abs(dy) < sigma)
                    H(h,k) = cos((pi * dx) / (2 * sigma)) * cos((pi * dy) / (2 * sigma));
                end
            end
        end
    case 'Hanning'
        sigma = varargin{1};
        for h = 1 : M
            dx = (h - M / 2) / (N / 2);
            for k = 1: N 
                dy = (k - N / 2) / (N / 2);
                dxy = sqrt((dx^2) + (dy^2));
                if dxy / sigma < 1
                    H(h,k) = 0.5 * (cos((pi * dxy) / sigma) + 1);
                end
            end
        end
    case 'Perfecto'
        cx = M / 2;
        cy = N / 2;
        r = varargin{1} * min(cx, cy);
        for h = 1 : M
            for k = 1: N 
                if ( (((h-cx)^2) + ((k - cy)^2)) < r^2)
                    H(h,k) = 1;
                end
            end
        end
    otherwise 
        error('Ingrese el nombre correcto de la ventana deseada');
end

% Aplicar el filtro a cada canal de la imagen
Y = zeros(M, N, O);

switch filtro
    case 'PasaAltas'
        H = 1 - H;

    case 'PasaBajas'
        % H ya es un filtro pasa bajas

    case 'PasaBanda'
        % Crear una matriz binaria para el filtro pasa banda
        if strcmp(ventana, 'GaussMod')
            freq_baja = varargin{3};
            freq_alta = varargin{4};
        else
            freq_baja = varargin{2};
            freq_alta = varargin{3};
        end
        [U, V] = meshgrid(1:N, 1:M);
        D = sqrt((U - N/2).^2 + (V - M/2).^2);
        H_band = double(D >= freq_baja * min(M, N) / 2 & D <= freq_alta * min(M, N) / 2);
        H = H .* H_band;

    case 'RechazaBanda'
        % Crear una matriz binaria para el filtro rechaza banda
        if strcmp(ventana, 'GaussMod')
            freq_baja = varargin{3};
            freq_alta = varargin{4};
        else
            freq_baja = varargin{2};
            freq_alta = varargin{3};
        end
        [U, V] = meshgrid(1:N, 1:M);
        D = sqrt((U - N/2).^2 + (V - M/2).^2);
        H_band = double(D >= freq_baja * min(M, N) / 2 & D <= freq_alta * min(M, N) / 2);
        H = H .* (1 - H_band);

    otherwise
        error('Filtro no reconocido');
end

for c = 1 : O
    xf = fftshift(fft2(X(:,:,c)));
    yf = xf .* H;
    Y(:,:,c) = real(ifft2(ifftshift(yf)));
end

