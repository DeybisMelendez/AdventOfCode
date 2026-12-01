--[[
    Librería AOC
    Autor: Deybis Melendez

    Descripción:
    Librería de utilidades para facilitar la resolución de problemas
    de Advent of Code.

    Módulos disponibles:
        - input:  Lectura de archivos.
        - debug:  Herramientas de depuración.
        - string: Manipulación de cadenas.
        - list:   Operaciones con listas.
        - dict:   Operaciones con diccionarios.
        - search: Algoritmos de búsqueda de caminos.
]] local aoc = {
    input = {},
    debug = {},
    string = {},
    list = {},
    dict = {},
    search = {}
}

-- ============================================================
-- DEBUG
-- ============================================================

--[[
    Mide el tiempo de ejecución de una función y muestra
    el resultado que devuelve.

    Parámetros:
        func: Función que se desea ejecutar.
        ...:  Argumentos que recibirá la función.

    Retorno:
        No devuelve ningún valor.
]]
function aoc.debug.timeExecution(func, ...)
    -- Registrar el tiempo inicial.
    local start = os.clock()

    -- Ejecutar la función con los argumentos recibidos.
    local result = func(...)

    -- Registrar el tiempo final.
    local finish = os.clock()

    -- Mostrar el tiempo transcurrido y el resultado.
    print("Execution time: " .. (finish - start) .. " seconds with output: ")
    print(result)
end

function aoc.debug.printTable(tbl, indent)
    indent = indent or 0
    local prefix = string.rep("  ", indent)

    for k, v in pairs(tbl) do
        if type(v) == "table" then
            print(prefix .. tostring(k) .. ":")
            aoc.debug.printTable(v, indent + 1)
        else
            print(prefix .. tostring(k) .. ": " .. tostring(v))
        end
    end
end

-- ============================================================
-- INPUT
-- ============================================================

--[[
    Lee el contenido completo de un archivo.

    Parámetros:
        filename: Nombre o ruta del archivo.
                  Por defecto utiliza "input.txt".

    Retorno:
        String: Contenido completo del archivo.

    Errores:
        Lanza un error si el archivo no existe o no puede abrirse.
]]
function aoc.input.getInput(filename)
    -- Utilizar input.txt si no se proporciona un nombre.
    filename = filename or "input.txt"

    -- Abrir el archivo en modo lectura.
    local file = io.open(filename, "r")

    -- Comprobar que el archivo se abrió correctamente.
    if file == nil then
        error("File not found: " .. filename)
    end

    -- Leer todo el contenido del archivo.
    local text = file:read("*a")

    -- Cerrar el archivo para liberar recursos.
    file:close()

    return text
end

-- ============================================================
-- STRING
-- ============================================================

--[[
    Divide una cadena utilizando un separador.

    Parámetros:
        str:       Cadena que se desea dividir.
        separator: Separador utilizado para realizar la división.

    Retorno:
        Table: Lista con las partes obtenidas.

    Nota:
        No conserva elementos vacíos entre separadores.
]]
function aoc.string.split(str, separator)
    local t = {}

    -- Buscar todas las secuencias de caracteres que no sean
    -- iguales al separador.
    for value in str:gmatch("([^" .. separator .. "]+)") do
        table.insert(t, value)
    end

    return t
end

--[[
    Divide una cadena en caracteres individuales.

    Parámetros:
        str: Cadena que se desea dividir.

    Retorno:
        Table: Lista de caracteres.
]]
function aoc.string.splitToChar(str)
    local characters = {}

    -- Recorrer la cadena carácter por carácter.
    for char in str:gmatch(".") do
        table.insert(characters, char)
    end

    return characters
end

--[[
    Reemplaza una sección de una cadena por otro contenido.

    Parámetros:
        str:     Cadena original.
        content: Nuevo contenido.
        from:    Posición inicial del reemplazo.
        to:      Posición final del reemplazo.

    Retorno:
        String: Nueva cadena con el contenido reemplazado.

    Nota:
        Los índices comienzan en 1.
]]
function aoc.string.replace(str, content, from, to)
    -- Conservar la parte anterior al reemplazo,
    -- insertar el nuevo contenido y conservar la parte posterior.
    return str:sub(1, from - 1) .. content .. str:sub(to + 1)
end

--[[
    Cuenta las coincidencias de un patrón dentro de una cadena.

    Parámetros:
        str: Cadena donde se realizará la búsqueda.
        seq: Patrón que se desea encontrar.

    Retorno:
        Number: Cantidad de coincidencias.

    Nota:
        Utiliza patrones de Lua (string patterns).
]]
function aoc.string.count(str, seq)
    local count = 0

    -- Recorrer todas las coincidencias del patrón.
    for _ in string.gmatch(str, seq) do
        count = count + 1
    end

    return count
end

--[[
    Crea un iterador para recorrer una cadena carácter por carácter.

    Cada iteración devuelve:
        1. Índice del carácter.
        2. Carácter actual.

    Parámetros:
        str: Cadena que se desea recorrer.

    Retorno:
        Function: Iterador de la cadena.

    Ejemplo:
        for index, char in aoc.string.iterate("Lua") do
            print(index, char)
        end
]]
function aoc.string.iterate(str)
    -- Índice inicial.
    local index = 1

    -- Longitud de la cadena.
    local len = #str

    -- Devolver una función iteradora.
    return function()
        -- Comprobar que todavía existen caracteres.
        if index <= len then
            local char = str:sub(index, index)

            -- Guardar el índice actual antes de incrementarlo.
            local currentIndex = index

            index = index + 1

            return currentIndex, char
        end

        -- Terminar la iteración.
        return nil, nil
    end
end

-- ============================================================
-- LIST
-- ============================================================

--[[
    Busca un elemento dentro de una tabla y devuelve su índice.

    Parámetros:
        t:   Tabla donde se realizará la búsqueda.
        val: Valor que se desea encontrar.

    Retorno:
        Any: Clave o índice donde se encontró el elemento.
        nil: Si el elemento no existe.
]]
function aoc.list.indexOf(t, val)
    -- Recorrer todos los elementos de la tabla.
    for k, v in pairs(t) do
        if v == val then
            return k
        end
    end
end

--[[
    Comprueba si una lista contiene un elemento determinado.

    Parámetros:
        tbl:     Lista donde buscar.
        element: Elemento que se desea encontrar.

    Retorno:
        Boolean: true si existe, false en caso contrario.
]]
function aoc.list.contains(tbl, element)
    for _, v in ipairs(tbl) do
        if v == element then
            return true
        end
    end

    return false
end

--[[
    Elimina los elementos duplicados de una lista.

    Parámetros:
        tbl: Lista original.

    Retorno:
        Table: Nueva lista con elementos únicos.

    Nota:
        Conserva el orden de la primera aparición de cada elemento.
]]
function aoc.list.unique(tbl)
    local result = {}
    local seen = {}

    for _, v in ipairs(tbl) do
        -- Comprobar si el elemento ya fue agregado.
        if not seen[v] then
            seen[v] = true
            table.insert(result, v)
        end
    end

    return result
end

--[[
    Concatena dos listas agregando los elementos de la segunda
    al final de la primera.

    Parámetros:
        t1: Lista que recibirá los elementos.
        t2: Lista cuyos elementos serán agregados.

    Retorno:
        No devuelve ningún valor.

    Nota:
        Modifica directamente la primera lista.
]]
function aoc.list.concat(t1, t2)
    -- Obtener la longitud actual de la primera lista.
    local len = #t1

    -- Agregar los elementos de la segunda lista.
    for i = 1, #t2 do
        t1[len + i] = t2[i]
    end
end

--[[
    Aplica una función a cada elemento de una lista.

    Parámetros:
        tbl:  Lista que se desea transformar.
        func: Función que recibe cada elemento y devuelve
              su nuevo valor.

    Retorno:
        No devuelve ningún valor.

    Nota:
        Modifica directamente la lista original.
]]
function aoc.list.map(tbl, func)
    for i, v in ipairs(tbl) do
        tbl[i] = func(v)
    end
end

--[[
    Filtra una lista eliminando los elementos que no cumplen
    una determinada condición.

    Parámetros:
        tbl:       Lista que se desea filtrar.
        predicate: Función que recibe un elemento y devuelve
                   true o false.

    Retorno:
        No devuelve ningún valor.

    Nota:
        Modifica directamente la lista original.
]]
function aoc.list.filter(tbl, predicate)
    local i = 1

    -- Recorrer la lista mientras existan elementos.
    while i <= #tbl do
        -- Comprobar si el elemento cumple la condición.
        if not predicate(tbl[i]) then
            -- Eliminar el elemento actual.
            table.remove(tbl, i)
        else
            -- Avanzar solamente si no se eliminó el elemento.
            i = i + 1
        end
    end
end

--[[
    Reduce una lista a un único valor mediante una función
    acumuladora.

    Parámetros:
        tbl:     Lista que se desea reducir.
        func:    Función que recibe el acumulador y el elemento
                 actual, y devuelve el nuevo acumulador.
        initial: Valor inicial del acumulador.
                 Por defecto utiliza 0.

    Retorno:
        Any: Resultado final de la reducción.
]]
function aoc.list.reduce(tbl, func, initial)
    local accumulator = initial or 0

    -- Procesar cada elemento utilizando el acumulador.
    for _, v in ipairs(tbl) do
        accumulator = func(accumulator, v)
    end

    return accumulator
end

--[[
    Busca el primer elemento que cumple una condición.

    Parámetros:
        tbl:       Lista donde buscar.
        predicate: Función que determina si un elemento
                   cumple la condición.

    Retorno:
        Any:   Elemento encontrado.
        Number: Índice del elemento encontrado.
        nil, nil: Si no se encuentra ningún elemento.
]]
function aoc.list.find(tbl, predicate)
    for i, v in ipairs(tbl) do
        if predicate(v) then
            return v, i
        end
    end

    return nil, nil
end

--[[
    Genera todas las permutaciones posibles de una lista.

    Parámetros:
        t: Lista cuyos elementos se desean permutar.

    Retorno:
        Table: Lista que contiene todas las permutaciones.

    Ejemplo:
        {1, 2} genera:
        {
            {1, 2},
            {2, 1}
        }

    Nota:
        Utiliza recursividad y su complejidad crece factorialmente.
]]
function aoc.list.permute(t)
    -- Caso base: una lista vacía tiene una permutación vacía.
    if #t == 0 then
        return {{}}
    end

    local permuted = {}

    -- Probar cada elemento como primer elemento.
    for i = 1, #t do
        local current = t[i]
        local remaining = {}

        -- Construir una lista sin el elemento seleccionado.
        for j = 1, #t do
            if j ~= i then
                table.insert(remaining, t[j])
            end
        end

        -- Obtener las permutaciones del resto de elementos.
        for _, p in ipairs(aoc.list.permute(remaining)) do
            -- Combinar el elemento actual con cada permutación.
            table.insert(permuted, {current, unpack(p)})
        end
    end

    return permuted
end

-- ============================================================
-- DICT
-- ============================================================

--[[
    Obtiene todas las claves de un diccionario.

    Parámetros:
        t: Diccionario del que se desean obtener las claves.

    Retorno:
        Table: Lista con todas las claves.

    Nota:
        El orden de las claves no está garantizado.
]]
function aoc.dict.getKeys(t)
    local keys = {}

    -- Recorrer las claves del diccionario.
    for key, _ in pairs(t) do
        table.insert(keys, key)
    end

    return keys
end

--[[
    Comprueba si una clave existe dentro de un diccionario.

    Parámetros:
        tbl:     Diccionario donde buscar.
        element: Clave que se desea encontrar.

    Retorno:
        Boolean: true si existe, false en caso contrario.
]]
function aoc.dict.containsKey(tbl, element)
    for k, _ in pairs(tbl) do
        if k == element then
            return true
        end
    end

    return false
end

--[[
    Comprueba si un valor existe dentro de un diccionario.

    Parámetros:
        tbl:     Diccionario donde buscar.
        element: Valor que se desea encontrar.

    Retorno:
        Boolean: true si existe, false en caso contrario.
]]
function aoc.dict.containsValue(tbl, element)
    for _, v in pairs(tbl) do
        if v == element then
            return true
        end
    end

    return false
end

-- ============================================================
-- SEARCH
-- ============================================================

--[[
    Implementa el algoritmo BFS (Breadth-First Search).

    BFS realiza una búsqueda en anchura, explorando primero
    los nodos más cercanos al punto de partida.

    Es útil para encontrar caminos con el menor número de aristas
    cuando todos los movimientos tienen el mismo coste.

    Parámetros:
        start:     Nodo inicial.
        goal:      Nodo objetivo.
        neighbors: Función que recibe un nodo y devuelve
                   una lista con sus vecinos.

    Retorno:
        Table: Camino encontrado desde start hasta goal.
        nil: Si no existe ningún camino.

    Nota:
        Los nodos deben poder utilizarse como claves de tablas.
]]
function aoc.search.bfs(start, goal, neighbors)
    -- Cola de nodos pendientes de explorar.
    local queue = {start}

    -- Diccionario para registrar nodos visitados.
    local visited = {}

    -- Diccionario para reconstruir el camino.
    local prev = {}

    -- Continuar mientras existan nodos en la cola.
    while #queue > 0 do
        -- Extraer el primer nodo de la cola.
        local node = table.remove(queue, 1)

        -- Comprobar si alcanzamos el objetivo.
        if node == goal then
            local path = {}

            -- Reconstruir el camino utilizando los padres.
            while prev[node] do
                table.insert(path, 1, node)
                node = prev[node]
            end

            -- Agregar el nodo inicial.
            table.insert(path, 1, start)

            return path
        end

        -- Marcar el nodo como visitado.
        visited[node] = true

        -- Obtener los vecinos del nodo actual.
        local neighborsList = neighbors(node)

        -- Explorar los vecinos.
        for _, neighbor in ipairs(neighborsList) do
            if not visited[neighbor] then
                -- Agregar el vecino a la cola.
                table.insert(queue, neighbor)

                -- Registrar desde qué nodo fue descubierto.
                prev[neighbor] = node
            end
        end
    end

    -- No se encontró ningún camino.
    return nil
end

--[[
    Implementa el algoritmo de Dijkstra.

    Dijkstra encuentra caminos de coste mínimo en grafos
    con pesos no negativos.

    Esta implementación trabaja con coordenadas bidimensionales.

    Parámetros:
        start:     Coordenadas iniciales {x, y}.
        goal:      Coordenadas objetivo {x, y}.
        neighbors: Función que recibe x, y y devuelve
                   las coordenadas de los vecinos.
        weight:    Función que calcula el coste de desplazamiento
                   entre dos coordenadas.

    Retorno:
        Table: Camino encontrado como una lista de coordenadas.
        nil: Si no existe ningún camino.

    Nota:
        Los costes de movimiento deben ser no negativos.
]]
function aoc.search.dijkstra(start, goal, neighbors, weight)
    -- Lista de nodos pendientes de explorar.
    local openList = {}

    -- Diccionario con el menor coste conocido para cada nodo.
    local distances = {}

    -- Diccionario de nodos que ya fueron procesados.
    local processed = {}

    -- Identificar la posición inicial mediante una clave.
    distances[start[1] .. "," .. start[2]] = 0

    -- Crear el nodo inicial.
    local startNode = {
        x = start[1],
        y = start[2],
        g = 0,
        parent = nil
    }

    table.insert(openList, startNode)

    -- Comparador para ordenar los nodos por coste acumulado.
    local function compareNodes(a, b)
        return a.g < b.g
    end

    -- Procesar los nodos pendientes.
    while #openList > 0 do
        -- Ordenar para obtener el nodo de menor coste.
        table.sort(openList, compareNodes)

        -- Extraer el nodo más barato.
        local currentNode = table.remove(openList, 1)

        -- Generar una clave para identificar su posición.
        local currentKey = currentNode.x .. "," .. currentNode.y

        -- Marcar el nodo como procesado.
        processed[currentKey] = true

        -- Comprobar si alcanzamos el objetivo.
        if currentNode.x == goal[1] and currentNode.y == goal[2] then
            local path = {}
            local node = currentNode

            -- Reconstruir el camino siguiendo los padres.
            while node do
                table.insert(path, 1, {node.x, node.y})
                node = node.parent
            end

            return path
        end

        -- Obtener los vecinos del nodo actual.
        local neighborsList = neighbors(currentNode.x, currentNode.y)

        for _, neighbor in ipairs(neighborsList) do
            local nx, ny = neighbor[1], neighbor[2]

            -- Generar la clave del vecino.
            local neighborKey = nx .. "," .. ny

            -- Saltar nodos que ya fueron procesados.
            if processed[neighborKey] then
                goto continue
            end

            -- Calcular el nuevo coste acumulado.
            local newG = currentNode.g + weight(currentNode.x, currentNode.y, nx, ny)

            -- Comprobar si encontramos un camino más barato.
            if not distances[neighborKey] or newG < distances[neighborKey] then
                distances[neighborKey] = newG

                -- Crear un nuevo nodo con el coste actualizado.
                local neighborNode = {
                    x = nx,
                    y = ny,
                    g = newG,
                    parent = currentNode
                }

                table.insert(openList, neighborNode)
            end

            ::continue::
        end
    end

    -- No se encontró ningún camino.
    return nil
end

--[[
    Implementa el algoritmo A* (A-Star).

    A* combina el coste real del camino recorrido con una
    estimación del coste restante hasta el objetivo.

    Utiliza la fórmula:

        f(n) = g(n) + h(n)

    Donde:
        g(n): Coste real desde el inicio hasta el nodo actual.
        h(n): Estimación del coste restante hasta el objetivo.
        f(n): Coste total estimado.

    Parámetros:
        start:     Coordenadas iniciales {x, y}.
        goal:      Coordenadas objetivo {x, y}.
        heuristic: Función que estima la distancia entre
                   una posición y el objetivo.
        neighbors: Función que devuelve los vecinos de
                   una posición.
        weight:    Función que calcula el coste de movimiento
                   entre dos posiciones.

    Retorno:
        Table: Camino encontrado como una lista de coordenadas.
        nil: Si no existe ningún camino.

    Nota:
        Para garantizar optimalidad, la heurística debe ser
        admisible y la implementación debe gestionar correctamente
        las posibles mejoras de caminos.
]]
function aoc.search.aStar(start, goal, heuristic, neighbors, weight)
    -- Lista de nodos pendientes de explorar.
    local openList = {}

    -- Lista de nodos que ya fueron procesados.
    local closedList = {}

    -- Diccionario para consultar rápidamente los nodos abiertos.
    local openSet = {}

    -- Crear el nodo inicial.
    local startNode = {
        x = start[1],
        y = start[2],
        g = 0,

        -- Calcular la heurística del nodo inicial.
        h = heuristic(start[1], start[2], goal[1], goal[2]),

        f = 0,
        parent = nil
    }

    -- Agregar el nodo inicial a la lista abierta.
    table.insert(openList, startNode)

    -- Registrar el nodo inicial en el conjunto abierto.
    openSet[start[1] .. "," .. start[2]] = startNode

    -- Comparador para ordenar según el coste estimado.
    local function compareNodes(a, b)
        return a.f < b.f
    end

    -- Procesar los nodos mientras existan candidatos.
    while #openList > 0 do
        -- Ordenar los nodos por su coste estimado.
        table.sort(openList, compareNodes)

        -- Extraer el nodo con menor coste estimado.
        local currentNode = table.remove(openList, 1)

        -- Eliminarlo del conjunto abierto.
        openSet[currentNode.x .. "," .. currentNode.y] = nil

        -- Comprobar si alcanzamos el objetivo.
        if currentNode.x == goal[1] and currentNode.y == goal[2] then
            local path = {}
            local node = currentNode

            -- Reconstruir el camino siguiendo los nodos padre.
            while node do
                table.insert(path, 1, {node.x, node.y})
                node = node.parent
            end

            return path
        end

        -- Agregar el nodo actual a la lista cerrada.
        table.insert(closedList, currentNode)

        -- Obtener los vecinos de la posición actual.
        local neighborsList = neighbors(currentNode.x, currentNode.y)

        for _, neighbor in ipairs(neighborsList) do
            local nx, ny = neighbor[1], neighbor[2]

            -- Comprobar si el vecino ya fue procesado.
            local inClosed = false

            for _, closedNode in ipairs(closedList) do
                if closedNode.x == nx and closedNode.y == ny then
                    inClosed = true
                    break
                end
            end

            -- Ignorar vecinos que ya están en la lista cerrada.
            if inClosed then
                goto continue
            end

            -- Calcular el coste real hasta el vecino.
            local gCost = currentNode.g + weight(currentNode.x, currentNode.y, nx, ny)

            -- Calcular la heurística del vecino.
            local hCost = heuristic(nx, ny, goal[1], goal[2])

            -- Calcular el coste total estimado.
            local fCost = gCost + hCost

            -- Crear una clave para identificar al vecino.
            local neighborKey = nx .. "," .. ny

            -- Comprobar si el vecino ya está en la lista abierta.
            local inOpen = openSet[neighborKey]

            -- Agregarlo si no existe o si encontramos
            -- un camino con un coste menor.
            if not inOpen or inOpen.f > fCost then
                local newNode = {
                    x = nx,
                    y = ny,
                    g = gCost,
                    h = hCost,
                    f = fCost,
                    parent = currentNode
                }

                -- Agregar el nuevo nodo a la lista abierta.
                table.insert(openList, newNode)

                -- Actualizar el registro del nodo.
                openSet[neighborKey] = newNode
            end

            ::continue::
        end
    end

    -- No se encontró ningún camino.
    return nil
end

return aoc
