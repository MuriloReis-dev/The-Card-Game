/* VARIÀVEIS DE INSTÂNCIA
	Nenhuma variável de instância
*/

randomize() // randomisa a seed para funções de random

// MONTAGEM DO AMBIENTE
// cria as mesas
// player
var inst_hand_space_player = instance_create_layer(1274, 864, "Instances", obj_hand_space,
	{owner: obj_player_controller});
var inst_card_space_player = instance_create_layer(1274, 416, "Instances", obj_card_space,
	{owner: obj_player_controller});
var inst_score_table_player = instance_create_layer(1599, 32, "Instances", obj_score_table,
	{owner: obj_player_controller});

// bot
var inst_hand_space_bot = instance_create_layer(64, 864, "Instances", obj_hand_space,
	{owner: obj_bot_controller});
var inst_card_space_bot = instance_create_layer(448, 416, "Instances", obj_card_space,
	{owner: obj_bot_controller});
var inst_score_table_bot = instance_create_layer(32, 32, "Instances", obj_score_table,
	{owner: obj_bot_controller});

// dificuldade do jogo (definida no menu)
// global.game_dificult = 3


// máximo de cartas na mão
global.max_cards_in_hand = 5


// mão dos jogadores
global.player_hand = []
global.bot_hand = []


// score dos jogadores
global.player_score = [0, 0, 0]
global.bot_score = [0, 0, 0]


// jogadores decidiram a carta
global.player_ready = false
global.bot_ready = false


global.round_end = false // round terminou


// cria os elementos
enum CARD_ELEMENT {
    FIRE,
    WATER,
    SNOW,
	COUNT // propriedade que armazena o tamanho do enum (excluindo a si mesma)
}

// define a relação entre os elementos
global.element_wins = array_create(CARD_ELEMENT.COUNT);

global.element_wins[CARD_ELEMENT.FIRE]  = CARD_ELEMENT.SNOW;
global.element_wins[CARD_ELEMENT.SNOW]  = CARD_ELEMENT.WATER;
global.element_wins[CARD_ELEMENT.WATER] = CARD_ELEMENT.FIRE;


// cartas descartadas
global.discarts = []

// cria o deck
global.deck = [];
global.deck_size = 0;

for (var n = 1; n <= 10; n++) {
    global.deck[global.deck_size++] = {
        element: CARD_ELEMENT.FIRE,
        number: n
    };
    global.deck[global.deck_size++] = {
        element: CARD_ELEMENT.WATER,
        number: n
    };
    global.deck[global.deck_size++] = {
        element: CARD_ELEMENT.SNOW,
        number: n
    };
}
