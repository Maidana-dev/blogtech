#Reserva una ip publica para el NAT para poder salir a internet
resource "aws_eip" "nat" {
  #indica que se va a usar dentro de una vpc
  domain = "vpc"
}

#El NAT sirve como un traductor de direcciones
resource "aws_nat_gateway" "main" {
  #Le asigna una ip publica del recurso aws_eip
  allocation_id = aws_eip.nat.id
  #Aqui se define la id donde vivira el NAT, Tiene que ser 
  #Una sub net publica para tener salida directa a internet
  subnet_id     = aws_subnet.public[0].id
}

#Reglas para llegar a las direcciones, le dice que camino tomar para
#llegar a las direcciones ip
resource "aws_route_table" "private" {

  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.main.id
  }
}

#Asocia la subnet a la route table 
resource "aws_route_table_association" "preivate" {
  subnet_id      = aws_subnet.private[0].id
  route_table_id = aws_route_table.private.id
}


