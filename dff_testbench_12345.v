// Тестовая плата для D-триггера
`timescale 1ns/1ps

module dff_testbench;
    reg clk;
    reg rst;
    reg d;
    wire q;

    // Инстанцирование тестируемого модуля (предполагаем, что модуль называется dff)
    dff uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q)
    );

    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10 нс
    end

    // Процедура тестирования
    initial begin
        // Инициализация сигналов
        rst = 1;
        d = 0;
        
        // Сброс
        #15;
        rst = 0;
        
        // Тестирование различных входных комбинаций
        #10;
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;
        d = 0;
        #20;
        
        // Повторный сброс
        rst = 1;
        #15;
        rst = 0;
        #20;
        
        // Завершение симуляции
        $display("Simulation finished");
        $finish;
    end

    // Мониторинг сигналов
    initial begin
        $monitor("Time=%0t ns, CLK=%b, RST=%b, D=%b, Q=%b", $time, clk, rst, d, q);
    end
endmodule