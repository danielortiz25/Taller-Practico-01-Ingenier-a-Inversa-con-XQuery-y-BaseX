(:Reto 1:)

for $libro in /biblioteca/libro[@categoria = "programacion"]
where number ($libro/precio)>30
order by $libro/titulo descending
return
  <resultado>Título: {data($libro/titulo)} - Precio: {data($libro/precio)}
  </resultado>
 
(:Reto 2:)

let $autor := distinct-values(/biblioteca/libro/autor)
for $a in $autor
let $total := count (/biblioteca/libro[autor = $a])
where $total > 1
return
  <resultado>{ $a } - Total: { $total } Libros</resultado>
 
(:Reto 3:)
 
for $libro in /biblioteca/libro
let $pbl := count (/biblioteca/libro[publicacion>2022])
where $pbl 
return
  <il> {data($libro/titulo)} - {data($libro/precio)}€ </il>