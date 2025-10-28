// Тестовая плата для D-триггера
`timescale 1ns/1ps

module d_flipflop_tb();
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_not;

    // Instantiate the D flip-flop module
    // Предполагаем, что у нас есть модуль с именем d_flipflop
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_not(q_not)
    );

    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10
    end

    // Тестирование
    initial begin
        // Инициализация
        reset = 1;
        d = 0;
        #10;

        // Сброс
        reset = 0;
        #10;

        // Тестирование различных входных комбинаций
        d = 1;
        #20;

        d = 0;
        #20;

        d = 1;
        #20;

        d = 0;
        #20;

        // Повтор сброса
        reset = 1;
        #10;
        reset = 0;
        #20;

        // Завершение симуляции
        $finish;
    end

    // Мониторинг сигналов
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_Not: %b", 
                 $time, reset, d, q, q_not);
    end
endmodule