# Projeto final - Planeta do Senhor Kaio

Projeto final da disciplina de Introdução à Computação Gráfica (Prof. Davi Santos).

## O que o código faz

O programa mostra em 3D o planetinha do Senhor Kaiô (Dragon Ball), feito com OpenGL 2.1 e GLUT em C++.
O planeta é uma esfera verde com grama, uma estrada branca em volta, duas casas em forma de domo e várias árvores. Ele fica meio inclinado e flutuando em cima de um mar de nuvens amarelas, com o céu rosa.

Enquanto o programa roda:
- um carrinho fica dando voltas na estrada e as rodas dele giram
- o sol fica girando em volta do planeta, então o lado iluminado vai mudando
- as nuvens ficam subindo e descendo como ondas

Teclas:
- arrastar o mouse com o botão esquerdo: gira a câmera em volta do planeta
- seta para cima / seta para baixo: aproxima e afasta a câmera
- c: liga e desliga o passeio da câmera por uma curva de Bezier
- t: liga e desliga a textura de grama
- z: liga e desliga o z-buffer

## Imagem do programa

![print do programa](print.png)

## Como compilar e executar

Precisa do compilador g++ e do freeglut.

No Windows a gente usou o MSYS2. No terminal MSYS2 MINGW64 instala o freeglut com:

    pacman -S mingw-w64-x86_64-freeglut

Depois é só rodar o compilar.bat que está na pasta. Ele compila o planeta_kaio.cpp e copia a libfreeglut.dll para a pasta, aí dá para abrir o planeta_kaio.exe com dois cliques.

No Linux (precisa do freeglut3-dev):

    g++ planeta_kaio.cpp -o planeta_kaio -lGL -lGLU -lglut
    ./planeta_kaio

## Elementos de cada atividade prática

Aula 01 (Introdução ao OpenGL): a estrada é desenhada com GL_QUAD_STRIP e a porta e as janelas das casas com GL_POLYGON. O programa usa double buffer (glutSwapBuffers) e o mouse para mexer na cena.

Aula 02 (Visualização 3D): a câmera usa gluLookAt e gluPerspective. Também tem hierarquia de transformações com glPushMatrix e glPopMatrix: o planeta inclinado leva junto as casas, as árvores e o carro, e o carro leva junto as rodas (parecido com o braço do robô).

Aula 03 (Visibilidade): o z-buffer esconde o que está atrás do planeta. Com a tecla z dá para desligar e ver as árvores do outro lado aparecendo por cima. A estrada fica um pouco acima da esfera para não dar z-fighting.

Aula 04 (Iluminação e sombreamento): o sol é uma luz posicional (GL_LIGHT0) que gira em volta do planeta. A luz tem componente ambiente rosada para o lado escuro ficar com a cor do céu.

Aula 05 (Texturas): o planeta e a copa das árvores têm uma textura de grama gerada no código, com mipmap para não ficar serrilhado de longe. A tecla t liga e desliga.

Aula 06 (Curvas paramétricas): a câmera pode fazer um passeio em volta do planeta seguindo 4 curvas de Bezier cúbicas emendadas (o último ponto de uma é o primeiro da próxima).

## Principais problemas encontrados

- No começo a gente fez os domos das casas com superfície de Bezier (glMap2f), mas o topo ficava com a iluminação errada, porque ali os pontos de controle ficam todos no mesmo lugar e as normais saem estranhas. Trocamos por uma esfera meio enterrada no planeta.
- A estrada colada na esfera ficava piscando (z-fighting). Resolvemos deixando a estrada um pouco acima da superfície.
- A borda do mar de nuvens aparecia no meio da tela. Aumentamos bastante o tamanho da malha e o far do gluPerspective para a borda ficar lá no horizonte.
- Para colocar as casas, as árvores e o carro em pé em cima da esfera demorou para acertar as rotações. No fim ficou uma função (naSuperficie) que gira pela longitude e pela latitude e depois sobe até a superfície.
- No Windows, se o programa estiver aberto, o compilar.bat não consegue substituir o .exe. Tem que fechar antes de compilar de novo.

## O que pode ser melhorado

- O mar de nuvens de longe fica com umas faixas serrilhadas. Dava para usar neblina (GL_FOG) para as nuvens sumirem no horizonte, ou diminuir as ondas mais longe da câmera.
- Não tem sombra. Dava para fazer uma sombra simples projetando os objetos no chão com uma matriz de sombra.
- Dava para fazer os domos de Bezier funcionarem direito usando mais pedaços de superfície, para nenhum ficar com os pontos de controle juntos.
- O carro sempre anda na mesma velocidade. Dava para controlar ele pelo teclado.
- As casas poderiam ter textura própria (as listras do desenho original) carregando uma imagem.

## O que cada integrante fez

O código foi feito em 6 commits, e cada parte do planeta_kaio.cpp está marcada com o número do commit.

- Integrante 1: commits 1 e 2 - janela, câmera, planeta e iluminação do sol; animação do sol e controle da câmera com o mouse e as setas.
- Integrante 2: commits 3 e 4 - estrada, casas, árvores e a tecla do z-buffer; carro andando na estrada com as rodas girando.
- Integrante 3: commits 5 e 6 - textura de grama e mar de nuvens; passeio da câmera pela curva de Bezier.

Também fizemos juntos o README e a apresentação.
