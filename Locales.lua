-- Textos en inglés, español y portugués. El idioma sale del cliente;
-- cualquier otro idioma usa el inglés.
local _, ns = ...

local locale = GetLocale()
-- 1 inglés, 2 español, 3 portugués.
ns.LANG = (locale == "esES" or locale == "esMX") and 2
    or (locale == "ptBR" or locale == "ptPT") and 3
    or 1

local TEXTS = {
    -- Inglés
    {
        DEVELOPED = "Developed by GG Forge",
        BUTTON_TIP = "The button next to the minimap that opens this window. Without it, use the chat command.",
        SHOW_GOLD_TIP = "Your gold. Point at the strip to see what you earned and spent this session.",
        SHOW_DURABILITY_TIP = "How worn your most damaged piece is. At 0% it breaks and stops helping you: repair before.",
        SHOW_BAGS_TIP = "How many more items fit in your bags.",
        SHOW_FPS_TIP = "How smooth the game runs (fps). The higher, the smoother; under 30 it feels choppy.",
        SHOW_LATENCY_TIP = "How long the server takes to answer you (ms). The lower, the better; over 200 you notice the delay.",
        LOCKED_TIP = "The strip can no longer be dragged by accident. Uncheck it to move it.",
        COPY = "Ctrl+C to copy, Escape to close",
        BUTTON = "Minimap button",
        CLICK = "Click: options",
        WELCOME = "ready. Drag the line to move it, right-click for options (/strip).",
        DURABILITY = "Gear %d%%",
        BAGS = "Bags %d",
        FPS = "%d fps",
        LATENCY = "%d ms",
        SHOW_GOLD = "Gold",
        SHOW_DURABILITY = "Durability of your most worn piece",
        SHOW_BAGS = "Free bag slots",
        SHOW_FPS = "Frames per second",
        SHOW_LATENCY = "Latency",
        LOCKED = "Lock the line in place",
        TIP_GOLD = "Gold: %s",
        TIP_WON = "Earned this session: %s",
        TIP_SPENT = "Spent this session: %s",
        TIP = "Drag: move. Right-click: options.",
    },
    -- Español
    {
        DEVELOPED = "Desarrollado por GG Forge",
        BUTTON_TIP = "El botón junto al minimapa que abre esta ventana. Sin él, usa el comando del chat.",
        SHOW_GOLD_TIP = "Tu oro. Pasa el ratón por la línea para ver lo ganado y lo gastado en esta sesión.",
        SHOW_DURABILITY_TIP = "Lo gastada que está tu peor pieza. Al 0 % se rompe y deja de servir: repara antes.",
        SHOW_BAGS_TIP = "Cuántos objetos más te caben en las bolsas.",
        SHOW_FPS_TIP = "Lo fluido que va el juego (fps). Cuanto más alto, mejor; por debajo de 30 va a tirones.",
        SHOW_LATENCY_TIP = "Lo que tarda el servidor en responderte (ms). Cuanto más bajo, mejor; por encima de 200 se nota el retraso.",
        LOCKED_TIP = "Así no mueves la línea sin querer. Desmárcala para arrastrarla a otro sitio.",
        COPY = "Ctrl+C para copiar, Escape para cerrar",
        BUTTON = "Botón del minimapa",
        CLICK = "Clic: opciones",
        WELCOME = "listo. Arrastra la línea para moverla y clic derecho para las opciones (/strip).",
        DURABILITY = "Equipo %d%%",
        BAGS = "Bolsas %d",
        FPS = "%d fps",
        LATENCY = "%d ms",
        SHOW_GOLD = "Oro",
        SHOW_DURABILITY = "Durabilidad de tu pieza más gastada",
        SHOW_BAGS = "Huecos libres en las bolsas",
        SHOW_FPS = "Fotogramas por segundo",
        SHOW_LATENCY = "Latencia",
        LOCKED = "Fijar la línea en su sitio",
        TIP_GOLD = "Oro: %s",
        TIP_WON = "Ganado en esta sesión: %s",
        TIP_SPENT = "Gastado en esta sesión: %s",
        TIP = "Arrastrar: mover. Clic derecho: opciones.",
    },
    -- Portugués
    {
        DEVELOPED = "Desenvolvido por GG Forge",
        BUTTON_TIP = "O botão ao lado do minimapa que abre esta janela. Sem ele, use o comando do chat.",
        SHOW_GOLD_TIP = "Seu ouro. Passe o mouse na linha para ver o que ganhou e gastou nesta sessão.",
        SHOW_DURABILITY_TIP = "Quão gasta está sua pior peça. A 0% ela quebra e para de servir: conserte antes.",
        SHOW_BAGS_TIP = "Quantos itens ainda cabem nas suas bolsas.",
        SHOW_FPS_TIP = "Quão fluido o jogo está (fps). Quanto mais alto, melhor; abaixo de 30 ele engasga.",
        SHOW_LATENCY_TIP = "Quanto o servidor demora a responder (ms). Quanto mais baixo, melhor; acima de 200 dá para notar o atraso.",
        LOCKED_TIP = "Assim você não move a linha sem querer. Desmarque para arrastá-la a outro lugar.",
        COPY = "Ctrl+C para copiar, Escape para fechar",
        BUTTON = "Botão do minimapa",
        CLICK = "Clique: opções",
        WELCOME = "pronto. Arraste a linha para movê-la e clique direito para as opções (/strip).",
        DURABILITY = "Equip. %d%%",
        BAGS = "Bolsas %d",
        FPS = "%d fps",
        LATENCY = "%d ms",
        SHOW_GOLD = "Ouro",
        SHOW_DURABILITY = "Durabilidade da sua peça mais gasta",
        SHOW_BAGS = "Espaços livres nas bolsas",
        SHOW_FPS = "Quadros por segundo",
        SHOW_LATENCY = "Latência",
        LOCKED = "Travar a linha no lugar",
        TIP_GOLD = "Ouro: %s",
        TIP_WON = "Ganho nesta sessão: %s",
        TIP_SPENT = "Gasto nesta sessão: %s",
        TIP = "Arrastar: mover. Clique direito: opções.",
    },
}

ns.L = TEXTS[ns.LANG]
