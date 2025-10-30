% Script MATLAB para plotar múltiplas linhas e salvar em arquivo com nome aleatório

% Gerar dados para múltiplas linhas
x = 0:0.1:10;
y1 = sin(x);
y2 = cos(x);
y3 = sin(x) .* cos(x);
y4 = sin(x) + cos(x);

% Criar o gráfico com múltiplas linhas
figure;
plot(x, y1, 'r-', 'LineWidth', 2); hold on;
plot(x, y2, 'b--', 'LineWidth', 2);
plot(x, y3, 'g:', 'LineWidth', 2);
plot(x, y4, 'm-.', 'LineWidth', 2);
xlabel('X');
ylabel('Y');
title('Gráfico com Múltiplas Linhas');
legend('sin(x)', 'cos(x)', 'sin(x)*cos(x)', 'sin(x)+cos(x)');
grid on;

% Gerar nome aleatório para o arquivo
random_name = ['plot_' num2str(randi(999999)) '.png'];

% Salvar o gráfico com o nome aleatório
saveas(gcf, random_name);

fprintf('Gráfico salvo como: %s\n', random_name);