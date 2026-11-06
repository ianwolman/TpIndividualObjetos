import excepciones.*


class Asistente{
    var abono = fan
    const property historialDeEntradas = []
    var dineroDisponible

    method tieneAbonoVip() = abono.esVip()

    method tieneSaldoPositivo() = dineroDisponible > 0

    method comprarEntrada(entrada){
        try{
            if(self.tieneSaldoPositivo()){
                historialDeEntradas.add(entrada)
                dineroDisponible -= abono.aplicarDescuento(entrada)
            }else{
                throw new NoTieneSaldoPositivoException()
            }
        }catch errorSaldoNegativo : NoTieneSaldoPositivoException{
            console.println(errorSaldoNegativo.message())
        }
    }  
    
    method entradasDeHaceUnAnio() = historialDeEntradas.filter({entrada => entrada.esDelAnioPasado()})

    method bandasPorLasQueComproUnaEntrada() = historialDeEntradas.map({entrada => entrada.banda()}).asSet()

    method gastoHistorico() = historialDeEntradas.map({entrada => entrada.precioFinal()}).sum()

    method aumentarAbono(){
        abono.aumentar()
    } 
}

object fan{
    method aplicarDescuento(entrada) = entrada.precioFinal()

    method esVip() = false

    method aumentar(){}
}

class Vip{
    // El descuento es un porcentaje
    var descuento
    var descuentoExtra = 0

    method aplicarDescuento(entrada) = entrada.precioFinal() * (1 - descuento - descuentoExtra) // Se le suma un 1%

    method esVip() = true

    method aumentar(){
        descuentoExtra += 0.01
    }
}

