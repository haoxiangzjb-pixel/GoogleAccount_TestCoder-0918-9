% Bucle en MATLAB que calcula la suma de una serie
% Serie: suma de los primeros n números naturales (1 + 2 + 3 + ... + n)

% Definir el número de términos de la serie
n = 100;

% Inicializar la suma
suma = 0;

% Bucle para calcular la suma de la serie
for i = 1:n
    suma = suma + i;
end

% Mostrar el resultado
fprintf('La suma de los primeros %d números naturales es: %d\n', n, suma);
