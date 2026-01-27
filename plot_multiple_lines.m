% Script para plotar múltiplas linhas e salvar com nome aleatório

% Gerar dados de exemplo
x = 0:0.1:10;
y1 = sin(x);
y2 = cos(x);
y3 = sin(x) .* exp(-x/10);

% Criar figura
figure;

% Plotar múltiplas linhas
plot(x, y1, 'LineWidth', 2, 'DisplayName', 'sin(x)');
hold on;
plot(x, y2, 'LineWidth', 2, 'DisplayName', 'cos(x)');
plot(x, y3, 'LineWidth', 2, 'DisplayName', 'sin(x)*exp(-x/10)');
hold off;

% Adicionar legendas e rótulos
legend('show');
xlabel('x');
ylabel('y');
title('Gráfico com Múltiplas Linhas');

% Gerar nome aleatório para o arquivo
random_name = sprintf('plot_%d.png', randi([10000, 99999]));

% Salvar o gráfico
saveas(gcf, random_name);

fprintf('Gráfico salvo como: %s\n', random_name);