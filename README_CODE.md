

  var t = document.getElementById("time");
  t.textContent = t.textContent.slice(0, -3);


  var colu = document.getElementById("col5");
  colu.textContent = colu.textContent.slice(0, -3);

  __________________


  var col5 = parseFloat(document.getElementById('col5').value).slice(1);

var col6 = parseFloat(document.getElementById('col6').value);

var result = (col5+col6)/2;
document.getElementById('col7').value = result.toExponential(2).toUpperCase();


  var t = document.getElementById("time");
  t.textContent = t.textContent.slice(0, -3);


var hola = col5.slice(1);
document.getElementById('col5').value = hola


  console.log(document.getElementById('col5').value.slice(2))
