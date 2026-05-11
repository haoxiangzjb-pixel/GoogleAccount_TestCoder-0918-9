% Bucle para calcular la suma de una serie
n = 100; % Número de términos
suma = 0;

for i = 1:n
    suma = suma + i;
end

fprintf('La suma de los primeros %d números es: %d\n', n, suma);
