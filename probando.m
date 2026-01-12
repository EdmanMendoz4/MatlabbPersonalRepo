% Ruta de la carpeta que contiene los DICOM
folder = 'C:\Users\edman\Downloads\Anonymized_20250512\series-00000';

% Leer la serie como un volumen 3D
vol = dicomreadVolume(folder);  % Requiere versiones recientes de MATLAB
% Eliminar dimensiones singleton si las hay
vol = squeeze(vol);

% Verificar que sea 3D
if ndims(vol) ~= 3
    error('El volumen no es 3D.');
end

% Normalizar a [0, 1] si es tipo double o single
if isfloat(vol)
    vol = mat2gray(vol);  % Asegura que esté en rango [0, 1]
end

% Convertir a tipo compatible (por ejemplo, single)
vol = single(vol);  

% Mostrar volumen
volshow(vol);
volshow(vol);         % Visualización volumétrica

% Normalizar a double para visualizar mejor
vol = double(vol);

% Obtener tamaño del volumen
[rows, cols, slices] = size(vol);

% Parámetros: porcentaje de corte en cada plano (0 a 1)
pct_axial = 0.2;    % Corte axial (eje Z)
pct_sagittal = 0.7; % Corte sagital (eje X)
pct_coronal = 0.4;  % Corte coronal (eje Y)

% Calcular índices
idx_axial    = round(pct_axial * slices);
idx_sagittal = round(pct_sagittal * cols);
idx_coronal  = round(pct_coronal * rows);

% Extraer cortes
axial_slice    = squeeze(vol(:, :, idx_axial));         % XY
sagittal_slice = squeeze(vol(:, idx_sagittal, :));      % YZ
coronal_slice  = squeeze(vol(idx_coronal, :, :));       % XZ

% Visualizar los tres cortes
figure;

subplot(1, 3, 1);
imshow(axial_slice, []);
title(['Axial (Z) - ' num2str(pct_axial * 100) '%']);

subplot(1, 3, 2);
imshow(rot90(sagittal_slice), []);
title(['Sagittal (X) - ' num2str(pct_sagittal * 100) '%']);

subplot(1, 3, 3);
imshow(rot90(coronal_slice), []);
title(['Coronal (Y) - ' num2str(pct_coronal * 100) '%']);