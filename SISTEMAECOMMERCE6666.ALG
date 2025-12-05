
Algoritmo "SistemaEcommerce"

//variaveis
Var
   emailLogin, senhaLogin : caractere
   logadoAdmin, logadoCliente : logico

   opcao : inteiro
   i : inteiro
   qtd : inteiro
   escolh : inteiro

   // Cadastro cliente
   nomeCliente, documento, telefone, endereco : caractere
   cep : caractere

   // Produtos (fixos para teste)
   produtos : vetor[1..5] de caractere
   precos : vetor[1..5] de real

   // Carrinho
   carrinhoNome : vetor[1..20] de caractere
   carrinhoQtd : vetor[1..20] de inteiro
   carrinhoPrecoUnit : vetor[1..20] de real
   itensCarrinho : inteiro

   // Frete e totais
   subtotal, frete, total : real

   // Relatório
   relTotal : vetor[1..50] de real
   qtdTransacoes : inteiro


Inicio

// PRODUTOS
produtos[1] <- "Arroz 1kg"
produtos[2] <- "Feijao 1kg"
produtos[3] <- "Cafe"
produtos[4] <- "Macarrao"
produtos[5] <- "Acucar 1kg"

precos[1] <- 6.50
precos[2] <- 8.00
precos[3] <- 12.00
precos[4] <- 4.30
precos[5] <- 5.00

itensCarrinho <- 0
qtdTransacoes <- 0
frete <- 0

// LOGIN
Escreval("===== LOGIN =====")
Escreval("E-mail:")
Leia(emailLogin)
Escreval("Senha:")
Leia(senhaLogin)

// Admin
Se (emailLogin = "admin") e (senhaLogin = "admin") entao
   logadoAdmin <- Verdadeiro
   logadoCliente <- Falso
Senao
   logadoCliente <- Verdadeiro
   logadoAdmin <- Falso
Fimse


// MENU CLIENTE
Se (logadoCliente) entao
   opcao <- 0

   Enquanto (opcao <> 9) faca

      Escreval("")
      Escreval("===== MENU CLIENTE =====")
      Escreval("1 - Cadastrar Dados")
      Escreval("2 - Listar Produtos")
      Escreval("3 - Adicionar ao Carrinho")
      Escreval("4 - Calcular Frete por Região")
      Escreval("5 - Finalizar Compra (Checkout)")
      Escreval("6 - Remover item do carrinho")
      Escreval("9 - Sair")
      Leia(opcao)


      // CADASTRO
      Se (opcao = 1) entao
         Escreval("Nome: ")
         Leia(nomeCliente)
         Escreval("CPF/CNPJ: ")
         Leia(documento)
         Escreval("Telefone: ")
         Leia(telefone)
         Escreval("Endereço: ")
         Leia(endereco)
      Fimse


      // LISTAR PRODUTOS
      Se (opcao = 2) entao
         Escreval("===== PRODUTOS =====")
         Para i de 1 ate 5 faca
            Escreval(i, " - ", produtos[i], "   R$ ", precos[i])
         Fimpara
      Fimse


      // ADD AO CARRINHO
      Se (opcao = 3) entao
         Escreval("Escolha o produto pelo número:")
         Leia(escolh)

         Se (escolh < 1) ou (escolh > 5) entao
            Escreval("Produto inválido!")
         Senao
            Escreval("Quantidade desejada:")
            Leia(qtd)

            itensCarrinho <- itensCarrinho + 1
            carrinhoNome[itensCarrinho] <- produtos[escolh]
            carrinhoQtd[itensCarrinho] <- qtd
            carrinhoPrecoUnit[itensCarrinho] <- precos[escolh]

            Escreval("Adicionado ao carrinho!")
         Fimse
      Fimse


      //  FRETE POR REGIÃO
      Se (opcao = 4) entao
         Escreval("===== REGIOES =====")
         Escreval("1 - Norte     (45)")
         Escreval("2 - Nordeste  (35)")
         Escreval("3 - Centro-Oeste (30)")
         Escreval("4 - Sudeste   (20)")
         Escreval("5 - Sul       (25)")
         Leia(escolh)

         Se (escolh = 1) entao
            frete <- 45
         Senao
            Se (escolh = 2) entao
               frete <- 35
            Senao
               Se (escolh = 3) entao
                  frete <- 30
               Senao
                  Se (escolh = 4) entao
                     frete <- 20
                  Senao
                     Se (escolh = 5) entao
                        frete <- 25
                     Senao
                        Escreval("Região inválida! Frete padrão 50")
                        frete <- 50
                     FimSe
                  FimSe
               FimSe
            FimSe
         FimSe

         Escreval("Frete = R$ ", frete)
      Fimse


      // REMOVER DO CARRINHO
      Se (opcao = 6) entao

         Se (itensCarrinho = 0) entao
            Escreval("Carrinho vazio!")
         Senao

            Escreval("===== CARRINHO =====")
            Para i de 1 ate itensCarrinho faca
               Escreval(i, " - ", carrinhoNome[i], " Qtd: ", carrinhoQtd[i], "  Preço: ", carrinhoPrecoUnit[i])
            Fimpara

            Escreval("Informe número para remover:")
            Leia(escolh)

            Se (escolh < 1) ou (escolh > itensCarrinho) entao
               Escreval("Item inválido!")
            Senao
               Para i de escolh ate itensCarrinho - 1 faca
                  carrinhoNome[i] <- carrinhoNome[i+1]
                  carrinhoQtd[i] <- carrinhoQtd[i+1]
                  carrinhoPrecoUnit[i] <- carrinhoPrecoUnit[i+1]
               Fimpara

               itensCarrinho <- itensCarrinho - 1
               Escreval("Item removido!")
            Fimse
         Fimse
      Fimse



      // CHECKOUT
      Se (opcao = 5) entao
         subtotal <- 0
         Para i de 1 ate itensCarrinho faca
            subtotal <- subtotal + (carrinhoQtd[i] * carrinhoPrecoUnit[i])
         Fimpara

         total <- subtotal + frete

         Escreval("========== CHECKOUT ==========")
         Escreval("Subtotal: R$ ", subtotal)
         Escreval("Frete: R$ ", frete)
         Escreval("TOTAL: R$ ", total)

         qtdTransacoes <- qtdTransacoes + 1
         relTotal[qtdTransacoes] <- total
      Fimse

   FimEnquanto
Fimse


// ADMIN
Se (logadoAdmin) entao
   opcao <- 0
   Enquanto (opcao <> 9) faca
      Escreval("===== MENU ADMIN =====")
      Escreval("1 - Ver Relatorio")
      Escreval("9 - Sair")
      Leia(opcao)

      Se (opcao = 1) entao
         Para i de 1 ate qtdTransacoes faca
            Escreval(i, " - Total: R$ ", relTotal[i])
         Fimpara
      Fimse

   FimEnquanto
Fimse


Escreval("Sistema Encerrado.")

Fimalgoritmo
