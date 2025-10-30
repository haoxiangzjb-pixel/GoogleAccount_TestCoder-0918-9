// Definindo um enum para representar diferentes tipos de mensagens
#[derive(Debug)]
enum Mensagem {
    Sair,
    Mover { x: i32, y: i32 },
    Escrever(String),
    MudarCor(i32, i32, i32),
}

// Função que usa match para lidar com diferentes valores do enum
fn exemplo_match(msg: Mensagem) {
    match msg {
        Mensagem::Sair => {
            println!("Recebida mensagem para sair");
        }
        Mensagem::Mover { x, y } => {
            println!("Movendo para posição x: {}, y: {}", x, y);
        }
        Mensagem::Escrever(texto) => {
            println!("Escrevendo texto: '{}'", texto);
        }
        Mensagem::MudarCor(r, g, b) => {
            println!("Mudando cor para RGB({}, {}, {})", r, g, b);
        }
    }
}

fn main() {
    // Exemplos de uso do enum com diferentes valores
    let mensagem1 = Mensagem::Sair;
    let mensagem2 = Mensagem::Mover { x: 10, y: 20 };
    let mensagem3 = Mensagem::Escrever(String::from("Olá, Rust!"));
    let mensagem4 = Mensagem::MudarCor(255, 128, 0);

    println!("Exemplo de uso do match com enum em Rust:\n");
    
    exemplo_match(mensagem1);
    exemplo_match(mensagem2);
    exemplo_match(mensagem3);
    exemplo_match(mensagem4);
    
    println!("\nTodos os possíveis valores do enum foram tratados com segurança usando match!");
}