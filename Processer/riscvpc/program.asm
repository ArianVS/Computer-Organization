addi a0, x0, 1      # a0: Resultado acumulado (inicializado en 1)
    
    # Reemplazamos 'li t0, 5'
    addi t0, x0, 5      # t0: El contador del factorial (n = 5)

loop_factorial:
    # Condición de salida: Si t0 <= 1, terminamos
    addi t1, x0, 1      # Cargamos 1 en t1 para comparar
    ble t0, t1, end_program

    # --- INICIO SIMULACIÓN MULTIPLICACIÓN (a0 = a0 * t0) ---
    mv t2, t0           # t2: contador para las sumas (copia de n)
    mv t3, a0           # t3: valor original a sumar
    
    # Limpiamos a0 para usarlo como acumulador desde cero
    addi a0, x0, 0      # a0 = 0

loop_suma:
    add a0, a0, t3      # a0 = a0 + valor_original
    addi t2, t2, -1     # Restamos 1 al contador de sumas
    bnez t2, loop_suma  # Si t2 != 0, seguimos sumando
    
    # --- FIN SIMULACIÓN MULTIPLICACIÓN ---

    # Decrementar el contador del factorial
    addi t0, t0, -1     # n = n - 1
    j loop_factorial

end_program:
    # --- IMPRIMIR RESULTADO (syscall 1) ---
    # Cargamos el código de servicio 1 en a7 usando addi
    addi a7, x0, 1