print("Hola");


local variable = "hola"
variable = "hola"

local imagenPapel
local imagenPiedra
local imagenTijeras

local Opcion = {
    PIEDRA = 1,
    PAPEL = 2,
    TIJERAS = 3
}

local Estados = {
    ELIGIENDO = 1,
    WIN = 2,
    LOSE = 3,
    DRAW = 4
}

local opcionJugador = nil
local opcionMaquina = nil
local estado = Estados.ELIGIENDO

function love.draw()

end

function randomOption()
    return love.math.random(1, 3)
end

function battle(jugador, maquina) 

    if jugador == maquina then
        return Estados.DRAW
    end

    if jugador == Opcion.PAPEL and maquina == Opcion.PIEDRA then
        return Estados.WIN
    elseif jugador == Opcion.PIEDRA and maquina == Opcion.TIJERAS then
        return Estados.WIN
    elseif jugador == Opcion.TIJERAS and maquina == Opcion.PAPEL then
        return Estados.WIN

    end

    return Estados.LOSE

end

function love.draw()

    if estado == Estados.ELIGIENDO then
        --love.graphics.print("Eligiendo", 400, 300)--
        love.graphics.draw(imagenPapel, 70, 210, 50, 0.3, 0.3)
        love.graphics.draw(imagenPiedra, 240, 180, 200, 0.3, 0.3)
        love.graphics.draw(imagenTijeras, 430, 280, 150, 0.3, 0.3)
    elseif estado == Estados.DRAW then
        love.graphics.print("Draw", 400, 300)
    elseif estado == Estados.WIN then
        love.graphics.print("Win", 400, 300)
    elseif estado == Estados.LOSE then
        love.graphics.print("Lose", 400, 300)
        
    end

    if opcionJugador ~= nil then
        love.graphics.print("opcion jugador:" .. opcionJugador, 0, 0)
    end

    if opcionMaquina ~= nil then
        love.graphics.print("opcion maquina:" .. opcionMaquina, 0, 100)
    end


end

function love.load()
    imagenPapel = love.graphics.newImage("Papel.png")
    imagenPiedra = love.graphics.newImage("Piedra.png")
    imagenTijeras = love.graphics.newImage("Tijeras.png")
end


function playerOption(jugador)
    opcionJugador = jugador
    opcionMaquina = randomOption()
    estado = battle(opcionJugador, opcionMaquina)
end

function love.keypressed(key)
    if key == "q" then
        playerOption(Opcion.PIEDRA) 
    elseif key == "w" then
        playerOption(Opcion.PAPEL) 
    elseif key == "e" then
        playerOption(Opcion.TIJERAS) 
    end
end