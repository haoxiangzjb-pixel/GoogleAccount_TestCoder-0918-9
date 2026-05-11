`timescale 1ns/1ps

module d_flip_flop_tb;

    // Sinais de teste
    reg clk;
    reg rst;
    reg d;
    wire q;

    // Instância do Device Under Test (DUT)
    d_flip_flop dut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q)
    );

    // Geração de clock com período de 10ns
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Estímulos de teste
    initial begin
        // Inicialização
        rst = 1;
        d = 0;
        
        #12;
        
        // Libera reset
        rst = 0;
        
        // Testa transição 0 -> 1
        d = 1;
        #10;
        
        // Testa transição 1 -> 0
        d = 0;
        #10;
        
        // Testa múltiplas transições
        d = 1;
        #10;
        d = 1;
        #10;
        d = 0;
        #10;
        
        // Testa reset durante operação
        rst = 1;
        #10;
        rst = 0;
        
        // Finaliza simulação
        #20;
        $finish;
    end

    // Monitoramento de saída
    initial begin
        $monitor("Tempo=%0t | rst=%b | d=%b | q=%b", $time, rst, d, q);
    end

endmodule

// Módulo do flip-flop D para referência
module d_flip_flop(
    input clk,
    input rst,
    input d,
    output reg q
);

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else
            q <= d;
    end

endmodule
