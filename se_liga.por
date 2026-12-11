programa
{
	inclua biblioteca Matematica --> mat

	funcao inicio()
	{
		// Vetores para armazenar até 50 produtos diferentes
		cadeia nomes[50]
		real precos[50]
		inteiro estoque[50]
		
		inteiro totalProdutos = 0
		inteiro opcao = -1

		// Pré-cadastro opcional para facilitar os testes
		nomes[0] = "Salgado Assado"
		precos[0] = 6.50
		estoque[0] = 20

		nomes[1] = "Suco Natural"
		precos[1] = 5.00
		estoque[1] = 15

		nomes[2] = "Bolo de Chocolate"
		precos[2] = 4.50
		estoque[2] = 10
		totalProdutos = 3

		enquanto (opcao != 0)
		{
			escreva("\n========================================\n")
			escreva("     CONTROLE DE CANTINA ESCOLAR        \n")
			escreva("========================================\n")
			escreva("1 - Cadastrar novo produto\n")
			escreva("2 - Listar produtos e estoque\n")
			escreva("3 - Realizar venda\n")
			escreva("0 - Sair\n")
			escreva("Escolha uma opção: ")
			leia(opcao)

			limpa()

			escolha (opcao)
			{
				caso 1:
					se (totalProdutos < 50)
					{
						escreva("--- CADASTRO DE PRODUTO ---\n")
						escreva("Nome do produto: ")
						leia(nomes[totalProdutos])
						
						escreva("Preço unitário (R$): ")
						leia(precos[totalProdutos])
						
						escreva("Quantidade em estoque: ")
						leia(estoque[totalProdutos])
						
						totalProdutos++
						escreva("\nProduto cadastrado com sucesso!\n")
					}
					senao
					{
						escreva("\nLimite máximo de produtos atingido!\n")
					}
					pare

				caso 2:
					escreva("--- CARDÁPIO E ESTOQUE ATUAL ---\n")
					se (totalProdutos == 0)
					{
						escreva("Nenhum produto cadastrado.\n")
					}
					senao
					{
						para (inteiro i = 0; i < totalProdutos; i++)
						{
							escreva(i + 1, " - ", nomes[i], " | R$ ", mat.arredondar(precos[i], 2), " | Estoque: ", estoque[i], "\n")
						}
					}
					pare

				caso 3:
					se (totalProdutos == 0)
					{
						escreva("Cadastre produtos antes de realizar uma venda!\n")
					}
					senao
					{
						real totalPedido = 0.0
						caracter continuarVenda = 'S'
						inteiro codProduto, qtdComprada

						escreva("--- NOVA VENDA ---\n")

						// Loop para adicionar vários itens no mesmo pedido
						enquanto (continuarVenda == 'S' ou continuarVenda == 's')
						{
							// Mostra os produtos disponíveis
							para (inteiro i = 0; i < totalProdutos; i++)
							{
								escreva(i + 1, " - ", nomes[i], " (R$ ", precos[i], ") - Disp: ", estoque[i], "\n")
							}

							escreva("\nDigite o código do produto: ")
							leia(codProduto)
							
							// Ajusta o índice (usuário digita 1, vetor começa em 0)
							inteiro indice = codProduto - 1

							// Valida se o código existe
							se (indice >= 0 e indice < totalProdutos)
							{
								escreva("Quantidade desejada: ")
								leia(qtdComprada)

								// Valida se há estoque suficiente
								se (qtdComprada > 0 e qtdComprada <= estoque[indice])
								{
									real subtotal = precos[indice] * qtdComprada
									totalPedido = totalPedido + subtotal
									
									// Abate do estoque imediatamente
									estoque[indice] = estoque[indice] - qtdComprada
									
									escreva("Adicionado: ", qtdComprada, "x ", nomes[indice], " = R$ ", mat.arredondar(subtotal, 2), "\n")
									escreva("Subtotal do pedido: R$ ", mat.arredondar(totalPedido, 2), "\n")
								}
								senao
								{
									escreva("\n[ERRO] Quantidade inválida ou estoque insuficiente!\n")
								}
							}
							senao
							{
								escreva("\n[ERRO] Código de produto inválido!\n")
							}

							escreva("\nDeseja adicionar mais itens ao pedido? (S/N): ")
							leia(continuarVenda)
							limpa()
						}

						// Finalização e Pagamento (apenas se algum item foi comprado)
						se (totalPedido > 0)
						{
							real valorPago = 0.0
							escreva("--- FECHAMENTO DO PEDIDO ---\n")
							escreva("Total a pagar: R$ ", mat.arredondar(totalPedido, 2), "\n")

							enquanto (valorPago < totalPedido)
							{
								escreva("Valor recebido do cliente (R$): ")
								leia(valorPago)

								se (valorPago < totalPedido)
								{
									escreva("Valor insuficiente! Faltam R$ ", mat.arredondar(totalPedido - valorPago, 2), "\n")
								}
							}

							real troco = valorPago - totalPedido
							escreva("\n========================================\n")
							escreva("Venda finalizada com sucesso!\n")
							escreva("Troco a devolver: R$ ", mat.arredondar(troco, 2), "\n")
							escreva("========================================\n")
						}
					}
					pare

				caso 0:
					escreva("Encerrando o sistema da cantina...\n")
					pare

				caso contrario:
					escreva("Opção inválida! Tente novamente.\n")
			}
		}
	}
}