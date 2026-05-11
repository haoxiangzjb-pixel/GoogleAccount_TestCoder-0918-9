// Testbench для D-триггера
// Модуль D-триггера (для справки)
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

// Тестовая плата (testbench)
module d_flipflop_tb;

    // Сигналы тестбенча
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

    // Генерация тактового сигнала (период 20 единиц времени)
    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

    // Тестовые стимулы
    initial begin
        // Инициализация сигналов
        rst_n = 0;
        d = 0;

        // Сброс активен
        #35;
        rst_n = 1;  // Снятие сброса

        // Тест 1: Установка d = 1
        d = 1;
        #20;

        // Тест 2: Установка d = 0
        d = 0;
        #20;

        // Тест 3: Проверка передачи данных
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;

        // Тест 4: Активный сброс во время работы
        rst_n = 0;
        #20;
        rst_n = 1;
        #20;

        // Завершение симуляции
        $display("Тестирование завершено.");
        $finish;
    end

    // Мониторинг выходных сигналов
    initial begin
        $monitor("Time=%0t | rst_n=%b | d=%b | q=%b | q_n=%b", 
                 $time, rst_n, d, q, q_n);
    end

endmodule
