programa
{
	inclua biblioteca Util
	inclua biblioteca Tipos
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
	
	funcao real media_turma(cadeia quadro_aluno[][],inteiro qtd_aluno,cadeia turma)
	{
		
		real soma = 0.0, media=0.0, N1=0.0, N2=0.0 , N3 =0.0
		inteiro qtd_nota=0
		
		para(inteiro i=0;i<qtd_aluno;i++)
		{
			
			se(quadro_aluno[i][2] == turma)
			{
				N1 = Tipos.cadeia_para_real(quadro_aluno[i][3])
				N2 = Tipos.cadeia_para_real(quadro_aluno[i][4])
				N3 = Tipos.cadeia_para_real(quadro_aluno[i][5])
				soma = soma+N1+N2+N3
				qtd_nota+=3
			}
		}
		se(qtd_nota > 0)
		{
		    retorne soma/qtd_nota
		}
		senao
		{
		    retorne 0.0
		}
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
			se(opcao==2)
			{
				escreva("Qual turma gostaria de saber a média? ")
				leia(turma)
				media_sala = media_turma(quadro_aluno,qtd_aluno,turma)
				escreva("A média geral da turma ", turma," é:\n",media_sala,"\n")
				Util.aguarde(5000)
				limpa()
			}
		}enquanto(verdadeiro)
	}		
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 1934; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = {quadro_aluno, 5, 30, 12}-{soma, 32, 7, 4}-{media, 32, 19, 5}-{N1, 32, 30, 2}-{N2, 32, 38, 2}-{N3, 32, 47, 2};
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */