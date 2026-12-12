#import "@preview/ctheorems:2.0.0": *
#show: thm-rules        
#import thm-themes.ams: *  
#import "@preview/simple-plot:1.2.0": plot
#show figure: set align(center)

#let A = 1.0
#let gamma1 = 0.08
#let nu1 = 5.0
#let nu2 = 4.0

#let env-exp(t) = A * calc.exp(-gamma1 * t)
#let env-beat(t) = env-exp(t) * calc.cos((nu1 - nu2) / 2 * t)
#let s(t) = env-beat(t) * calc.cos((nu1 + nu2) / 2 * t)

#show: thm-rules.with(
  qed-symbol: $square$,
)

#let ddot = math.dot.double

#let adjust(nums) = {
  if nums.len() == 0 {
    ()
  } else {
    (
      str(nums.at(0) - 1),
      ..nums.slice(1).map(str)
    )
  }
}

#let teorema = theorem.with(
  supplement: "Teorema",
  base: none,
  above: 1.2em
)

#let proposicao = proposition.with(
  supplement: "Proposição",
  base: none,
  above: 1.2em
)

#let lema = lemma.with(
  supplement: "Lema",
  base: none,
)

#let conjectura = conjecture.with(
  supplement: "Conjectura",
  base: none,
)

#let definicao = definition.with(
  supplement: "Definição",
  base: none,
)

#let corolario = corollary.with(
  supplement: "Corolário",
  counter: "Theorem",
  base: none,
)

#let exemplo = example.with(
  supplement: "Exemplo",
  counter: "Theorem",
  base: none,
)

#let problema = problem.with(
  supplement: "Problema",
  base: none,
)

#let prova = proof.with(
  supplement: "Prova",
  base: none,
  above: 1.2em
)


#set page(
  paper: "a4",
  margin: 1in,
)


#set text(
  size: 12pt,
  lang: "pt",
  region: "BR",
  font: "New Computer Modern",
)

#set par(justify: true, first-line-indent: 1.4em, spacing: 0.65em)

#show heading: set block(below: 1em)
#set heading(numbering: "1.")


#let salg = [$sigma$-álgebra]
#let lone(t) = [$L^1(#t)$]
#let Re = math.op("Re")
#let Im = math.op("Im")

// Document title
#title[
  Projeto 05 -- Batimentos e Identificação de Frequências
]

#v(1.5em)

= Equações Diferenciais

Para cada $i in {1, 2}$, temos a equação diferencial

$
  ddot(x)_i + omega_i^2 x_i = 0,
$

em que $omega_i = sqrt(k_i / m_i)$ é a frequência angular do
$i$-ésimo oscilador.

Fazendo $v_i = dot(x)_i$ e introduzindo o vetor de estado

$
  bold(X)_i (t) = mat(x_i (t); v_i (t)),
$

obtemos o sistema linear equivalente

$
  dot(bold(X))_i (t) = A_i bold(X)_i (t),
  quad
  A_i = mat(0, 1; -omega_i^2, 0).
$

O polinômio característico de $M_i$ é

$
  p_i(lambda)
  = det(lambda I - M_i)
  = lambda^2 + omega_i^2.
$

Portanto, os autovalores são

$
  lambda_1 = i omega_i,
  quad
  lambda_2 = -i omega_i.
$

Consideremos o autovalor $lambda_1 = i omega_i$. Um autovetor
associado é

$
  bold(v)_i = mat(1; i omega_i),
$

Assim, uma solução complexa do sistema é dada por

$
  bold(Z)_i (t)
  = e^(i omega_i t) mat(1; i omega_i).
$

Utilizando a identidade de Euler, podemos escrever

$
  bold(Z)_i (t)
  = mat(
    cos(omega_i t) + i sin(omega_i t);
    -omega_i sin(omega_i t) + i omega_i cos(omega_i t)
  ).
$

Como $M_i$ possui entradas reais, as partes real e imaginária de
$bold(Z)_i (t)$ também são soluções do sistema. Obtemos, portanto,
duas soluções reais:

$
  bold(X)_(i,1)(t)
  = Re(bold(Z)_i (t))
  = mat(
    cos(omega_i t);
    -omega_i sin(omega_i t)
  ),
$

$
  bold(X)_(i,2)(t)
  = Im(bold(Z)_i (t))
  = mat(
    sin(omega_i t);
    omega_i cos(omega_i t)
  ).
$

Além disso, essas soluções são linearmente independentes, pois

$
  det(bold(X)_(i,1)(t), bold(X)_(i,2)(t))
  = omega_i cos^2(omega_i t)
  + omega_i sin^2(omega_i t)
  = omega_i != 0.
$

Consequentemente, uma matriz fundamental do sistema é

$
  bold(X)_i (t) =
  mat(
    cos(omega_i t), sin(omega_i t);
    -omega_i sin(omega_i t), omega_i cos(omega_i t)
  ).
$

Sua determinante é $det(bold(X)_i (t)) = omega_i$. A matriz
fundamental principal, isto é, aquela que satisfaz
$bold(Phi)_i (0) = I$, é

$
  bold(Phi)_i (t) =
  mat(
    cos(omega_i t), sin(omega_i t) / omega_i;
    -omega_i sin(omega_i t), cos(omega_i t)
  ).
$

Portanto, para as condições iniciais
$x_i (0) = 0$ e $dot(x)_i (0) = 0$, temos

$
  bold(X)_i (t)
  = bold(Phi)_i (t) bold(X)_i (0)
  = mat(
    cos(omega_i t), sin(omega_i t) / omega_i;
    -omega_i sin(omega_i t), cos(omega_i t)
  ) mat(A; 0).
$

Tomando a primeira componente, concluímos que

$
  x_i (t) = A cos(omega_i t).
$

#strong[Relação entre os autovalores e as frequências]

Considerando os dois osciladores simultaneamente, podemos escrever
o sistema de primeira ordem na forma

$
  dot(bold(Y))(t) = A bold(Y)(t),
$

em que

$
  bold(Y)(t) = mat(x_1(t); v_1(t); x_2(t); v_2(t))
$

e

$
  M = mat(
    0, 1, 0, 0;
    -omega_1^2, 0, 0, 0;
    0, 0, 0, 1;
    0, 0, -omega_2^2, 0
  ).
$

O polinômio característico dessa matriz é

$
  p(lambda)
  = (lambda^2 + omega_1^2)(lambda^2 + omega_2^2).
$

Logo, seus autovalores são

$
  lambda = plus.minus i omega_1,
  quad
  lambda = plus.minus i omega_2.
$

Assim, as frequências angulares dos osciladores correspondem aos
módulos das partes imaginárias de seus respectivos autovalores.

= Superposição e batimentos

Se $b_1 = (omega_1 + omega_2)/2$ e $b_2 = (omega_1 - omega_2)/2$ temos que:

$ cases(b_1+b_2 = omega_i, b_1-b_2 = omega_2) $

Portando, temos que:

$ s(t) = x_1(t) + x_2(t) = A (cos(omega_1 t) + cos(omega_2 t))\ 
  = A (cos(b_1 t+ b_2 t) + cos(b_1t - b_2 t))\ = A(cos(b_1 t) cos (b_2 t) - sin (b_1 t) sin(b_2 t) + cos(b_1 t) cos (b_2 t) + sin (b_1 t) sin(b_2 t))\
  = 2A (cos(b_1 t) cos(b_2 t))
$
A oscilação rápida $cos((omega_1 + omega_2)\/2)$ define localmente como se comporta a oscilação. A envoltória lenta $2A cos((omega_1-omega_2)\/2)$ dita como a amplitude varia com o tempo. O módulo da envoltória é igual a:
$ 2 abs(A) abs(cos((omega_1-omega_2)/2 t)) $
Como $abs(cos(theta)) = abs(cos(theta + pi))$, temos que:
$ pi = (omega_1-omega_2)/2 T => T = (2 pi)/abs(omega_1 - omega_2) $


= Reconstrução de frequências

Definimos a frequência angular média e a diferença entre as
frequências por

$
  omega_m = (omega_1 + omega_2) / 2,
  quad
  Delta omega = abs(omega_1 - omega_2).
$

Supondo que $omega_2 > omega_1$, temos
$Delta omega = omega_2 - omega_1$. Portanto,

$
  2 omega_m = omega_1 + omega_2.
$

Subtraindo a diferença entre as frequências da soma, obtemos

$
  2 omega_m - Delta omega
  = omega_1 + omega_2 - (omega_2 - omega_1)
  = 2 omega_1.
$

Analogamente,

$
  2 omega_m + Delta omega
  = omega_1 + omega_2 + (omega_2 - omega_1)
  = 2 omega_2.
$

Logo, podemos recuperar as frequências individuais a partir da
frequência média e da diferença entre elas:

$
  omega_1 = omega_m - Delta omega / 2,
  quad
  omega_2 = omega_m + Delta omega / 2.
$

Pela seção anterior, sabemos que o período dos batimentos é

$
  T_("bat") = (2 pi) / (Delta omega).
$

Assim, medindo o intervalo de tempo entre dois máximos sucessivos
da envoltória, podemos estimar a diferença entre as frequências
angulares dos osciladores por

$
  Delta omega approx (2 pi) / T_("bat").
$

Por outro lado, a portadora $cos(omega_m t)$ possui frequência
angular $omega_m$ e período

$
  T_c = (2 pi) / omega_m.
$

Portanto, podemos estimar $omega_m$ medindo o período das
oscilações rápidas:

$
  omega_m approx (2 pi) / T_c.
$

Quando $Delta omega << omega_m$, temos
$T_("bat") >> T_c$. Isso significa que a envoltória varia muito
mais lentamente que a portadora, de modo que podemos observar
várias oscilações rápidas antes que a amplitude se altere
significativamente. Essa diferença permite estimar
$omega_m$ pelas oscilações rápidas e $Delta omega$ pelos
batimentos.

Com essas duas estimativas, podemos reconstruir as frequências
angulares individuais através das relações

$
  omega_1 approx (2 pi) / T_c - pi / T_("bat"),
  quad
  omega_2 approx (2 pi) / T_c + pi / T_("bat").
$

#strong[Frequência angular e frequência ordinária]

A frequência angular $omega$ mede a taxa de variação da fase
de uma oscilação, sendo expressa em radianos por segundo
(rad/s). Uma oscilação completa corresponde a uma variação
de $2 pi$ radianos na fase.

A frequência ordinária $f$, por sua vez, representa o número
de oscilações completas por unidade de tempo, sendo expressa
em hertz (Hz). Como uma oscilação completa corresponde a
$2 pi$ radianos, temos

$
  f = omega / (2 pi).
$

Consequentemente, para os dois osciladores,

$
  f_1 = omega_1 / (2 pi),
  quad
  f_2 = omega_2 / (2 pi).
$

Definindo a frequência média $f_m$ e a diferença entre as
frequências ordinárias $Delta f$ por

$
  f_m = (f_1 + f_2) / 2,
  quad
  Delta f = abs(f_1 - f_2),
$

obtemos, analogamente,

$
  f_1 = f_m - Delta f / 2,
  quad
  f_2 = f_m + Delta f / 2.
$

Além disso, como $Delta f = Delta omega / (2 pi)$, temos

$
  Delta f = 1 / T_("bat").
$

Assim, a frequência dos batimentos, medida em hertz, corresponde
à diferença entre as frequências ordinárias dos dois osciladores.

= Limites de identificabilidade
Se $omega_1 = omega_2 = omega$, temos que a soma $s$ é igual a:
$ s(t) = 2A cos(omega t) $
Logo é facil determinar a frequencia. Se o registro for muito curto, a estimativa de $Delta omega$ fica prejudicada, pois a estimamos baseado na equação
$ T_"bat" =(2 pi)/(Delta omega) $
Se $t_"obs" < T_"bat"$, a estimativa será imprecisa.

= Amortecimento:
Para resolver a EDO, observamos que o sistema é:

$ vec(dot(x), dot(v)) = mat(0,1; -omega_i^2, -2 gamma) vec(x, v) $

Como $gamma<min_() w_i$, os autovalores são:
$ lambda_(plus.minus) = -gamma plus.minus i sqrt(omega_i^2 - gamma^2) = -gamma plus.minus i nu_i$

Para $lambda_+ = -gamma + i nu_i$, um autovetor é $bold(u)_+ = mat(1, -gamma + i nu_i)^"T"$. Isso dá a solução complexa:
$ bold(z)(t) = e^((-gamma + i nu_i) t) vec(1, -gamma + i nu_i) = e^(-gamma t) (cos(nu_i t) + i sin(nu_i t)) vec(1, -gamma + i nu_i) $

Como a matriz é real, as partes real e imaginária de $bold(z)(t)$ são duas soluções reais linearmente independentes:
$ bold(y)_1(t) = Re(bold(z)(t)) = e^(-gamma t) vec(cos(nu_i t), -gamma cos(nu_i t) - nu_i sin(nu_i t)) $
$ bold(y)_2(t) = Im(bold(z)(t)) = e^(-gamma t) vec(sin(nu_i t), -gamma sin(nu_i t) + nu_i cos(nu_i t)) $

Fazendo uma combinação linear com $c_1, c_2 in RR$, obtemos a solução geral real:
$ x_i (t) = e^(-gamma t) (c_1 cos(nu_i t) + c_2 sin(nu_i t)) $

Usando as condições iniciais $x(0) = A$ e $v(0) = - gamma A$, temos:
$ c_1 = A, quad c_2 = 0 $

Logo, somando as duas soluções:

$ s (t) = A e^(-gamma t) (cos(nu_1 t) + cos(nu_2 t)) $

Apesar da envoltória decair, ela ainda apresenta máximos e mínimos de amplitude, como vemos na equação obtida pela mesma identidade trigonométrica da seção 1:

$ s (t) = A e^(-gamma t) cos((nu_1-nu_2)/2  t) cos((nu_1+nu_2)/2 t) $

#figure( plot(
  xmin: 0, xmax: 20,
  ymin: -1.1, ymax: 1.1,
  show-grid: "minor",
  // Signal
  (
    fn: s,
    stroke: blue + 1.2pt,
    samples: 500,
    label: $s(t)$,
  ),
  // Beat envelope: ± A e^(-γt) cos((ν₁ - ν₂)/2 · t)
  (
    fn: env-beat,
    stroke: stroke(paint: orange, thickness: 1pt, dash: "dashed"),
    samples: 300,
  ),
  (
    fn: t => -env-beat(t),
    stroke: stroke(paint: orange, thickness: 1pt, dash: "dashed"),
    samples: 300,
  ),
  // Exponential decay envelope: ± A e^(-γt)
  (
    fn: env-exp,
    stroke: stroke(paint: red, thickness: 1pt, dash: "dotted"),
    samples: 200,
    label: $A e^(-gamma t)$,
  ),
  (
    fn: t => -env-exp(t),
    stroke: stroke(paint: red, thickness: 1pt, dash: "dotted"),
    samples: 200,
  )
), caption:[Gráfico da Função #text(blue)[$s(t)$]])

= Energia

= Sinal conhecido e validação
