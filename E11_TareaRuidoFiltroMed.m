clear all;
clc;
close all hidden;

X = imread("letras.jpg");
X = rgb2gray(X);
X = im2double(X);

intensity = 0.01;
variance = 0.1;

[M,N] = size(X);

%Z = imnoise(X,"gaussian",0.01,0.1);
Z = X + sqrt(variance)*randn([M,N]) + intensity;
Z = max(0,min(Z,1));

%Y = imnoise(X, "speckle",0.01);
Y = X + sqrt(12*intensity)*X.*(rand([M,N])-.5);

A = median_filter(Z,3,M,N);
B = median_filter(Y,3,M,N);

R = median_filter(A,3,M,N);
T = median_filter(B,3,M,N);


figure ()
subplot (241); imshow(X); title('Original');
subplot (242); imshow(Z); title('Ruido');
subplot(243); imshow (A); title('Filtrado');
subplot(244); imshow (R); title('2nd Filtrado');
subplot (245); imshow(X); title('Original');
subplot (246); imshow(Y); title('Ruido');
subplot(247); imshow (B); title('Filtrado');
subplot(248); imshow (T); title('2nd Filtrado');


function filtered_image = median_filter(image, window_size,M,N)
    
    %Convertir a uint8
    image = im2uint8(image);

    % Define el tamaño del padding
    pad_size = floor(window_size / 2);
    
    % Aplica padding a la imagen
    padded_image = padarray(image, [pad_size, pad_size], 'symmetric');
    
    % Inicializa la imagen filtrada
    filtered_image = zeros(M, N, 'uint8');
    
    % Aplica el filtro de mediana
    for i = 1:M
        for j = 1:N
            % Extrae la vecindad
            window = padded_image(i:i+window_size-1, j:j+window_size-1);
            % Calcula la mediana y la asigna a la nueva imagen
            filtered_image(i, j) = median(window(:));
        end
    end
end