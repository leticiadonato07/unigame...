extends Control

# ===== STATUS DO JOGADOR =====
var nome_jogador = ""
var inicio_jogo = true
var desempenho = 0
var estresse = 0
var dinheiro = 0
var semestre = 1
var eventos_no_semestre = 0
var max_eventos_semestre = 5
var total_semestres = 8
var evento_atual = {}
var em_fim_de_semestre = false
var jogo_encerrado = false

# ===== PERFIL DO JOGADOR =====
var perfil_pressao = "focado"
var trabalha_estudando = false
var familia_ajuda = false

# ===== PERSONAGENS =====
var amigo1_nome = ""
var amigo1_tipo = ""
var amigo2_nome = ""
var amigo2_tipo = ""
var prof1_nome = ""
var prof1_tipo = ""
var prof2_nome = ""
var prof2_tipo = ""
var chefe_nome = ""
var chefe_tipo = ""
var familiar_nome = ""
var familiar_tipo = ""

# ===== CONTROLE DO QUESTIONÁRIO =====
var etapa_inicio = 0
var aguardando_botao_questionario = false

# ===== ANIMAÇÃO DE TEXTO =====
var texto_completo = ""
var texto_atual = ""
var index_letra = 0
var primeiro_evento_mostrado = false
var eventos_usados = []

# ===== SAVE PARA "CONTINUAR DE ONDE PAROU" =====
var save_desempenho = 0
var save_estresse = 0
var save_dinheiro = 0
var save_semestre = 1
var save_eventos_usados = []
var save_conquistas = []
var save_conquistas_desbloqueadas = []

# ===== CONQUISTAS =====
var conquistas = []
var conquistas_desbloqueadas = []
var lista_conquistas = [
	{"id": "sem_stress",         "nome": "🧘 Zen Total",         "desc": "Terminou um semestre com estresse abaixo de 20"},
	{"id": "rico",               "nome": "💰 Bem na Vida",        "desc": "Acumulou 300 de dinheiro"},
	{"id": "nota_maxima",        "nome": "🏆 10 no Histórico",    "desc": "Chegou a 90 de desempenho"},
	{"id": "sobrevivente",       "nome": "😤 Sobrevivente",       "desc": "Chegou ao 5º semestre com desempenho abaixo de 30"},
	{"id": "workaholic",         "nome": "💼 Workaholic",         "desc": "Aceitou estágio e freelance no mesmo semestre"},
	{"id": "dorminhoco",         "nome": "😴 Dorminhoco",         "desc": "Escolheu descansar 3 vezes seguidas"},
	{"id": "determinado",        "nome": "🔥 Determinado",        "desc": "Recuperou o desempenho depois de estar abaixo de 20"},
	{"id": "formado_stress",     "nome": "😵 Formado no Limite",  "desc": "Se formou com estresse acima de 80"},
	{"id": "formado_rico",       "nome": "🎩 Formado e Rico",     "desc": "Se formou com mais de 300 de dinheiro"},
	{"id": "perfeito",           "nome": "⭐ Jornada Perfeita",   "desc": "Se formou com desempenho >= 80 e estresse < 40"},
	{"id": "dupla_dinamica",     "nome": "👯 Dupla Dinâmica",     "desc": "Estudou com os dois amigos no mesmo semestre"},
	{"id": "professor_favorito", "nome": "🍎 Queridinho",         "desc": "Recebeu elogio dos dois professores"},
	{"id": "trabalhador",        "nome": "⚙️ Sem Parar",          "desc": "Trabalhou e estudou do 1º ao 8º semestre"}
]

var vezes_descansou_seguidas = 0
var estagio_no_semestre = false
var freelance_no_semestre = false
var desempenho_esteve_baixo = false
var estudou_amigo1_semestre = false
var estudou_amigo2_semestre = false
var elogio_prof1 = false
var elogio_prof2 = false

# =====================================================
# EVENTOS
# =====================================================

var evento_primeiro = {
	"texto": "É seu primeiro dia de aula. A sala está cheia, você não conhece ninguém.",
	"opcoes": ["Chegar cedo e sentar na frente", "Ficar no fundo mexendo no celular", "Chegar atrasado e ficar na porta"],
	"efeitos": [{"desempenho": 5}, {"desempenho": -5}, {"desempenho": -2}]
}

var eventos_sem1 = [
	{"texto": "Você se perdeu no campus e ficou 15 minutos andando em círculo.",
	"opcoes": ["Pedir ajuda pra alguém", "Continuar procurando", "Desistir e ir embora"],
	"efeitos": [{"estresse": -2}, {"estresse": 2}, {"desempenho": -3}]},

	{"texto": "__AMIGO1__ te chamou pra estudar na biblioteca antes da prova.",
	"opcoes": ["Ir estudar junto", "Ir mas acabar conversando", "Não ir"],
	"efeitos": [{"desempenho": 4}, {"estresse": -2}, {"estresse": 2}],
	"tag": "amigo1"},

	{"texto": "__PROF1__ pediu pra cada um se apresentar na frente da turma.",
	"opcoes": ["Fazer com confiança", "Fazer nervoso mas fazer", "Fingir que está doente"],
	"efeitos": [{"desempenho": 5}, {"desempenho": 2}, {"desempenho": -4, "estresse": 3}]},

	{"texto": "Primeira prova. Você estudou pouco.",
	"opcoes": ["Tentar resolver com calma", "Chutar as que não sabe", "Entregar em branco"],
	"efeitos": [{"desempenho": 3}, {"desempenho": -1}, {"desempenho": -5}]},

	{"texto": "O professor marcou prova pra semana que vem e você nem abriu o material.",
	"opcoes": ["Começar a estudar agora", "Estudar na véspera", "Confiar na sorte"],
	"efeitos": [{"desempenho": 5}, {"desempenho": 1}, {"desempenho": -5}]},

	{"texto": "Primeira aula de lógica de programação. Parece grego.",
	"opcoes": ["Assistir tutoriais em casa", "Copiar os exercícios do colega", "Fingir que entendeu"],
	"efeitos": [{"desempenho": 5}, {"desempenho": -2}, {"desempenho": -4}]},

	{"texto": "Você não entendeu nada da aula de __PROF1__ hoje.",
	"opcoes": ["Falar com __PROF1__ depois da aula", "Pesquisar em casa", "Deixar pra ver na prova"],
	"efeitos": [{"desempenho": 4}, {"desempenho": 2}, {"desempenho": -4}]},

	{"texto": "__AMIGO2__ te mandou mensagem pedindo pra estudar juntos no fim de semana.",
	"opcoes": ["Aceitar", "Aceitar mas cancelar depois", "Não responder"],
	"efeitos": [{"desempenho": 3}, {"estresse": 2}, {"estresse": 3}],
	"tag": "amigo2"},

	{"texto": "O professor devolveu a lista corrigida. Você tirou 4.",
	"opcoes": ["Refazer os erros pra entender", "Guardar e esquecer", "Reclamar da correção"],
	"efeitos": [{"desempenho": 5}, {"desempenho": -1}, {"estresse": 3}]},

	{"texto": "Faltam 3 dias pra entrega do primeiro trabalho e você não começou.",
	"opcoes": ["Começar agora mesmo", "Fazer na noite anterior", "Entregar atrasado"],
	"efeitos": [{"desempenho": 5}, {"desempenho": 1, "estresse": 4}, {"desempenho": -5}]}
]

var eventos_sem2 = [
	{"texto": "__PROF1__ formou grupos pra um trabalho valendo nota. Você ficou num grupo fraco.",
	"opcoes": ["Assumir e puxar o grupo", "Fazer sua parte e torcer", "Fazer tudo sozinho"],
	"efeitos": [{"desempenho": 6, "estresse": 3}, {"desempenho": 3}, {"desempenho": 4, "estresse": 5}]},

	{"texto": "Você percebeu que procrastinou a semana toda e a prova é amanhã.",
	"opcoes": ["Virar a noite estudando", "Estudar o que der e dormir", "Aceitar a nota ruim"],
	"efeitos": [{"desempenho": 4, "estresse": 6}, {"desempenho": 2}, {"desempenho": -7}]},

	{"texto": "__PROF2__ mandou um projeto pra entregar em PDF. Você nunca usou LaTeX.",
	"opcoes": ["Aprender do zero agora", "Usar Word mesmo", "Pedir ajuda pra __AMIGO1__"],
	"efeitos": [{"desempenho": 6}, {"desempenho": 3}, {"desempenho": 4}],
	"tag": "elogio_prof2"},

	{"texto": "Você finalmente entendeu ponteiros em C. Parece mágica.",
	"opcoes": ["Praticar mais exercícios", "Ir dormir satisfeito", "Mostrar pros colegas"],
	"efeitos": [{"desempenho": 6}, {"desempenho": 3}, {"desempenho": 2, "estresse": -2}]},

	{"texto": "__AMIGO1__ criou um grupo de estudos no WhatsApp. São 11 da noite.",
	"opcoes": ["Participar ativamente", "Entrar e só observar", "Ignorar e dormir"],
	"efeitos": [{"desempenho": 5, "estresse": 2}, {"desempenho": 2}, {"estresse": -2}],
	"tag": "amigo1"},

	{"texto": "Você procrastinou tanto que agora tem 3 entregas na mesma semana.",
	"opcoes": ["Organizar uma agenda e cumprir", "Fazer o que der", "Pedir prorrogação"],
	"efeitos": [{"desempenho": 5}, {"desempenho": 2, "estresse": 4}, {"desempenho": -3, "estresse": 3}]},

	{"texto": "__PROF2__ avisou que quem tirar abaixo de 5 vai pra recuperação.",
	"opcoes": ["Estudar pesado daqui pra frente", "Continuar igual e torcer", "Ir falar com __PROF2__"],
	"efeitos": [{"desempenho": 6}, {"desempenho": -2, "estresse": 4}, {"desempenho": 4}]},

	{"texto": "Você rodou na prova de cálculo. Primeira reprovação.",
	"opcoes": ["Fazer a recuperação com tudo", "Aceitar e focar nas outras matérias", "Entrar em crise"],
	"efeitos": [{"desempenho": 6}, {"desempenho": 2}, {"desempenho": -5, "estresse": 8}],
	"tag": "elogio_prof1"},

	{"texto": "Tem uma festa na república do colega na quinta. Tem prova na sexta.",
	"opcoes": ["Estudar e não ir", "Ir por pouco tempo e voltar cedo", "Ir e esquecer a prova"],
	"efeitos": [{"desempenho": 4}, {"desempenho": 1, "estresse": -2}, {"desempenho": -6, "estresse": -3}]},

	{"texto": "Você encontrou um bug absurdo num exercício que não deveria ter bug.",
	"opcoes": ["Depurar com calma", "Perguntar pra __AMIGO1__", "Entregar com o bug mesmo"],
	"efeitos": [{"desempenho": 5}, {"desempenho": 3}, {"desempenho": -3}],
	"tag": "amigo1"}
]

var eventos_sem3_4 = [
	{"texto": "Semana de provas pesada. São 3 provas em 4 dias.",
	"opcoes": ["Montar cronograma e cumprir", "Estudar o que der", "Rezar e torcer"],
	"efeitos": [{"desempenho": 10, "estresse": 5}, {"desempenho": 4}, {"desempenho": -8}]},

	{"texto": "Uma empresa parceira da faculdade está oferecendo um estágio de 20h semanais.",
	"opcoes": ["Aceitar", "Negociar menos horas", "Recusar por enquanto"],
	"efeitos": [{"dinheiro": 60, "estresse": 6}, {"dinheiro": 35, "estresse": 3}, {"estresse": -2}],
	"tag": "estagio_sem_chefe"},

	{"texto": "Seu notebook travou no meio do trabalho. Sem backup.",
	"opcoes": ["Refazer tudo na raça", "Entregar o que salvou", "Pedir prazo pro professor"],
	"efeitos": [{"desempenho": 5, "estresse": 8}, {"desempenho": 2}, {"desempenho": 3, "estresse": 3}]},

	{"texto": "Faz 4 dias dormindo menos de 5 horas por causa dos trabalhos.",
	"opcoes": ["Tirar uma tarde pra descansar", "Continuar no limite", "Virar mais uma noite"],
	"efeitos": [{"estresse": -5}, {"estresse": 4}, {"estresse": 9}],
	"tag": "descanso"},

	{"texto": "Um designer te pediu pra fazer um site freelance. Paga R$300.",
	"opcoes": ["Aceitar o freela", "Negociar prazo maior", "Recusar, sem tempo"],
	"efeitos": [{"dinheiro": 50}, {"dinheiro": 35}, {"dinheiro": 10}],
	"tag": "freelance"},

	{"texto": "O prazo do projeto é amanhã e você está na metade.",
	"opcoes": ["Virar a noite e entregar", "Entregar o que tem", "Pedir extensão de prazo"],
	"efeitos": [{"desempenho": 7, "estresse": 7}, {"desempenho": 3}, {"desempenho": 4, "estresse": 3}]},

	{"texto": "__PROF1__ avisou que o projeto final vale 40% da nota.",
	"opcoes": ["Começar já essa semana", "Deixar pra depois do feriado", "Ignorar até a última hora"],
	"efeitos": [{"desempenho": 8}, {"desempenho": 3}, {"desempenho": -10}]},

	{"texto": "Você está com 3 matérias atrasadas ao mesmo tempo.",
	"opcoes": ["Fazer uma lista e atacar por ordem", "Focar nas que valem mais nota", "Entrar em colapso"],
	"efeitos": [{"desempenho": 7}, {"desempenho": 4}, {"desempenho": -8, "estresse": 6}]},

	{"texto": "Rolou um hackathon de 24h organizado pela faculdade.",
	"opcoes": ["Participar com tudo", "Ir só pra ver como é", "Não ir, precisa estudar"],
	"efeitos": [{"desempenho": 8, "estresse": 5}, {"desempenho": 3}, {"desempenho": 1}]},

	{"texto": "Você perdeu a data de uma prova que não estava no sistema.",
	"opcoes": ["Ir falar com o professor hoje", "Pedir segunda chamada", "Aceitar o zero"],
	"efeitos": [{"desempenho": 4}, {"desempenho": 2}, {"desempenho": -7}]},

	{"texto": "__FAMILIAR__ perguntou quando você vai terminar o curso.",
	"opcoes": ["Explicar que está no prazo", "Prometer se esforçar mais", "Desligar e não responder"],
	"efeitos": [{"estresse": -1}, {"desempenho": 3}, {"estresse": 5}]},

	{"texto": "Você ficou gripado na semana das provas.",
	"opcoes": ["Descansar e pedir segunda chamada", "Ir gripado mesmo", "Estudar deitado e torcer"],
	"efeitos": [{"estresse": -3}, {"desempenho": 2, "estresse": 5}, {"desempenho": -2, "estresse": 4}],
	"tag": "descanso"},

	{"texto": "Apareceu uma vaga de estágio dos sonhos. Processo seletivo em 3 dias.",
	"opcoes": ["Montar portfólio e se candidatar", "Se candidatar sem preparar", "Deixar pra próxima"],
	"efeitos": [{"desempenho": 5, "dinheiro": 40}, {"dinheiro": 20}, {"estresse": -2}]},

	{"texto": "Você programou a noite toda e o código funciona. São 4h da manhã.",
	"opcoes": ["Dormir agora", "Continuar melhorando", "Dormir 1h e ir pra aula"],
	"efeitos": [{"estresse": -3}, {"desempenho": 4, "estresse": 5}, {"estresse": 7}],
	"tag": "descanso"},

	{"texto": "Tem um bug no seu código que você não acha faz 3 horas.",
	"opcoes": ["Continuar procurando", "Pedir ajuda a __AMIGO2__", "Comentar o trecho e mandar assim"],
	"efeitos": [{"desempenho": 6, "estresse": 4}, {"desempenho": 4}, {"desempenho": -4}],
	"tag": "amigo2"}
]

var eventos_sem5_6 = [
	{"texto": "Você está sem vontade de abrir o computador faz uma semana.",
	"opcoes": ["Forçar uma rotina pequena", "Tirar um dia de folga de verdade", "Sumir de tudo"],
	"efeitos": [{"desempenho": 4}, {"estresse": -4}, {"desempenho": -8}],
	"tag": "descanso"},

	{"texto": "__CHEFE__ pediu pra você ficar até mais tarde. Tem prova amanhã.",
	"opcoes": ["Ficar e estudar depois", "Negociar sair no horário", "Sair sem avisar"],
	"efeitos": [{"dinheiro": 30, "estresse": 5}, {"dinheiro": 20}, {"estresse": 6}],
	"tag": "so_trabalhador"},

	{"texto": "Sua apresentação travou na frente de __PROF2__ e da turma inteira.",
	"opcoes": ["Resolver na hora com calma", "Improvisar sem slides", "Pedir pra apresentar depois"],
	"efeitos": [{"desempenho": 5}, {"desempenho": 2}, {"desempenho": -5, "estresse": 4}],
	"tag": "elogio_prof2"},

	{"texto": "__AMIGO1__ e __AMIGO2__ marcaram uma maratona de estudos no sábado.",
	"opcoes": ["Ir com tudo", "Ir por algumas horas", "Ficar em casa sozinho"],
	"efeitos": [{"desempenho": 8}, {"desempenho": 4}, {"desempenho": -2}],
	"tag": "dupla"},

	{"texto": "Rola uma treta séria no grupo do trabalho. __AMIGO2__ está no meio.",
	"opcoes": ["Tentar resolver a situação", "Ficar neutro", "Tomar partido de __AMIGO2__"],
	"efeitos": [{"desempenho": 4}, {"estresse": 2}, {"estresse": 4}]},

	{"texto": "Você tem trabalho pra 3 matérias diferentes pra entregar na sexta.",
	"opcoes": ["Montar tudo com calma", "Pedir ajuda a __AMIGO1__", "Entregar incompleto"],
	"efeitos": [{"desempenho": 8, "estresse": 6}, {"desempenho": 5}, {"desempenho": -7}],
	"tag": "amigo1"},

	{"texto": "A empresa do estágio pediu mais horas. Bom dinheiro, mas pesado.",
	"opcoes": ["Aceitar", "Negociar parcialmente", "Recusar"],
	"efeitos": [{"dinheiro": 50, "estresse": 7}, {"dinheiro": 25, "estresse": 3}, {"estresse": -1}],
	"tag": "so_trabalhador"},

	{"texto": "Você está dormindo mal há semanas. Ansiedade batendo forte.",
	"opcoes": ["Procurar apoio psicológico na faculdade", "Tentar resolver sozinho", "Ignorar e seguir"],
	"efeitos": [{"estresse": -8}, {"estresse": 3}, {"estresse": 7}],
	"tag": "descanso"},

	{"texto": "Um amigo te ofereceu um freela de app mobile. Você nunca fez antes.",
	"opcoes": ["Aceitar o desafio", "Recusar, muito arriscado", "Aceitar mas pedir ajuda a __AMIGO2__"],
	"efeitos": [{"dinheiro": 60, "desempenho": 5}, {"dinheiro": 10}, {"dinheiro": 40, "desempenho": 3}],
	"tag": "freelance"},

	{"texto": "__PROF2__ passou um projeto enorme com prazo de 2 semanas.",
	"opcoes": ["Começar no mesmo dia", "Deixar pra semana que vem", "Ignorar até a última hora"],
	"efeitos": [{"desempenho": 9}, {"desempenho": 4}, {"desempenho": -10}]},

	{"texto": "Você percebeu que pode reprovar em duas matérias ao mesmo tempo.",
	"opcoes": ["Focar nas duas com tudo", "Salvar só a mais fácil", "Aceitar e refazer no próximo semestre"],
	"efeitos": [{"desempenho": 10, "estresse": 8}, {"desempenho": 5}, {"desempenho": -8}]},

	{"texto": "__FAMILIAR__ ligou dizendo que está com saudade e quer que você visite.",
	"opcoes": ["Ir no fim de semana", "Prometer ir em breve", "Dizer que não tem tempo"],
	"efeitos": [{"estresse": -5}, {"estresse": -2}, {"estresse": 4}]},

	{"texto": "Seu grupo de trabalho está travado. Ninguém faz nada.",
	"opcoes": ["Assumir e liderar", "Fazer sua parte e ignorar o resto", "Reclamar com o professor"],
	"efeitos": [{"desempenho": 7, "estresse": 4}, {"desempenho": 3}, {"estresse": 5}]},

	{"texto": "Você recebeu uma crítica pesada de __PROF1__ na frente da turma.",
	"opcoes": ["Usar como motivação pra melhorar", "Ignorar e seguir em frente", "Ficar arrasado"],
	"efeitos": [{"desempenho": 6}, {"desempenho": 1}, {"desempenho": -5, "estresse": 6}]},

	{"texto": "Rolou uma oportunidade de palestrar num evento da faculdade.",
	"opcoes": ["Aceitar e se preparar", "Aceitar sem preparar", "Recusar, muita pressão"],
	"efeitos": [{"desempenho": 7}, {"desempenho": 2, "estresse": 5}, {"estresse": -2}]}
]

var eventos_finais = [
	{"texto": "TCC. __PROF1__ é seu orientador e já pediu a primeira versão do tema.",
	"opcoes": ["Mandar um tema bem pensado", "Mandar qualquer coisa pra não atrasar", "Adiar a reunião"],
	"efeitos": [{"desempenho": 12, "estresse": 6}, {"desempenho": 5}, {"desempenho": -10}],
	"tag": "elogio_prof1"},

	{"texto": "Todo mundo na turma parece saber o que vai fazer da vida. Você não.",
	"opcoes": ["Focar no que você gosta na área", "Perguntar conselho a __PROF2__", "Entrar em crise existencial"],
	"efeitos": [{"desempenho": 8}, {"desempenho": 5}, {"estresse": 8, "desempenho": -5}]},

	{"texto": "Você começou a ter crises de ansiedade antes das provas.",
	"opcoes": ["Buscar ajuda no serviço de apoio da faculdade", "Ignorar e empurrar", "Tomar energético e continuar"],
	"efeitos": [{"estresse": -8}, {"estresse": 6}, {"estresse": 12}],
	"tag": "descanso"},

	{"texto": "O orientador __PROF2__ reprovou seu capítulo e pediu reescrita total.",
	"opcoes": ["Reescrever com calma e cuidado", "Reescrever rápido e mal", "Entrar em colapso e sumir"],
	"efeitos": [{"desempenho": 10}, {"desempenho": 5}, {"desempenho": -15}]},

	{"texto": "Você está acordando às 5h todos os dias pra trabalhar no TCC.",
	"opcoes": ["Manter a rotina com cuidado", "Forçar mais ainda", "Largar tudo por um dia"],
	"efeitos": [{"desempenho": 6, "estresse": -2}, {"desempenho": 4, "estresse": 8}, {"estresse": -5}],
	"tag": "descanso"},

	{"texto": "Falta uma semana pra defesa do TCC. Você está pronto?",
	"opcoes": ["Ensaiar todos os dias", "Confiar no que já sabe", "Tentar reescrever tudo de novo"],
	"efeitos": [{"desempenho": 12}, {"desempenho": 6}, {"desempenho": -5, "estresse": 10}]},

	{"texto": "__CHEFE__ ofereceu emprego CLT pra começar antes de você se formar.",
	"opcoes": ["Aceitar e equilibrar os dois", "Negociar pra começar depois da formatura", "Recusar"],
	"efeitos": [{"dinheiro": 100, "estresse": 8}, {"dinheiro": 60}, {"dinheiro": 0}],
	"tag": "so_trabalhador"},

	{"texto": "__FAMILIAR__ pediu pra você explicar o que é seu TCC. Você travou.",
	"opcoes": ["Explicar do jeito mais simples possível", "Rir e mudar de assunto", "Prometer explicar depois"],
	"efeitos": [{"desempenho": 5}, {"estresse": -2}, {"estresse": 3}]},

	{"texto": "__AMIGO1__ e __AMIGO2__ vão fazer a defesa na mesma semana que você.",
	"opcoes": ["Fazer um grupo de apoio entre os três", "Focar só no seu", "Ajudar os dois e esquecer do seu"],
	"efeitos": [{"desempenho": 10, "estresse": -3}, {"desempenho": 6}, {"desempenho": -5}],
	"tag": "dupla"},

	{"texto": "É o último dia de aula antes da defesa. Como você está?",
	"opcoes": ["Confiante. Dei o melhor que pude.", "Nervoso mas pronto.", "Apavorado. Não estou pronto."],
	"efeitos": [{"desempenho": 15, "estresse": -5}, {"desempenho": 8}, {"desempenho": -10, "estresse": 10}]},

	{"texto": "Você não dormiu nada na véspera da defesa de TCC.",
	"opcoes": ["Tomar café e focar", "Dormir 2h e ir", "Ligar adoecido e remarcar"],
	"efeitos": [{"desempenho": 5, "estresse": 8}, {"desempenho": 3, "estresse": 4}, {"desempenho": -5}]},

	{"texto": "Na defesa, a banca fez uma pergunta que você não sabia responder.",
	"opcoes": ["Ser honesto e argumentar o que sabe", "Inventar uma resposta", "Travar completamente"],
	"efeitos": [{"desempenho": 8}, {"desempenho": 2}, {"desempenho": -8, "estresse": 10}]},

	{"texto": "Você recebeu uma proposta de emprego antes mesmo de se formar.",
	"opcoes": ["Aceitar e equilibrar com o TCC", "Negociar pra depois da formatura", "Recusar pra focar no TCC"],
	"efeitos": [{"dinheiro": 80, "estresse": 6}, {"dinheiro": 50}, {"desempenho": 5}]},

	{"texto": "Último semestre. Você olha pra trás e vê quanto cresceu.",
	"opcoes": ["Terminar com tudo", "Terminar com cuidado e equilíbrio", "Só quero que acabe logo"],
	"efeitos": [{"desempenho": 10, "estresse": 5}, {"desempenho": 7}, {"desempenho": 3, "estresse": -3}]}
]

# =====================================================
# INÍCIO
# =====================================================

func aplicar_estilo_botoes():
	for botao in [$CenterContainer/MainVBox/Choice1,
				  $CenterContainer/MainVBox/Choice2,
				  $CenterContainer/MainVBox/Choice3,
				  $CenterContainer/MainVBox/QBtn1,
				  $CenterContainer/MainVBox/QBtn2,
				  $CenterContainer/MainVBox/QBtn3]:
		var style = StyleBoxFlat.new()
		style.bg_color = Color(0.15, 0.15, 0.15, 0.65)
		style.border_color = Color(1, 1, 1, 1)
		style.border_width_top = 2
		style.border_width_bottom = 2
		style.border_width_left = 2
		style.border_width_right = 2
		style.corner_radius_top_left = 10
		style.corner_radius_top_right = 10
		style.corner_radius_bottom_left = 10
		style.corner_radius_bottom_right = 10
		botao.add_theme_stylebox_override("normal", style)
		var hover = style.duplicate()
		hover.bg_color = Color(0.25, 0.25, 0.25, 0.75)
		botao.add_theme_stylebox_override("hover", hover)
		botao.add_theme_color_override("font_color", Color(1, 1, 1, 1))
		botao.add_theme_font_size_override("font_size", 18)

func aplicar_fonte():
	var fonte = load("res://PlayfairDisplay-Black.ttf")
	if fonte == null:
		return
	$CenterContainer/MainVBox/ScrollContainer/EventText.add_theme_font_override("font", fonte)
	$CenterContainer/MainVBox/ScrollContainer/EventText.add_theme_font_size_override("font_size", 18)
	$CenterContainer/MainVBox/ScrollContainer/EventText.add_theme_color_override("font_color", Color(1, 1, 1, 1))
	for botao in [$CenterContainer/MainVBox/Choice1,
				  $CenterContainer/MainVBox/Choice2,
				  $CenterContainer/MainVBox/Choice3,
				  $CenterContainer/MainVBox/QBtn1,
				  $CenterContainer/MainVBox/QBtn2,
				  $CenterContainer/MainVBox/QBtn3]:
		botao.add_theme_font_override("font", fonte)
	for label in [$StatusBar/DesempenhoLabel,
				  $StatusBar/EstresseLabel,
				  $StatusBar/DinheiroLabel]:
		label.add_theme_font_override("font", fonte)
		label.add_theme_font_size_override("font_size", 16)

func _ready():
	$CenterContainer/MainVBox/Choice2.hide()
	$CenterContainer/MainVBox/Choice3.hide()
	$CenterContainer/MainVBox/ScrollContainer.custom_minimum_size = Vector2(0, 300)
	$CenterContainer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	$TextureRect.modulate = Color(0.3, 0.3, 0.3, 1.0)
	$TextureRect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	randomize()
	$StatusBar.hide()
	mostrar_texto_animado(
		"⚠️ Aviso importante\n\n" +
		"DevLife é uma simulação!\n\n" +
		"Muitas situações aqui são inspiradas\n" +
		"na vida universitária real, mas o jogo\n" +
		"simplifica e exagera pra ser divertido.\n\n" +
		"Nem tudo que acontece aqui\n" +
		"acontece na vida real da mesma forma.\n\n" +
		"O objetivo é entreter e dar uma\n" +
		"pitada de atenção sobre os desafios\n" +
		"da graduação. 🎓\n\n" +
		"Divirta-se!"
	)
	$CenterContainer/MainVBox/Choice1.text = "Entendi, vamos jogar!"
	$CenterContainer/MainVBox/NameInput.hide()
	aplicar_estilo_botoes()
	aplicar_fonte()

# =====================================================
# 🎬 ANIMAÇÕES
# =====================================================

# Tela treme — usado no game over
func animar_shake():
	var pos_original = $CenterContainer.position
	var tween = create_tween()
	tween.tween_property($CenterContainer, "position", pos_original + Vector2(10, 0), 0.05)
	tween.tween_property($CenterContainer, "position", pos_original + Vector2(-10, 0), 0.05)
	tween.tween_property($CenterContainer, "position", pos_original + Vector2(8, 0), 0.05)
	tween.tween_property($CenterContainer, "position", pos_original + Vector2(-8, 0), 0.05)
	tween.tween_property($CenterContainer, "position", pos_original + Vector2(4, 0), 0.04)
	tween.tween_property($CenterContainer, "position", pos_original, 0.04)

# Fade entre semestres — escurece e clareia
func animar_fade(callback: Callable):
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.3)
	tween.tween_callback(callback)
	tween.tween_property(self, "modulate:a", 1.0, 0.3)

# Botão pisca ao clicar
func animar_botao(botao: Button):
	var tween = create_tween()
	tween.tween_property(botao, "modulate:a", 0.3, 0.08)
	tween.tween_property(botao, "modulate:a", 1.0, 0.08)
	tween.tween_property(botao, "modulate:a", 0.3, 0.08)
	tween.tween_property(botao, "modulate:a", 1.0, 0.08)

# =====================================================
# INPUT — Enter pula animação ou dispara botão único
# =====================================================

func _input(event):
	if not (event is InputEventKey and event.pressed and event.keycode == KEY_ENTER):
		return

	if jogo_encerrado:
		return

	if not $Timer.is_stopped():
		$Timer.stop()
		texto_atual = texto_completo
		$CenterContainer/MainVBox/ScrollContainer/EventText.text = texto_atual
		_mostrar_botoes_apos_texto()
		return

	if $CenterContainer/MainVBox/NameInput.visible:
		_on_Choice_1_pressed()
		return

	if $CenterContainer/MainVBox/Choice1.visible and not $CenterContainer/MainVBox/Choice2.is_visible_in_tree() and not $CenterContainer/MainVBox/Choice3.is_visible_in_tree():
		_on_Choice_1_pressed()

# =====================================================
# PERSONAGENS
# =====================================================

func preencher_personagens(texto: String) -> String:
	texto = texto.replace("__AMIGO1__", amigo1_nome if amigo1_nome != "" else "seu amigo")
	texto = texto.replace("__AMIGO2__", amigo2_nome if amigo2_nome != "" else "seu amigo")
	texto = texto.replace("__PROF1__", prof1_nome if prof1_nome != "" else "o professor")
	texto = texto.replace("__PROF2__", prof2_nome if prof2_nome != "" else "o professor")
	texto = texto.replace("__CHEFE__", chefe_nome if chefe_nome != "" else "seu chefe")
	texto = texto.replace("__FAMILIAR__", familiar_nome if familiar_nome != "" else "sua família")
	return texto

# =====================================================
# BÔNUS DE PERSONALIDADE
# =====================================================

func aplicar_bonus_personalidade(efeito: Dictionary, indice: int) -> Dictionary:
	var e = efeito.duplicate()

	if "tag" in evento_atual and evento_atual["tag"] == "amigo1" and indice == 0:
		if amigo1_tipo == "estudioso":
			e["desempenho"] = e.get("desempenho", 0) + 2
		elif amigo1_tipo == "bagunceiro":
			e["estresse"] = e.get("estresse", 0) - 3

	if "tag" in evento_atual and evento_atual["tag"] == "amigo2" and indice == 0:
		if amigo2_tipo == "estudioso":
			e["desempenho"] = e.get("desempenho", 0) + 2
		elif amigo2_tipo == "bagunceiro":
			e["estresse"] = e.get("estresse", 0) - 3

	if "tag" in evento_atual and (evento_atual["tag"] == "elogio_prof1" or evento_atual["tag"] == "elogio_prof2"):
		var tipo = prof1_tipo if evento_atual["tag"] == "elogio_prof1" else prof2_tipo
		if tipo == "exigente":
			if indice == 0:
				e["desempenho"] = e.get("desempenho", 0) + 3
			elif indice == 2:
				e["desempenho"] = e.get("desempenho", 0) - 3
		elif tipo == "inspirador":
			if indice == 0:
				e["desempenho"] = e.get("desempenho", 0) + 2
				e["estresse"] = e.get("estresse", 0) - 2

	if "tag" in evento_atual and evento_atual["tag"] == "estagio":
		if chefe_tipo == "parceiro" and indice == 0:
			e["estresse"] = e.get("estresse", 0) - 3
		elif chefe_tipo == "ausente" and indice == 0:
			e["dinheiro"] = e.get("dinheiro", 0) - 10

	if perfil_pressao == "ansioso":
		if e.get("estresse", 0) > 0:
			e["estresse"] = e.get("estresse", 0) + 2
	elif perfil_pressao == "focado":
		if e.get("estresse", 0) > 0:
			e["estresse"] = e.get("estresse", 0) - 1
	elif perfil_pressao == "indiferente":
		if e.get("estresse", 0) > 0:
			e["estresse"] = e.get("estresse", 0) - 2
		if e.get("desempenho", 0) > 0:
			e["desempenho"] = e.get("desempenho", 0) - 1

	if trabalha_estudando and "tag" in evento_atual and evento_atual["tag"] == "estagio":
		e["dinheiro"] = e.get("dinheiro", 0) + 10

	return e

# =====================================================
# UI
# =====================================================

func atualizar_ui():
	desempenho = clamp(desempenho, 0, 100)
	estresse = clamp(estresse, 0, 100)
	dinheiro = clamp(dinheiro, 0, 999)

	var barras_des = _gerar_barra(desempenho, 100)
	var barras_est = _gerar_barra(estresse, 100)

	var label_des = "🎓 Desempenho  " + barras_des + "  " + str(desempenho) + "%"
	var label_est = "😵 Estresse      " + barras_est + "  " + str(estresse) + "%"
	var label_din = "💰 Dinheiro      " + str(dinheiro)

	if desempenho <= 20 and primeiro_evento_mostrado:
		label_des = "⚠️ Desempenho  " + barras_des + "  " + str(desempenho) + "% [CRÍTICO!]"
	if estresse >= 80:
		label_est = "🚨 Estresse      " + barras_est + "  " + str(estresse) + "% [PERIGO!]"
	if dinheiro <= 60 and primeiro_evento_mostrado:
		label_din = "⚠️ Dinheiro      " + str(dinheiro) + " [BAIXO!]"

	$StatusBar/DesempenhoLabel.text = label_des
	$StatusBar/EstresseLabel.text = label_est
	$StatusBar/DinheiroLabel.text = label_din

func mostrar_status():
	$StatusBar.show()
	$StatusBar/DesempenhoLabel.add_theme_color_override("font_color", Color(0.2, 1.0, 0.4))
	$StatusBar/EstresseLabel.add_theme_color_override("font_color", Color(1.0, 0.3, 0.2))
	$StatusBar/DinheiroLabel.add_theme_color_override("font_color", Color(1.0, 0.85, 0.2))

func _gerar_barra(valor: int, maximo: int) -> String:
	var total = 10
	var preenchido = int((float(valor) / maximo) * total)
	var barra = ""
	for i in range(total):
		if i < preenchido:
			barra += "█"
		else:
			barra += "░"
	return barra

func gerar_aviso_critico(incluir_dinheiro: bool = false) -> String:
	var avisos = []
	if estresse >= 80:
		avisos.append("🚨 Estresse perigoso! Você está perto do burnout.")
	if desempenho <= 20 and primeiro_evento_mostrado:
		avisos.append("⚠️ Desempenho crítico! Risco de reprovação.")
	if incluir_dinheiro and dinheiro <= 60:
		avisos.append("⚠️ Dinheiro baixo! Próxima mensalidade pode ser fatal.")
	if avisos.size() > 0:
		return "\n\n" + "\n".join(avisos) + "\n\n"
	return ""

# =====================================================
# CONQUISTAS
# =====================================================

func verificar_conquistas():
	if estresse < 20 and not "sem_stress" in conquistas_desbloqueadas:
		desbloquear_conquista("sem_stress")
	if dinheiro >= 300 and not "rico" in conquistas_desbloqueadas:
		desbloquear_conquista("rico")
	if desempenho >= 90 and not "nota_maxima" in conquistas_desbloqueadas:
		desbloquear_conquista("nota_maxima")
	if semestre >= 5 and desempenho < 30 and not "sobrevivente" in conquistas_desbloqueadas:
		desbloquear_conquista("sobrevivente")
	if estagio_no_semestre and freelance_no_semestre and not "workaholic" in conquistas_desbloqueadas:
		desbloquear_conquista("workaholic")
	if vezes_descansou_seguidas >= 3 and not "dorminhoco" in conquistas_desbloqueadas:
		desbloquear_conquista("dorminhoco")
	if desempenho_esteve_baixo and desempenho >= 50 and not "determinado" in conquistas_desbloqueadas:
		desbloquear_conquista("determinado")
	if estudou_amigo1_semestre and estudou_amigo2_semestre and not "dupla_dinamica" in conquistas_desbloqueadas:
		desbloquear_conquista("dupla_dinamica")
	if elogio_prof1 and elogio_prof2 and not "professor_favorito" in conquistas_desbloqueadas:
		desbloquear_conquista("professor_favorito")
	if trabalha_estudando and semestre >= 8 and not "trabalhador" in conquistas_desbloqueadas:
		desbloquear_conquista("trabalhador")

func desbloquear_conquista(id: String):
	conquistas_desbloqueadas.append(id)
	for c in lista_conquistas:
		if c["id"] == id:
			conquistas.append("  " + c["nome"] + "\n   " + c["desc"])
			break

func montar_conquistas_texto() -> String:
	if conquistas.size() == 0:
		return "Nenhuma conquista desbloqueada."
	return "\n\n".join(conquistas)

# =====================================================
# SAVE / LOAD SEMESTRE
# =====================================================

func salvar_inicio_semestre():
	save_desempenho = desempenho
	save_estresse = estresse
	save_dinheiro = dinheiro
	save_semestre = semestre
	save_eventos_usados = eventos_usados.duplicate()
	save_conquistas = conquistas.duplicate()
	save_conquistas_desbloqueadas = conquistas_desbloqueadas.duplicate()

func continuar_de_onde_parou():
	desempenho = save_desempenho
	estresse = save_estresse
	dinheiro = save_dinheiro
	semestre = save_semestre
	eventos_usados = save_eventos_usados.duplicate()
	conquistas = save_conquistas.duplicate()
	conquistas_desbloqueadas = save_conquistas_desbloqueadas.duplicate()
	eventos_no_semestre = 0
	estagio_no_semestre = false
	freelance_no_semestre = false
	estudou_amigo1_semestre = false
	estudou_amigo2_semestre = false
	em_fim_de_semestre = false
	jogo_encerrado = false
	atualizar_ui()
	mostrar_evento()

func comecar_do_zero_mesmos_personagens():
	desempenho = 0
	estresse = 0
	dinheiro = 100 if trabalha_estudando else 0
	semestre = 1
	eventos_no_semestre = 0
	eventos_usados = []
	conquistas = []
	conquistas_desbloqueadas = []
	vezes_descansou_seguidas = 0
	estagio_no_semestre = false
	freelance_no_semestre = false
	desempenho_esteve_baixo = false
	estudou_amigo1_semestre = false
	estudou_amigo2_semestre = false
	elogio_prof1 = false
	elogio_prof2 = false
	primeiro_evento_mostrado = false
	em_fim_de_semestre = false
	jogo_encerrado = false
	inicio_jogo = false
	atualizar_ui()
	mostrar_status()
	mostrar_texto_animado(
		"🔄 Recomeço\n\n" +
		"Tudo zerado, " + nome_jogador + ".\n\n" +
		"Mesmos amigos, mesmos professores.\n" +
		"Mas dessa vez você sabe o que te espera.\n\n" +
		"Use esse conhecimento a seu favor. 💪\n\n" +
		"Boa sorte!"
	)
	$CenterContainer/MainVBox/Choice1.text = "Começar"
	$CenterContainer/MainVBox/Choice1.show()
	$CenterContainer/MainVBox/Choice2.hide()
	$CenterContainer/MainVBox/Choice3.hide()

# =====================================================
# GAME OVER
# =====================================================

func verificar_game_over() -> bool:
	if estresse >= 100:
		animar_shake()
		encerrar_jogo(
			"😵 BURNOUT TOTAL\n\n" +
			nome_jogador + " não aguentou a pressão.\n\n" +
			"O estresse foi grande demais.\n" +
			"Você precisou abandonar a faculdade\n" +
			"para cuidar da sua saúde.\n\n" +
			"Resultado final:\n" +
			"Desempenho: " + str(desempenho) + "\n" +
			"Dinheiro: " + str(dinheiro) + "\n" +
			"Semestre: " + str(semestre) + "\n\n" +
			"Conquistas:\n" + montar_conquistas_texto() + "\n\n" +
			"Às vezes descansar é o ato mais corajoso.",
			true
		)
		return true

	if desempenho <= 0 and primeiro_evento_mostrado:
		animar_shake()
		encerrar_jogo(
			"📉 REPROVADO\n\n" +
			nome_jogador + " não conseguiu manter o desempenho.\n\n" +
			"As reprovações se acumularam\n" +
			"e a faculdade cancelou sua matrícula.\n\n" +
			"Resultado final:\n" +
			"Estresse: " + str(estresse) + "\n" +
			"Dinheiro: " + str(dinheiro) + "\n" +
			"Semestre: " + str(semestre) + "\n\n" +
			"Conquistas:\n" + montar_conquistas_texto() + "\n\n" +
			"Cada tentativa ensina algo.",
			true
		)
		return true

	if dinheiro < 0:
		animar_shake()
		encerrar_jogo(
			"💸 SEM DINHEIRO\n\n" +
			nome_jogador + " ficou sem recursos.\n\n" +
			"Sem pagar as mensalidades,\n" +
			"você precisou trancar.\n\n" +
			"Resultado final:\n" +
			"Desempenho: " + str(desempenho) + "\n" +
			"Estresse: " + str(estresse) + "\n" +
			"Semestre: " + str(semestre) + "\n\n" +
			"Conquistas:\n" + montar_conquistas_texto() + "\n\n" +
			"O financeiro é parte da jornada.",
			true
		)
		return true

	return false

func encerrar_jogo(mensagem: String, pode_continuar: bool = false):
	jogo_encerrado = true
	mostrar_texto_animado(mensagem)
	$CenterContainer/MainVBox/Choice1.hide()
	$CenterContainer/MainVBox/Choice2.hide()
	$CenterContainer/MainVBox/Choice3.hide()
	if pode_continuar:
		$CenterContainer/MainVBox/Choice1.text = "🔁 Continuar de onde parou"
		$CenterContainer/MainVBox/Choice2.text = "🔄 Começar do zero"
		$CenterContainer/MainVBox/Choice3.text = "🚪 Sair"
	else:
		$CenterContainer/MainVBox/Choice1.text = "🔄 Jogar Novamente"
		$CenterContainer/MainVBox/Choice2.text = "🚪 Sair"

func _reiniciar_abertura():
	get_tree().change_scene_to_file("res://Abertura.tscn")

# =====================================================
# FORMATURA
# =====================================================

func mostrar_formatura():
	if estresse >= 80 and not "formado_stress" in conquistas_desbloqueadas:
		desbloquear_conquista("formado_stress")
	if dinheiro >= 300 and not "formado_rico" in conquistas_desbloqueadas:
		desbloquear_conquista("formado_rico")
	if desempenho >= 80 and estresse < 40 and not "perfeito" in conquistas_desbloqueadas:
		desbloquear_conquista("perfeito")

	var titulo = ""
	var descricao = ""
	if desempenho >= 80:
		titulo = "🏆 FORMATURA COM LOUVOR"
		descricao = "Você se destacou em tudo.\nSeu histórico impressiona qualquer recrutador."
	elif desempenho >= 60:
		titulo = "🎓 FORMATURA SÓLIDA"
		descricao = "Você equilibrou bem os desafios.\nUm profissional completo está saindo daqui."
	elif desempenho >= 40:
		titulo = "📜 FORMATURA SUFICIENTE"
		descricao = "Não foi fácil, mas você chegou lá.\nO diploma é seu — e ninguém tira isso."
	else:
		titulo = "😤 FORMATURA NA RAÇA"
		descricao = "Por pouco, mas você conseguiu.\nAlgumas batalhas se vencem no limite mesmo."

	var bonus_dinheiro = ""
	if dinheiro >= 200:
		bonus_dinheiro = "\nSaiu com uma boa reserva financeira!"
	elif dinheiro >= 100:
		bonus_dinheiro = "\nSaiu estável financeiramente."
	else:
		bonus_dinheiro = "\nSaiu no zero a zero, mas saiu formado!"

	jogo_encerrado = true

	var texto_final = (
		"🎉🎊🏆🎓✨🎉🎊🏆🎓✨\n\n" +
		titulo + "\n\n" +
		descricao + "\n\n" +
		"Resultado final:\n" +
		"Desempenho: " + str(desempenho) + "\n" +
		"Estresse: " + str(estresse) + "\n" +
		"Dinheiro: " + str(dinheiro) +
		bonus_dinheiro + "\n\n" +
		"Conquistas:\n" + montar_conquistas_texto() + "\n\n" +
		"Parabéns, " + nome_jogador + "!\n" +
		"Você completou sua jornada no DevLife. 🎉"
	)
	mostrar_texto_animado(texto_final)
	$CenterContainer/MainVBox/Choice1.hide()
	$CenterContainer/MainVBox/Choice2.hide()
	$CenterContainer/MainVBox/Choice3.hide()
	$CenterContainer/MainVBox/Choice1.text = "🔄 Jogar Novamente"
	$CenterContainer/MainVBox/Choice2.text = "🚪 Sair"

# =====================================================
# EVENTOS
# =====================================================

func mostrar_evento():
	if jogo_encerrado:
		return

	if eventos_no_semestre == 0:
		salvar_inicio_semestre()

	if eventos_no_semestre >= max_eventos_semestre:
		fechar_semestre()
		return

	eventos_no_semestre += 1

	if semestre == 1 and not primeiro_evento_mostrado:
		primeiro_evento_mostrado = true
		evento_atual = evento_primeiro
		var texto = preencher_personagens("📅 Semestre 1\n\n" + evento_primeiro["texto"] + "\n\n💭 O que você vai fazer?")
		mostrar_texto_animado(texto + gerar_aviso_critico())
		$CenterContainer/MainVBox/Choice1.text = evento_primeiro["opcoes"][0]
		$CenterContainer/MainVBox/Choice2.text = evento_primeiro["opcoes"][1]
		$CenterContainer/MainVBox/Choice3.text = evento_primeiro["opcoes"][2]
		$CenterContainer/MainVBox/Choice2.show()
		$CenterContainer/MainVBox/Choice3.show()
		return

	var lista_eventos
	if semestre == 1:
		lista_eventos = eventos_sem1
	elif semestre == 2:
		lista_eventos = eventos_sem2
	elif semestre <= 4:
		lista_eventos = eventos_sem3_4
	elif semestre <= 6:
		lista_eventos = eventos_sem5_6
	else:
		lista_eventos = eventos_finais

	var evento
	var tentativas = 0
	while tentativas < 20:
		evento = lista_eventos[randi() % lista_eventos.size()]
		var tag = evento.get("tag", "")
		if tag == "amigo1" and amigo1_nome == "":
			tentativas += 1
			continue
		if tag == "amigo2" and amigo2_nome == "":
			tentativas += 1
			continue
		if tag == "dupla" and (amigo1_nome == "" or amigo2_nome == ""):
			tentativas += 1
			continue
		if tag == "so_trabalhador" and not trabalha_estudando:
			tentativas += 1
			continue
		if evento not in eventos_usados:
			eventos_usados.append(evento)
			break
		tentativas += 1

	evento_atual = evento
	var texto = preencher_personagens(
		"📅 Semestre " + str(semestre) + "\n\n" +
		evento["texto"] + "\n\n💭 O que você vai fazer?"
	)
	mostrar_texto_animado(texto + gerar_aviso_critico())

	$CenterContainer/MainVBox/Choice1.text = preencher_personagens(evento["opcoes"][0])
	$CenterContainer/MainVBox/Choice2.text = preencher_personagens(evento["opcoes"][1])
	$CenterContainer/MainVBox/Choice3.text = preencher_personagens(evento["opcoes"][2])
	$CenterContainer/MainVBox/Choice2.show()
	$CenterContainer/MainVBox/Choice3.show()

# =====================================================
# EFEITOS
# =====================================================

func aplicar_efeito(efeito_base, indice_escolha: int):
	if jogo_encerrado:
		return

	var efeito = aplicar_bonus_personalidade(efeito_base, indice_escolha)

	if "desempenho" in efeito:
		desempenho += efeito["desempenho"]
	if "estresse" in efeito:
		estresse += efeito["estresse"]
	if "dinheiro" in efeito:
		dinheiro += efeito["dinheiro"]

	if desempenho <= 20 and primeiro_evento_mostrado:
		desempenho_esteve_baixo = true

	if "tag" in evento_atual:
		match evento_atual["tag"]:
			"estagio", "estagio_sem_chefe":
				if indice_escolha == 0:
					estagio_no_semestre = true
			"freelance":
				if indice_escolha == 0:
					freelance_no_semestre = true
			"descanso":
				if indice_escolha == 0:
					vezes_descansou_seguidas += 1
				else:
					vezes_descansou_seguidas = 0
			"amigo1":
				if indice_escolha == 0:
					estudou_amigo1_semestre = true
			"amigo2":
				if indice_escolha == 0:
					estudou_amigo2_semestre = true
			"dupla":
				if indice_escolha == 0:
					estudou_amigo1_semestre = true
					estudou_amigo2_semestre = true
			"elogio_prof1":
				if indice_escolha == 0:
					elogio_prof1 = true
			"elogio_prof2":
				if indice_escolha == 0:
					elogio_prof2 = true

	atualizar_ui()
	verificar_conquistas()

	if verificar_game_over():
		return

	mostrar_evento()

func mostrar_texto_animado(texto):
	texto_completo = texto
	texto_atual = ""
	index_letra = 0
	$Timer.start()

# =====================================================
# QUESTIONÁRIO
# =====================================================

func configurar_botoes_questionario(op1: String, op2: String, op3: String = ""):
	aguardando_botao_questionario = true
	$CenterContainer/MainVBox/NameInput.hide()
	$CenterContainer/MainVBox/Choice1.hide()
	$CenterContainer/MainVBox/Choice2.hide()
	$CenterContainer/MainVBox/Choice3.hide()
	$CenterContainer/MainVBox/QBtn1.text = op1
	$CenterContainer/MainVBox/QBtn1.show()
	$CenterContainer/MainVBox/QBtn2.text = op2
	$CenterContainer/MainVBox/QBtn2.show()
	if op3 != "":
		$CenterContainer/MainVBox/QBtn3.text = op3
		$CenterContainer/MainVBox/QBtn3.show()
	else:
		$CenterContainer/MainVBox/QBtn3.hide()

func esconder_botoes_questionario():
	$CenterContainer/MainVBox/QBtn1.hide()
	$CenterContainer/MainVBox/QBtn2.hide()
	$CenterContainer/MainVBox/QBtn3.hide()
	$CenterContainer/MainVBox/Choice1.show()

func _on_QBtn1_pressed():
	if not aguardando_botao_questionario:
		return
	esconder_botoes_questionario()
	avancar_questionario_botao(1)

func _on_QBtn2_pressed():
	if not aguardando_botao_questionario:
		return
	esconder_botoes_questionario()
	avancar_questionario_botao(2)

func _on_QBtn3_pressed():
	if not aguardando_botao_questionario:
		return
	esconder_botoes_questionario()
	avancar_questionario_botao(3)

func avancar_questionario_botao(escolha: int):
	aguardando_botao_questionario = false

	if etapa_inicio == 2:
		match escolha:
			1: perfil_pressao = "focado"
			2: perfil_pressao = "ansioso"
			3: perfil_pressao = "indiferente"
		etapa_inicio = 3
		mostrar_texto_animado("📋 Pergunta 2\n\nVocê trabalha enquanto estuda?\n\nIsso vai liberar eventos de estágio\ndesde os primeiros semestres. 💼")
		configurar_botoes_questionario("Sim, trabalho", "Não, só estudo")
		return

	if etapa_inicio == 3:
		trabalha_estudando = (escolha == 1)
		if not trabalha_estudando:
			etapa_inicio = 30
			mostrar_texto_animado("💰 Situação financeira\n\nComo sua família te apoia\nfinanceiramente durante o curso?")
			configurar_botoes_questionario("💝 Me dão mesada", "💸 Não recebo ajuda")
			return
		else:
			familia_ajuda = false
			dinheiro = 100
			etapa_inicio = 4
			$CenterContainer/MainVBox/NameInput.show()
			$CenterContainer/MainVBox/NameInput.text = ""
			$CenterContainer/MainVBox/NameInput.placeholder_text = "Nome do(a) amigo(a)..."
			$CenterContainer/MainVBox/Choice1.text = "Confirmar"
			mostrar_texto_animado("📋 Pergunta 3\n\nComo se chama seu melhor amigo\nou melhor amiga da faculdade? 👥")
			return

	if etapa_inicio == 30:
		familia_ajuda = (escolha == 1)
		dinheiro = 0
		etapa_inicio = 4
		$CenterContainer/MainVBox/NameInput.show()
		$CenterContainer/MainVBox/NameInput.text = ""
		$CenterContainer/MainVBox/NameInput.placeholder_text = "Nome do(a) amigo(a)..."
		$CenterContainer/MainVBox/Choice1.text = "Confirmar"
		if familia_ajuda:
			mostrar_texto_animado("💝 Que bom ter esse apoio!\n\nVocê receberá +40 de mesada\nno início de cada semestre. 🏠\n\nComo se chama seu melhor amigo\nou melhor amiga da faculdade? 👥")
		else:
			mostrar_texto_animado("💪 Vai se virar!\n\nSem mesada, você vai precisar\ncorrer atrás de freelas e estágios. 💼\n\nComo se chama seu melhor amigo\nou melhor amiga da faculdade? 👥")
		return

	if etapa_inicio == 5:
		match escolha:
			1: amigo1_tipo = "estudioso"
			2: amigo1_tipo = "engracado"
			3: amigo1_tipo = "bagunceiro"
		etapa_inicio = 6
		$CenterContainer/MainVBox/NameInput.show()
		$CenterContainer/MainVBox/NameInput.text = ""
		$CenterContainer/MainVBox/NameInput.placeholder_text = "Nome do(a) segundo(a) amigo(a)..."
		$CenterContainer/MainVBox/Choice1.text = "Confirmar"
		mostrar_texto_animado("📋 E o(a) segundo(a) amigo(a)?\nComo se chama? 👥")
		return

	if etapa_inicio == 7:
		match escolha:
			1: amigo2_tipo = "estudioso"
			2: amigo2_tipo = "engracado"
			3: amigo2_tipo = "bagunceiro"
		etapa_inicio = 8
		$CenterContainer/MainVBox/NameInput.show()
		$CenterContainer/MainVBox/NameInput.text = ""
		$CenterContainer/MainVBox/NameInput.placeholder_text = "Nome do(a) professor(a)..."
		$CenterContainer/MainVBox/Choice1.text = "Confirmar"
		mostrar_texto_animado("📋 Como se chama um professor\nmarcante da sua vida? 🍎")
		return

	if etapa_inicio == 9:
		match escolha:
			1: prof1_tipo = "tranquilo"
			2: prof1_tipo = "exigente"
			3: prof1_tipo = "inspirador"
		etapa_inicio = 10
		$CenterContainer/MainVBox/NameInput.show()
		$CenterContainer/MainVBox/NameInput.text = ""
		$CenterContainer/MainVBox/NameInput.placeholder_text = "Nome do(a) segundo(a) professor(a)..."
		$CenterContainer/MainVBox/Choice1.text = "Confirmar"
		mostrar_texto_animado("📋 E o(a) segundo(a) professor(a)?\nComo se chama? 🍎")
		return

	if etapa_inicio == 11:
		match escolha:
			1: prof2_tipo = "tranquilo"
			2: prof2_tipo = "exigente"
			3: prof2_tipo = "inspirador"
		if trabalha_estudando:
			etapa_inicio = 12
			$CenterContainer/MainVBox/NameInput.show()
			$CenterContainer/MainVBox/NameInput.text = ""
			$CenterContainer/MainVBox/NameInput.placeholder_text = "Nome do(a) chefe..."
			$CenterContainer/MainVBox/Choice1.text = "Confirmar"
			mostrar_texto_animado("📋 Quase lá! 😄\n\nComo se chama seu chefe ou supervisor? 💼")
		else:
			chefe_nome = "seu chefe"
			chefe_tipo = "ausente"
			etapa_inicio = 14
			$CenterContainer/MainVBox/NameInput.show()
			$CenterContainer/MainVBox/NameInput.text = ""
			$CenterContainer/MainVBox/NameInput.placeholder_text = "Ex: minha mãe, meu pai..."
			$CenterContainer/MainVBox/Choice1.text = "Confirmar"
			mostrar_texto_animado("📋 Última pergunta!\n\nQuem é o familiar mais presente\nna sua vida? ❤️")
		return

	if etapa_inicio == 13:
		match escolha:
			1: chefe_tipo = "parceiro"
			2: chefe_tipo = "exigente"
			3: chefe_tipo = "ausente"
		etapa_inicio = 14
		$CenterContainer/MainVBox/NameInput.show()
		$CenterContainer/MainVBox/NameInput.text = ""
		$CenterContainer/MainVBox/NameInput.placeholder_text = "Ex: minha mãe, meu pai..."
		$CenterContainer/MainVBox/Choice1.text = "Confirmar"
		mostrar_texto_animado("📋 Última pergunta!\n\nQuem é o familiar mais presente\nna sua vida? ❤️")
		return

	if etapa_inicio == 15:
		match escolha:
			1: familiar_tipo = "motivador"
			2: familiar_tipo = "cobrador"
			3: familiar_tipo = "tranquilo"
		etapa_inicio = 16
		$CenterContainer/MainVBox/Choice1.text = "Começar"
		var apoio_fin = ""
		if trabalha_estudando:
			apoio_fin = "Trabalha e se sustenta (+60/semestre)"
		elif familia_ajuda:
			apoio_fin = "Recebe mesada (+40/semestre)"
		else:
			apoio_fin = "Sem apoio financeiro familiar"
		mostrar_texto_animado(
			"✅ Tudo pronto!\n\n" +
			"👤 " + nome_jogador + "\n" +
			"🧠 Perfil: " + perfil_pressao + "\n" +
			"💰 " + apoio_fin + "\n\n" +
			"👥 Amigos:\n" +
			"  " + (amigo1_nome if amigo1_nome != "" else "nenhum") + "\n" +
			"  " + (amigo2_nome if amigo2_nome != "" else "nenhum") + "\n\n" +
			"🍎 Professores:\n" +
			"  " + prof1_nome + " (" + prof1_tipo + ")\n" +
			"  " + prof2_nome + " (" + prof2_tipo + ")\n\n" +
			("💼 Chefe: " + chefe_nome + "\n" if trabalha_estudando else "") +
			"❤️ Familiar: " + familiar_nome + "\n\n" +
			"Clique em Começar!"
		)
		return

# =====================================================
# BOTÕES PRINCIPAIS
# =====================================================

func _on_Choice_1_pressed():
	animar_botao($CenterContainer/MainVBox/Choice1)

	if jogo_encerrado:
		continuar_de_onde_parou()
		return

	if inicio_jogo:
		var input = $CenterContainer/MainVBox/NameInput.text.strip_edges()

		if etapa_inicio == 16:
			inicio_jogo = false
			$CenterContainer/MainVBox/NameInput.hide()
			$CenterContainer/MainVBox/NameInput.release_focus()
			atualizar_ui()
			mostrar_status()
			mostrar_texto_animado(
				"🎓 DevLife\n\n" +
				"Você, " + nome_jogador + ", acaba de ser aprovado\n" +
				"em Ciência da Computação.\n\n" +
				"No começo, tudo parece empolgante...\n" +
				"novos amigos e novas oportunidades.\n\n" +
				"Mas a realidade chega rápido.\n\n" +
				"Provas difíceis.\nTrabalhos.\nNoites sem dormir.\n\n" +
				"👉 Será que você vai dar conta?\n\n" +
				"Equilibre:\n🎓 Desempenho\n😵 Estresse\n💰 Dinheiro\n" +
				"Você está pronto?"
			)
			$CenterContainer/MainVBox/Choice1.text = "Começar"
			return

		if etapa_inicio == 0 and not $CenterContainer/MainVBox/NameInput.visible:
			$CenterContainer/MainVBox/NameInput.show()
			$CenterContainer/MainVBox/ScrollContainer/EventText.text = "Digite seu nome:"
			$CenterContainer/MainVBox/Choice1.text = "Continuar"
			return

		if etapa_inicio == 0 and $CenterContainer/MainVBox/NameInput.visible:
			nome_jogador = input if input != "" else "Aluno"
			etapa_inicio = 1
			$CenterContainer/MainVBox/NameInput.hide()
			mostrar_texto_animado(
				"📋 Questionário inicial\n\n" +
				"Olá, " + nome_jogador + "! 👋\n\n" +
				"Antes de começar sua jornada no DevLife,\n" +
				"precisamos conhecer você melhor.\n\n" +
				"Responda as perguntas a seguir para\n" +
				"personalizar os personagens e eventos\n" +
				"da sua história. 🎓\n\n" +
				"▶ Clique em Continuar para começar."
			)
			$CenterContainer/MainVBox/Choice1.text = "Continuar"
			return

		if etapa_inicio == 1:
			etapa_inicio = 2
			mostrar_texto_animado("📋 Pergunta 1\n\nComo você costuma lidar\ncom pressão e prazos? 🧠\n\nIsso vai definir como o estresse\nte afeta ao longo do jogo.")
			configurar_botoes_questionario("🧘 Focado(a)", "😰 Ansioso(a)", "😐 Indiferente")
			return

		if etapa_inicio == 4:
			if input == "":
				amigo1_nome = ""
				amigo1_tipo = "nenhum"
				amigo2_nome = ""
				amigo2_tipo = "nenhum"
				etapa_inicio = 8
				$CenterContainer/MainVBox/NameInput.text = ""
				$CenterContainer/MainVBox/NameInput.placeholder_text = "Nome do(a) professor(a)..."
				mostrar_texto_animado(
					"💙 Tudo bem!\n\n" +
					"Fazer amizades na faculdade faz\n" +
					"toda a diferença na jornada.\n\n" +
					"Não se isole — buscar conexões\n" +
					"é cuidar da sua saúde mental também. 🤝\n\n" +
					"Como se chama um professor\n" +
					"marcante da sua vida? 🍎"
				)
				$CenterContainer/MainVBox/NameInput.show()
				$CenterContainer/MainVBox/Choice1.text = "Confirmar"
			else:
				amigo1_nome = input
				etapa_inicio = 5
				mostrar_texto_animado("📋 Como é " + amigo1_nome + "? 🤔\n\nA personalidade dele(a) vai influenciar\nos eventos em que vocês interagem.")
				configurar_botoes_questionario("📚 Estudioso(a)", "😂 Engraçado(a)", "🎉 Bagunceiro(a)")
			return

		if etapa_inicio == 6:
			if input == "":
				amigo2_nome = ""
				amigo2_tipo = "nenhum"
				etapa_inicio = 8
				$CenterContainer/MainVBox/NameInput.text = ""
				$CenterContainer/MainVBox/NameInput.placeholder_text = "Nome do(a) professor(a)..."
				mostrar_texto_animado(
					"💙 Ok!\n\n" +
					"Se ainda não encontrou, o jogo vai\n" +
					"te mostrar por quê vale a pena tentar. 🤝\n\n" +
					"Como se chama um professor\n" +
					"marcante da sua vida? 🍎"
				)
				$CenterContainer/MainVBox/NameInput.show()
				$CenterContainer/MainVBox/Choice1.text = "Confirmar"
			else:
				amigo2_nome = input
				etapa_inicio = 7
				mostrar_texto_animado("📋 E como é " + amigo2_nome + "? 🤔")
				configurar_botoes_questionario("📚 Estudioso(a)", "😂 Engraçado(a)", "🎉 Bagunceiro(a)")
			return

		if etapa_inicio == 8:
			prof1_nome = input if input != "" else "seu professor"
			etapa_inicio = 9
			mostrar_texto_animado("📋 Como é " + prof1_nome + " como professor(a)? 🍎\n\nIsso vai mudar a dificuldade e a\nrecompensa dos eventos acadêmicos.")
			configurar_botoes_questionario("😌 Tranquilo(a)", "😤 Exigente", "✨ Inspirador(a)")
			return

		if etapa_inicio == 10:
			prof2_nome = input if input != "" else "outro professor"
			etapa_inicio = 11
			mostrar_texto_animado("E como é " + prof2_nome + "? 🍎")
			configurar_botoes_questionario("😌 Tranquilo(a)", "😤 Exigente", "✨ Inspirador(a)")
			return

		if etapa_inicio == 12:
			chefe_nome = input if input != "" else "seu chefe"
			etapa_inicio = 13
			mostrar_texto_animado("Como é " + chefe_nome + " como chefe? 💼")
			configurar_botoes_questionario("🤝 Parceiro(a)", "😤 Exigente", "👻 Ausente")
			return

		if etapa_inicio == 14:
			familiar_nome = input if input != "" else "sua família"
			etapa_inicio = 15
			mostrar_texto_animado("Como " + familiar_nome + " te apoia\nnos estudos? ❤️")
			configurar_botoes_questionario("💪 Motivador(a)", "📢 Cobrador(a)", "😊 Tranquilo(a)")
			return

	if semestre == 1 and eventos_no_semestre == 0:
		mostrar_evento()
		return

	if em_fim_de_semestre:
		animar_fade(Callable(self, "_avancar_semestre"))
		return

	aplicar_efeito(evento_atual["efeitos"][0], 0)

func _avancar_semestre():
	em_fim_de_semestre = false
	semestre += 1
	eventos_no_semestre = 0
	estagio_no_semestre = false
	freelance_no_semestre = false
	estudou_amigo1_semestre = false
	estudou_amigo2_semestre = false
	mostrar_evento()

func _on_Choice_2_pressed():
	animar_botao($CenterContainer/MainVBox/Choice2)

	if jogo_encerrado:
		comecar_do_zero_mesmos_personagens()
		return

	if em_fim_de_semestre:
		em_fim_de_semestre = false
		encerrar_jogo(
			"🔒 TRANCAMENTO\n\n" +
			nome_jogador + " decidiu trancar a faculdade.\n\n" +
			"Às vezes pausar é necessário.\n" +
			"Quem sabe no futuro a jornada continue...\n\n" +
			"Resultado final:\n" +
			"Desempenho: " + str(desempenho) + "\n" +
			"Estresse: " + str(estresse) + "\n" +
			"Dinheiro: " + str(dinheiro) + "\n" +
			"Semestre: " + str(semestre) + "\n\n" +
			"Conquistas:\n" + montar_conquistas_texto(),
			true
		)
		return

	aplicar_efeito(evento_atual["efeitos"][1], 1)

func _on_Choice_3_pressed():
	animar_botao($CenterContainer/MainVBox/Choice3)

	if jogo_encerrado:
		_reiniciar_abertura()
		return

	aplicar_efeito(evento_atual["efeitos"][2], 2)

# =====================================================
# SEMESTRE
# =====================================================

func fechar_semestre():
	em_fim_de_semestre = true

	var texto_mesada = ""
	if familia_ajuda and not trabalha_estudando:
		dinheiro += 40
		texto_mesada = "💝 Mesada recebida: +40\n"

	var texto_salario = ""
	if trabalha_estudando:
		dinheiro += 60
		texto_salario = "💼 Salário recebido: +60\n"

	dinheiro -= 50
	atualizar_ui()

	if verificar_game_over():
		return

	if semestre >= total_semestres:
		mostrar_formatura()
		return

	mostrar_texto_animado(
		"📅 Fim do " + str(semestre) + "º Semestre\n\n" +
		texto_mesada +
		texto_salario +
		"Mensalidade paga: -50 💰\n\n" +
		"Status atual:\n" +
		"Desempenho: " + str(desempenho) + "\n" +
		"Estresse: " + str(estresse) + "\n" +
		"Dinheiro: " + str(dinheiro) + "\n" +
		gerar_aviso_critico(true) +
		"Continuar para o " + str(semestre + 1) + "º semestre?"
	)

	$CenterContainer/MainVBox/Choice1.text = "Continuar"
	$CenterContainer/MainVBox/Choice2.text = "Trancar faculdade"
	$CenterContainer/MainVBox/Choice3.hide()
	$CenterContainer/MainVBox/Choice1.show()
	$CenterContainer/MainVBox/Choice2.show()
	eventos_usados.clear()

# =====================================================
# TIMER
# =====================================================

func _on_Timer_timeout() -> void:
	if index_letra < texto_completo.length():
		texto_atual += texto_completo[index_letra]
		index_letra += 1
		$CenterContainer/MainVBox/ScrollContainer/EventText.text = texto_atual
		$CenterContainer/MainVBox/Choice1.hide()
		$CenterContainer/MainVBox/Choice2.hide()
		$CenterContainer/MainVBox/Choice3.hide()
		$CenterContainer/MainVBox/QBtn1.hide()
		$CenterContainer/MainVBox/QBtn2.hide()
		$CenterContainer/MainVBox/QBtn3.hide()
	else:
		$Timer.stop()
		_mostrar_botoes_apos_texto()

func _mostrar_botoes_apos_texto():
	if jogo_encerrado:
		$CenterContainer/MainVBox/Choice1.show()
		$CenterContainer/MainVBox/Choice2.show()
		if $CenterContainer/MainVBox/Choice3.text == "🚪 Sair":
			$CenterContainer/MainVBox/Choice3.show()
		return
	if em_fim_de_semestre:
		$CenterContainer/MainVBox/Choice1.show()
		$CenterContainer/MainVBox/Choice2.show()
	elif aguardando_botao_questionario:
		$CenterContainer/MainVBox/QBtn1.show()
		$CenterContainer/MainVBox/QBtn2.show()
		if $CenterContainer/MainVBox/QBtn3.text != "":
			$CenterContainer/MainVBox/QBtn3.show()
	elif inicio_jogo or semestre == 1 and eventos_no_semestre == 0:
		$CenterContainer/MainVBox/Choice1.show()
	else:
		$CenterContainer/MainVBox/Choice1.show()
		$CenterContainer/MainVBox/Choice2.show()
		$CenterContainer/MainVBox/Choice3.show()
