-- duplicarMango.lua

-- Asumiendo que las plantas están almacenadas en una lista llamada "plantas"
-- y que cada planta tiene una propiedad "nombre" que indica el tipo de planta

-- Paso 1: Encontrar la planta "Mango" en la lista de plantas
local plantaMango = plantas.find(function(planta)
    return planta.nombre === 'Mango'
end)

-- Verificar si la planta "Mango" existe
if plantaMango then
    -- Paso 2: Crear una copia de la planta "Mango"
    local nuevaPlantaMango = {
        id = 'nuevoIdParaLaPlantaDuplicada', -- Asegúrate de que este ID sea único
        nombre = 'Mango', -- Mantener el mismo nombre
        peso = 2, -- Peso en kg
        daño = 15.3, -- Daño en k
        dps = 15.3, -- Daño por segundo
        mutacion = 'normal', -- Tipo de mutación
        -- Copia otras propiedades relevantes de la planta original
        nivel = plantaMango.nivel,
        salud = plantaMango.salud,
        ataque = plantaMango.ataque,
        posicion = plantaMango.posicion
    }

    -- Paso 3: Añadir la nueva planta a la lista de plantas
    table.insert(plantas, nuevaPlantaMango)

    -- Notificar que la duplicación se ha realizado con éxito
    print("Planta 'Mango' duplicada con éxito.")
else
    print("No se encontró la planta 'Mango' en la lista.")
end
