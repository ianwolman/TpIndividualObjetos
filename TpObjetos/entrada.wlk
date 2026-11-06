

class Entrada{
    const property banda
    const fecha
    var impuesto 

    method precioFinal() = 1000 + impuesto

    method esDelAnioPasado() = fecha.year() == new Date().year() - 1
}
