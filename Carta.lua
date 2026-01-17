-- Configuración
local cartas = {}
local bomba = nil
local giros = 0

-- Función para inicializar las cartas
function inicializarCartas()
    for i = 1, 10 do
        cartas[i] = { valor = "STANDARD BOOSTER", bomba = false }
    end
    bomba = math.random(1, 10)
    cartas[bomba].bomba = true
end

-- Función para adivinar la carta
function adivinarCarta(index)
    if index < 1 or index > 10 then
        return "Índice inválido"
    end

    giros = giros + 1

    if cartas[index].bomba then
        return "¡Bomba! Has perdido"
    else
        return "La carta es " .. cartas[index].valor
    end
end

-- Inicializar las cartas
inicializarCartas()

-- Crear un evento para adivinar la carta
local function onClick(index)
    local resultado = adivinarCarta(index)
    print(resultado)
end

-- Crear un bucle para esperar el input del usuario
while true do
    local index = tonumber(io.read())
    onClick(index)
end
