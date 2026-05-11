`timescale 1ns/1ps

// Модуль D-триггера
module d_flipflop (
    input wire clk,
    input wire rst_n,
    input wire d,
    output reg q,
    output wire q_n
);

    assign q_n = ~q;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 1'b0;
        else
            q <= d;
    end

endmodule

// Тестовая плата (Testbench)
module d_flipflop_tb;

    // Сигналы
    reg clk;
    reg rst_n;
    reg d;
    wire q;
    wire q_n;

    // Экземпляр тестируемого модуля
    d_flipflop uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q),
        .q_n(q_n)
    );

    // Генерация тактового сигнала (период 20нс)
    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

    // Тестовые стимулы
    initial begin
        // Инициализация
        rst_n = 0;
        d = 0;

        // Сброс
        #30 rst_n = 1;

        // Тест: передача 1
        d = 1;
        #20;

        // Тест: передача 0
        d = 0;
        #20;

        // Тест: передача 1
        d = 1;
        #20;

        // Тест: сброс во время работы
        rst_n = 0;
        #20;
        rst_n = 1;

        // Завершение симуляции
        #50 $finish;
    end

    // Мониторинг выходов
    initial begin
        $monitor("Time=%0t | rst_n=%b | d=%b | q=%b | q_n=%b", 
                 $time, rst_n, d, q, q_n);
    end

endmodule
