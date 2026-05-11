module d_flip_flop_tb;

    // Sinais de teste
    reg clk;
    reg rst;
    reg d;
    wire q;

    // Instância do DUT (Device Under Test)
    d_flip_flop uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q)
    );

    // Geração do clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Estímulo de teste
    initial begin
        // Inicialização
        rst = 1;
        d = 0;
        #12;
        
        // Libera reset
        rst = 0;
        
        // Teste 1: d = 0
        d = 0;
        #10;
        
        // Teste 2: d = 1
        d = 1;
        #10;
        
        // Teste 3: d = 0 novamente
        d = 0;
        #10;
        
        // Teste 4: d = 1 novamente
        d = 1;
        #10;
        
        // Teste com reset
        rst = 1;
        #10;
        
        // Libera reset e testa
        rst = 0;
        d = 1;
        #10;
        
        // Fim da simulação
        $finish;
    end

    // Monitoramento de saída
    initial begin
        $monitor("Time=%0t | rst=%b | d=%b | q=%b", $time, rst, d, q);
    end

endmodule
