programa
{
	funcao cadastra_aluno(cadeia quadro_aluno[][],inteiro qtd_aluno)
	{
		cadeia nome_aluno,mes_nascimento_aluno,turma_aluno,nota_um,nota_dois,nota_tres
		
		escreva("Qual o nome do aluno? ")
		leia(nome_aluno)
		quadro_aluno[qtd_aluno][0] = nome_aluno
		escreva("Qual o mês de nascimento do aluno? ")
		leia(mes_nascimento_aluno)
		quadro_aluno[qtd_aluno][1] = mes_nascimento_aluno
		escreva("Qual a turma do aluno? ")
		leia(turma_aluno)
		quadro_aluno[qtd_aluno][2] = turma_aluno
		escreva("N1? ")
		leia(nota_um)
		quadro_aluno[qtd_aluno][3] = nota_um
		escreva("N2? ")
		leia(nota_dois)
		quadro_aluno[qtd_aluno][4] = nota_dois
		escreva("N3? ")
		leia(nota_tres)
		quadro_aluno[qtd_aluno][5] = nota_tres
	}

	funcao inicio()
	{
		cadeia quadro_aluno[100][6],turma
		inteiro qtd_aluno = 0 ,opcao = 0
		real media_sala
		faca
		{	
			escreva("O que deseja fazer? ")
			leia(opcao)		
			se(opcao==1)
			{		
						
				se(qtd_aluno <= 100)
				{
					cadastra_aluno(quadro_aluno,qtd_aluno)	
					qtd_aluno+=1
				}senao
				{
					escreva("Não temos mais vagas.")
				}			
			}
			
		}enquanto(verdadeiro)
	}		
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 1122; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = {quadro_aluno, 3, 30, 12};
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */