def total_con_iva(precios, tasa=0.16):
    total = 0
    subtotal = 0

    for p in precios:
        if p < 0:
            p = 0
        else:
         total = p + (p * tasa)
         subtotal = subtotal + total
        
    return subtotal


print(total_con_iva([100, 250, 80, -10]))  # Error: No se permiten precios negativos