-- LCA Stream | Catálogo selecionado de 100 filmes
-- Baseado no DOCX catalogo_filmes_poster_sql(1).docx.
-- Os 87 registros existentes preservam os dados do documento.
-- Os 13 títulos ausentes foram completados editorialmente.
-- Poster fica NULL por enquanto; os pôsteres serão vinculados na próxima etapa.
-- As notas dos 13 filmes adicionados ficam NULL: não foram fornecidas no documento.
-- Script não apaga tabelas nem registros existentes; pode ser executado novamente.

START TRANSACTION;

CREATE TEMPORARY TABLE tmp_catalogo_lca (
  ordem INT NOT NULL,
  titulo VARCHAR(150) NOT NULL,
  sinopse TEXT,
  genero VARCHAR(50) NOT NULL,
  ano YEAR,
  classificacao VARCHAR(10),
  nota DECIMAL(5,2) NULL,
  diretor VARCHAR(150) NOT NULL,
  PRIMARY KEY (ordem)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO tmp_catalogo_lca
(ordem, titulo, sinopse, genero, ano, classificacao, nota, diretor)
VALUES
(1, 'Clerks', 'Dois funcionários de uma loja passam um dia inteiro conversando sobre relacionamentos, trabalho e os absurdos da vida.', 'Comédia', 1994, '16 anos', 7.70, 'Kevin Smith'),
(2, 'Following', 'Um escritor começa a seguir desconhecidos pelas ruas de Londres e acaba envolvido em uma trama criminosa.', 'Suspense', 1998, '14 anos', 7.40, 'Christopher Nolan'),
(3, 'The Station Agent', 'Um homem que deseja viver isolado acaba construindo amizades inesperadas em uma pequena cidade.', 'Drama', 2003, '14 anos', 7.60, 'Tom McCarthy'),
(4, 'Short Term 12', 'Uma cuidadora de adolescentes vulneráveis enfrenta seus próprios traumas enquanto tenta ajudar os jovens sob sua responsabilidade.', 'Drama', 2013, '14 anos', 7.90, 'Destin Daniel Cretton'),
(5, 'Blue Valentine', 'Um casal relembra o início de seu relacionamento enquanto enfrenta a deterioração do casamento.', 'Drama', 2010, '18 anos', 7.30, 'Derek Cianfrance'),
(6, 'Tangerine', 'Uma trabalhadora sexual percorre Los Angeles durante a véspera de Natal em busca de respostas sobre seu relacionamento.', 'Drama', 2015, '18 anos', 7.10, 'Sean Baker'),
(7, 'Projeto Flórida', 'Uma menina vive aventuras com seus amigos enquanto sua mãe enfrenta dificuldades para sobreviver próximo à Disney World.', 'Drama', 2017, '16 anos', 7.60, 'Sean Baker'),
(8, 'Locke', 'Durante uma viagem de carro, um homem recebe ligações que ameaçam destruir sua vida pessoal e profissional.', 'Drama', 2013, '12 anos', 7.10, 'Steven Knight'),
(9, 'Enterrado Vivo', 'Um motorista acorda dentro de um caixão subterrâneo e precisa encontrar uma maneira de escapar.', 'Suspense', 2010, '14 anos', 7.00, 'Rodrigo Cortés'),
(10, 'O Culpado', 'Um atendente de emergência recebe uma ligação desesperada e tenta salvar uma mulher sem sair de seu posto.', 'Suspense', 2018, '14 anos', 7.50, 'Gustav Möller'),
(11, 'Exam', 'Oito candidatos participam de uma seleção misteriosa na qual precisam responder a uma pergunta aparentemente simples.', 'Suspense', 2009, '14 anos', 6.70, 'Stuart Hazeldine'),
(12, 'The Battery', 'Dois sobreviventes de um apocalipse zumbi atravessam estradas desertas enquanto enfrentam conflitos pessoais.', 'Terror', 2012, '16 anos', 6.30, 'Jeremy Gardner'),
(13, 'Bellflower', 'Dois amigos constroem armas e veículos improvisados enquanto suas vidas pessoais começam a desmoronar.', 'Drama', 2011, '18 anos', 6.40, 'Evan Glodell'),
(14, 'The Dirties', 'Dois estudantes planejam produzir um filme sobre colegas que praticam bullying, mas a situação começa a tomar um rumo perigoso.', 'Drama', 2013, '16 anos', 6.70, 'Matt Johnson'),
(15, 'Ink', 'Uma entidade misteriosa invade o mundo dos sonhos enquanto forças sobrenaturais disputam o destino de uma criança.', 'Fantasia', 2009, '14 anos', 6.80, 'Jamin Winans'),
(16, 'Monstros', 'Um jornalista acompanha uma jovem durante uma viagem por uma região contaminada por criaturas extraterrestres.', 'Ficção científica', 2010, '14 anos', 6.40, 'Gareth Edwards'),
(17, 'Another Earth', 'Após uma descoberta astronômica, uma jovem tenta reconstruir sua vida enquanto uma segunda Terra aparece no céu.', 'Ficção científica', 2011, '12 anos', 6.90, 'Mike Cahill'),
(18, 'Safety Not Guaranteed', 'Uma jornalista investiga um homem que publicou um anúncio procurando alguém para viajar no tempo.', 'Comédia', 2012, '12 anos', 6.90, 'Colin Trevorrow'),
(19, 'Resolution', 'Um homem tenta ajudar seu melhor amigo a abandonar as drogas, mas acontecimentos estranhos começam a surgir em uma cabana isolada.', 'Terror', 2012, '16 anos', 6.30, 'Justin Benson'),
(20, 'A Ghost Story', 'Após morrer em um acidente, um homem retorna como um fantasma e observa o passar do tempo enquanto sua companheira segue a vida.', 'Drama', 2017, '12 anos', 6.80, 'David Lowery'),
(21, 'The Rider', 'Um jovem caubói enfrenta o fim de sua carreira após sofrer um grave acidente durante uma competição.', 'Drama', 2017, '14 anos', 7.40, 'Chloé Zhao'),
(22, 'Columbus', 'Dois desconhecidos desenvolvem uma amizade enquanto conversam sobre arquitetura, família e as escolhas da vida.', 'Drama', 2017, 'Livre', 7.20, 'Kogonada'),
(23, 'The Puffy Chair', 'Dois irmãos e a namorada de um deles fazem uma viagem para buscar uma poltrona antiga comprada pela internet.', 'Comédia', 2005, '14 anos', 6.50, 'Jay Duplass e Mark Duplass'),
(24, 'Thunder Road', 'Um policial tenta reconstruir sua vida pessoal e profissional após a morte de sua mãe.', 'Drama', 2018, '16 anos', 7.00, 'Jim Cummings'),
(25, 'Coerência', 'Durante um jantar entre amigos, um fenômeno astronômico provoca acontecimentos inexplicáveis.', 'Ficção científica', 2013, '12 anos', 7.20, 'James Ward Byrkit'),
(26, 'Primer', 'Dois engenheiros descobrem acidentalmente uma maneira de viajar no tempo.', 'Ficção científica', 2004, 'Livre', 6.70, 'Shane Carruth'),
(27, 'O Homem da Terra', 'Um professor revela aos colegas que vive há milhares de anos e nunca envelhece.', 'Ficção científica', 2007, '12 anos', 7.80, 'Richard Schenkman'),
(28, 'Moon: O Outro Lado da Lua', 'Um astronauta que trabalha sozinho em uma base lunar começa a questionar sua realidade.', 'Ficção científica', 2009, '10 anos', 7.80, 'Duncan Jones'),
(29, 'Vivarium', 'Um casal fica preso em um bairro artificial onde todas as casas parecem iguais.', 'Ficção científica', 2019, '14 anos', 5.90, 'Lorcan Finnegan'),
(30, 'The Vast of Night', 'Dois jovens operadores de rádio investigam um misterioso sinal que surge durante uma noite.', 'Ficção científica', 2019, '12 anos', 6.70, 'Andrew Patterson'),
(31, 'Europa Report', 'Uma equipe de astronautas investiga uma possível forma de vida em uma das luas de Júpiter.', 'Ficção científica', 2013, '12 anos', 6.40, 'Sebastián Cordero'),
(32, 'Timecrimes', 'Um homem entra acidentalmente em um experimento temporal e provoca uma sequência de paradoxos.', 'Ficção científica', 2007, '16 anos', 7.10, 'Nacho Vigalondo'),
(33, 'The Endless', 'Dois irmãos retornam a uma comunidade misteriosa onde passaram parte da infância.', 'Ficção científica', 2017, '16 anos', 6.50, 'Justin Benson e Aaron Moorhead'),
(34, 'Blue Ruin', 'Um homem solitário retorna à sua cidade natal para executar uma vingança que acaba saindo do controle.', 'Suspense', 2013, '16 anos', 7.10, 'Jeremy Saulnier'),
(35, 'Atividade Paranormal', 'Um casal instala câmeras em casa para registrar acontecimentos inexplicáveis durante a noite.', 'Terror', 2007, '14 anos', 6.30, 'Oren Peli'),
(36, 'Interestelar', 'Um grupo de astronautas atravessa um buraco de minhoca em busca de um novo lar para a humanidade.', 'Ficção científica', 2014, '10 anos', 8.70, 'Christopher Nolan'),
(37, 'A Origem', 'Um especialista em espionagem invade sonhos para implantar uma ideia na mente de alguém.', 'Ficção científica', 2010, '14 anos', 8.80, 'Christopher Nolan'),
(38, 'Blade Runner 2049', 'Um policial descobre um segredo capaz de mudar a relação entre humanos e replicantes.', 'Ficção científica', 2017, '14 anos', 8.00, 'Denis Villeneuve'),
(39, 'Blade Runner: O Caçador de Androides', 'Um caçador de androides recebe a missão de encontrar máquinas que vivem entre humanos.', 'Ficção científica', 1982, '14 anos', 8.10, 'Ridley Scott'),
(40, 'A Chegada', 'Uma linguista tenta estabelecer comunicação com misteriosas naves alienígenas que chegam à Terra.', 'Ficção científica', 2016, '10 anos', 7.90, 'Denis Villeneuve'),
(41, '2001: Uma Odisseia no Espaço', 'Uma missão espacial revela a existência de um misterioso artefato extraterrestre.', 'Ficção científica', 1968, 'Livre', 8.30, 'Stanley Kubrick'),
(42, 'De Volta para o Futuro', 'Um adolescente viaja acidentalmente ao passado utilizando uma máquina do tempo.', 'Ficção científica', 1985, 'Livre', 8.50, 'Robert Zemeckis'),
(43, 'Ex Machina', 'Um programador participa de um experimento envolvendo uma inteligência artificial extremamente avançada.', 'Ficção científica', 2014, '16 anos', 7.70, 'Alex Garland'),
(44, 'Gattaca: A Experiência Genética', 'Um homem geneticamente considerado inferior desafia uma sociedade que seleciona pessoas pelo DNA.', 'Ficção científica', 1997, '12 anos', 7.70, 'Andrew Niccol'),
(45, 'Filhos da Esperança', 'Em um futuro sem nascimentos, um homem precisa proteger a primeira mulher grávida em muitos anos.', 'Ficção científica', 2006, '16 anos', 7.90, 'Alfonso Cuarón'),
(46, 'Akira', 'Em uma Tóquio futurista, um jovem motociclista desenvolve poderes psíquicos perigosos.', 'Ficção científica', 1988, '18 anos', 8.00, 'Katsuhiro Otomo'),
(47, 'Ghost in the Shell', 'Uma ciborgue policial investiga um hacker capaz de invadir mentes humanas.', 'Ficção científica', 1995, '14 anos', 7.90, 'Mamoru Oshii'),
(48, 'Aniquilação', 'Uma bióloga entra em uma região misteriosa onde as leis da natureza parecem não funcionar.', 'Ficção científica', 2018, '16 anos', 6.80, 'Alex Garland'),
(49, 'O Enigma de Outro Mundo', 'Uma equipe de pesquisadores na Antártida enfrenta uma criatura alienígena capaz de imitar seres vivos.', 'Ficção científica', 1982, '16 anos', 8.20, 'John Carpenter'),
(50, 'Contato', 'Uma cientista recebe sinais de uma civilização extraterrestre e tenta provar sua descoberta.', 'Ficção científica', 1997, 'Livre', 7.50, 'Robert Zemeckis'),
(51, 'Minority Report: A Nova Lei', 'Um policial de uma unidade que prevê crimes acaba acusado de um assassinato futuro.', 'Ficção científica', 2002, '14 anos', 7.60, 'Steven Spielberg'),
(52, 'Eu, Robô', 'Um detetive investiga um crime que pode ter sido cometido por um robô.', 'Ficção científica', 2004, '12 anos', 7.10, 'Alex Proyas'),
(53, 'O Exterminador do Futuro', 'Uma máquina assassina viaja ao passado para impedir o nascimento do futuro líder da resistência humana.', 'Ficção científica', 1984, '14 anos', 8.10, 'James Cameron'),
(54, 'Predestinado', 'Um agente temporal viaja entre diferentes momentos para impedir crimes e acaba envolvido em uma missão que desafia sua própria identidade.', 'Ficção científica', 2014, '16 anos', NULL, 'Michael Spierig e Peter Spierig'),
(55, 'Distrito 9', 'Um agente do governo passa por uma transformação após entrar em contato com uma tecnologia alienígena.', 'Ficção científica', 2009, '16 anos', 7.90, 'Neill Blomkamp'),
(56, 'Um Sonho de Liberdade', 'Dois homens desenvolvem uma amizade enquanto enfrentam décadas de injustiça dentro de uma prisão.', 'Drama', 1994, '16 anos', 9.30, 'Frank Darabont'),
(57, 'O Poderoso Chefão', 'O patriarca de uma família mafiosa precisa lidar com disputas de poder e o futuro de seus negócios.', 'Drama', 1972, '14 anos', 9.20, 'Francis Ford Coppola'),
(58, 'O Poderoso Chefão: Parte II', 'A história acompanha a ascensão de um jovem Vito Corleone e os desafios enfrentados por seu filho Michael.', 'Drama', 1974, '14 anos', 9.00, 'Francis Ford Coppola'),
(59, 'À Espera de um Milagre', 'Um guarda prisional conhece um condenado à morte que possui um dom extraordinário.', 'Drama', 1999, '16 anos', 8.60, 'Frank Darabont'),
(60, 'Clube da Luta', 'Um homem insatisfeito com sua vida conhece um sujeito carismático e cria um clube de luta clandestino.', 'Drama', 1999, '18 anos', 8.80, 'David Fincher'),
(61, 'Forrest Gump', 'Um homem simples presencia acontecimentos históricos enquanto vive uma jornada extraordinária.', 'Drama', 1994, '14 anos', 8.80, 'Robert Zemeckis'),
(62, 'Parasita', 'Uma família em situação financeira difícil passa a trabalhar para uma família rica, mas a convivência entre as duas revela tensões e segredos.', 'Drama', 2019, '16 anos', NULL, 'Bong Joon-ho'),
(63, 'Whiplash: Em Busca da Perfeição', 'Um jovem baterista enfrenta um professor extremamente exigente em busca da excelência musical.', 'Drama', 2014, '12 anos', 8.50, 'Damien Chazelle'),
(64, 'O Pianista', 'Durante a Segunda Guerra Mundial, um pianista judeu luta para sobreviver à ocupação nazista em Varsóvia.', 'Drama', 2002, '14 anos', NULL, 'Roman Polanski'),
(65, 'Réquiem para um Sonho', 'Quatro pessoas têm suas vidas destruídas pela obsessão e pelo vício.', 'Drama', 2000, '18 anos', 8.30, 'Darren Aronofsky'),
(66, 'Manchester à Beira-Mar', 'Um homem retorna à cidade natal após uma tragédia familiar e precisa enfrentar seu passado.', 'Drama', 2016, '14 anos', 7.80, 'Kenneth Lonergan'),
(67, 'A Caça', 'Um professor passa a enfrentar o julgamento de sua comunidade após uma acusação inesperada.', 'Drama', 2012, '14 anos', 8.30, 'Thomas Vinterberg'),
(68, 'Incêndios', 'Dois irmãos descobrem segredos perturbadores sobre a história de sua mãe após sua morte.', 'Drama', 2010, '16 anos', 8.30, 'Denis Villeneuve'),
(69, 'O Quarto de Jack', 'Uma mãe cria seu filho em cativeiro e tenta ajudá-lo a descobrir o mundo exterior.', 'Drama', 2015, '14 anos', 8.10, 'Lenny Abrahamson'),
(70, 'Moonlight: Sob a Luz do Luar', 'Um jovem enfrenta questões de identidade, família e pertencimento ao longo de diferentes fases da vida.', 'Drama', 2016, '16 anos', 7.40, 'Barry Jenkins'),
(71, '12 Homens e uma Sentença', 'Doze jurados precisam decidir o destino de um jovem acusado de assassinato.', 'Drama', 1957, 'Livre', 9.00, 'Sidney Lumet'),
(72, 'Sociedade dos Poetas Mortos', 'Um professor inspira seus alunos a questionar padrões e buscar seus próprios caminhos.', 'Drama', 1989, '12 anos', 8.10, 'Peter Weir'),
(73, 'Beleza Americana', 'Um homem em crise passa a questionar sua rotina, seus desejos e sua família.', 'Drama', 1999, '18 anos', 8.30, 'Sam Mendes'),
(74, 'O Show de Truman', 'Um homem descobre que sua vida aparentemente normal pode ser um programa de televisão.', 'Drama', 1998, 'Livre', 8.20, 'Peter Weir'),
(75, 'Birdman', 'Um ator conhecido por interpretar um super-herói tenta recuperar sua relevância artística ao preparar uma peça na Broadway.', 'Drama', 2014, '16 anos', NULL, 'Alejandro González Iñárritu'),
(76, 'O Cavaleiro das Trevas', 'Batman enfrenta o Coringa, um criminoso que mergulha Gotham no caos.', 'Ação', 2008, '12 anos', 9.00, 'Christopher Nolan'),
(77, 'Gladiador', 'Um general romano busca vingança após perder sua família e seu império.', 'Ação', 2000, '14 anos', 8.50, 'Ridley Scott'),
(78, 'Mad Max: Estrada da Fúria', 'Em um mundo desértico, sobreviventes lutam por liberdade contra um tirano.', 'Ação', 2015, '16 anos', 8.10, 'George Miller'),
(79, 'Logan', 'Em um futuro no qual os mutantes estão quase extintos, Logan precisa proteger uma jovem que possui habilidades extraordinárias.', 'Ação', 2017, '16 anos', NULL, 'James Mangold'),
(80, 'John Wick', 'Um assassino aposentado retorna ao mundo do crime após uma tragédia pessoal.', 'Ação', 2014, '16 anos', 7.40, 'Chad Stahelski'),
(81, 'Dredd', 'Em uma cidade dominada pelo crime, um juiz policial precisa enfrentar uma perigosa organização criminosa em um enorme edifício.', 'Ação', 2012, '18 anos', NULL, 'Pete Travis'),
(82, 'Matrix', 'Um programador descobre que a realidade humana é uma simulação controlada por máquinas.', 'Ação', 1999, '12 anos', 8.70, 'Lana Wachowski e Lilly Wachowski'),
(83, 'Kill Bill: Volume 1', 'Uma assassina busca vingança contra antigos companheiros que tentaram matá-la.', 'Ação', 2003, '18 anos', 8.20, 'Quentin Tarantino'),
(84, 'Os Infiltrados', 'Um policial e um criminoso infiltrado tentam descobrir as identidades um do outro.', 'Ação', 2006, '16 anos', 8.50, 'Martin Scorsese'),
(85, 'Sicario: Terra de Ninguém', 'Uma agente do FBI participa de uma operação contra cartéis de drogas na fronteira mexicana.', 'Ação', 2015, '16 anos', 7.70, 'Denis Villeneuve'),
(86, 'Drive', 'Um dublê e motorista que trabalha como piloto de fuga se envolve em um plano criminoso para ajudar uma família.', 'Crime', 2011, '16 anos', NULL, 'Nicolas Winding Refn'),
(87, 'Os Suspeitos', 'Após o desaparecimento de duas meninas, um pai desesperado e um detetive seguem caminhos diferentes em busca de respostas.', 'Suspense', 2013, '16 anos', NULL, 'Denis Villeneuve'),
(88, 'Ilha do Medo', 'Um agente federal investiga o desaparecimento de uma paciente em um hospital psiquiátrico situado em uma ilha isolada.', 'Suspense', 2010, '16 anos', NULL, 'Martin Scorsese'),
(89, 'Oldboy', 'Após passar anos em cativeiro sem saber o motivo, um homem é libertado e inicia uma busca por respostas e vingança.', 'Suspense', 2003, '18 anos', NULL, 'Park Chan-wook'),
(90, 'História de um Casamento', 'Um casal enfrenta uma separação dolorosa enquanto tenta preservar a relação com o filho.', 'Drama', 2019, '14 anos', 7.90, 'Noah Baumbach'),
(91, 'Brilho Eterno de uma Mente sem Lembranças', 'Depois do fim de um relacionamento, um homem descobre que sua antiga companheira passou por um procedimento para apagar as lembranças que tinha dele.', 'Ficção científica', 2004, '14 anos', NULL, 'Michel Gondry'),
(92, 'Antes do Amanhecer', 'Dois jovens que se conhecem durante uma viagem de trem decidem passar uma noite caminhando e conversando por Viena.', 'Romance', 1995, '12 anos', NULL, 'Richard Linklater'),
(93, 'O Grande Truque', 'Dois mágicos rivais entram em uma disputa obsessiva para superar um ao outro.', 'Drama', 2006, '12 anos', 8.50, 'Christopher Nolan'),
(94, 'Cisne Negro', 'Uma bailarina conquista o papel principal em uma produção de O Lago dos Cisnes e passa a lidar com a pressão e a rivalidade que cercam a montagem.', 'Drama', 2010, '16 anos', NULL, 'Darren Aronofsky'),
(95, 'Paris, Texas', 'Um homem reaparece após anos desaparecido e tenta reconstruir sua relação com a família.', 'Drama', 1984, '14 anos', 8.10, 'Wim Wenders'),
(96, 'Central do Brasil', 'Uma professora aposentada acompanha um menino em uma viagem pelo interior do Brasil em busca de seu pai.', 'Drama', 1998, '12 anos', 8.00, 'Walter Salles'),
(97, 'Tropa De Elite', 'Um capitão do BOPE enfrenta os desafios de combater o tráfico de drogas no Rio de Janeiro enquanto procura um substituto para deixar a linha de frente.', 'Ação', 2007, '16 anos', 8.00, 'José Padilha'),
(98, 'Into The Wild', 'Após abandonar sua vida confortável, um jovem decide viajar pelos Estados Unidos em busca de liberdade e autoconhecimento, tendo como destino final as paisagens selvagens do Alasca.', 'Drama', 2007, '12 anos', 8.00, 'Seann Penn'),
(99, 'Ela', 'Um homem solitário desenvolve uma relação emocional com um sistema operacional inteligente.', 'Ficção científica', 2013, '14 anos', 8.00, 'Spike Jonze'),
(100, 'A Outra Metade', 'Um casal participa de uma experiência que coloca à prova seus sentimentos e a percepção que possuem um do outro.', 'Ficção científica', 2014, '14 anos', 7.00, 'Charlie McDowell');

-- 1) Insere apenas conteúdos que ainda não existem pelo título.
INSERT INTO conteudos (titulo, sinopse, tipo, ano_lancamento, classificacao, poster)
SELECT t.titulo, t.sinopse, 'Filme', t.ano, t.classificacao, NULL
FROM tmp_catalogo_lca t
WHERE NOT EXISTS (
  SELECT 1 FROM conteudos c
  WHERE LOWER(TRIM(c.titulo)) = LOWER(TRIM(t.titulo))
);

-- 2) Garante que gêneros e diretores existam.
INSERT INTO generos (nome)
SELECT DISTINCT t.genero
FROM tmp_catalogo_lca t
WHERE NOT EXISTS (
  SELECT 1 FROM generos g
  WHERE LOWER(TRIM(g.nome)) = LOWER(TRIM(t.genero))
);

INSERT INTO diretores (nome)
SELECT DISTINCT t.diretor
FROM tmp_catalogo_lca t
WHERE NOT EXISTS (
  SELECT 1 FROM diretores d
  WHERE LOWER(TRIM(d.nome)) = LOWER(TRIM(t.diretor))
);

-- 3) Cria os relacionamentos filme-gênero e filme-diretor.
INSERT IGNORE INTO conteudo_generos (conteudo_id, genero_id)
SELECT c.id, g.id
FROM tmp_catalogo_lca t
JOIN conteudos c ON LOWER(TRIM(c.titulo)) = LOWER(TRIM(t.titulo))
JOIN generos g ON LOWER(TRIM(g.nome)) = LOWER(TRIM(t.genero));

INSERT IGNORE INTO conteudo_diretores (conteudo_id, diretor_id)
SELECT c.id, d.id
FROM tmp_catalogo_lca t
JOIN conteudos c ON LOWER(TRIM(c.titulo)) = LOWER(TRIM(t.titulo))
JOIN diretores d ON LOWER(TRIM(d.nome)) = LOWER(TRIM(t.diretor));

-- 4) Registra as notas fornecidas no catálogo original.
-- Os 13 títulos adicionados não recebem nota inventada.
INSERT INTO avaliacoes_externas (conteudo_id, fonte, nota)
SELECT c.id, 'Catalogo LCA', t.nota
FROM tmp_catalogo_lca t
JOIN conteudos c ON LOWER(TRIM(c.titulo)) = LOWER(TRIM(t.titulo))
WHERE t.nota IS NOT NULL
  AND NOT EXISTS (
    SELECT 1 FROM avaliacoes_externas ae
    WHERE ae.conteudo_id = c.id AND ae.fonte = 'Catalogo LCA'
  );

DROP TEMPORARY TABLE tmp_catalogo_lca;

COMMIT;

-- Conferência: deve retornar 100 para o catálogo desta seleção.
SELECT COUNT(DISTINCT c.id) AS total_filmes_catalogo
FROM conteudos c
JOIN conteudo_generos cg ON cg.conteudo_id = c.id
JOIN conteudo_diretores cd ON cd.conteudo_id = c.id
WHERE c.tipo = 'Filme'
  AND c.titulo IN (
    'Clerks',
    'Following',
    'The Station Agent',
    'Short Term 12',
    'Blue Valentine',
    'Tangerine',
    'Projeto Flórida',
    'Locke',
    'Enterrado Vivo',
    'O Culpado',
    'Exam',
    'The Battery',
    'Bellflower',
    'The Dirties',
    'Ink',
    'Monstros',
    'Another Earth',
    'Safety Not Guaranteed',
    'Resolution',
    'A Ghost Story',
    'The Rider',
    'Columbus',
    'The Puffy Chair',
    'Thunder Road',
    'Coerência',
    'Primer',
    'O Homem da Terra',
    'Moon: O Outro Lado da Lua',
    'Vivarium',
    'The Vast of Night',
    'Europa Report',
    'Timecrimes',
    'The Endless',
    'Blue Ruin',
    'Atividade Paranormal',
    'Interestelar',
    'A Origem',
    'Blade Runner 2049',
    'Blade Runner: O Caçador de Androides',
    'A Chegada',
    '2001: Uma Odisseia no Espaço',
    'De Volta para o Futuro',
    'Ex Machina',
    'Gattaca: A Experiência Genética',
    'Filhos da Esperança',
    'Akira',
    'Ghost in the Shell',
    'Aniquilação',
    'O Enigma de Outro Mundo',
    'Contato',
    'Minority Report: A Nova Lei',
    'Eu, Robô',
    'O Exterminador do Futuro',
    'Predestinado',
    'Distrito 9',
    'Um Sonho de Liberdade',
    'O Poderoso Chefão',
    'O Poderoso Chefão: Parte II',
    'À Espera de um Milagre',
    'Clube da Luta',
    'Forrest Gump',
    'Parasita',
    'Whiplash: Em Busca da Perfeição',
    'O Pianista',
    'Réquiem para um Sonho',
    'Manchester à Beira-Mar',
    'A Caça',
    'Incêndios',
    'O Quarto de Jack',
    'Moonlight: Sob a Luz do Luar',
    '12 Homens e uma Sentença',
    'Sociedade dos Poetas Mortos',
    'Beleza Americana',
    'O Show de Truman',
    'Birdman',
    'O Cavaleiro das Trevas',
    'Gladiador',
    'Mad Max: Estrada da Fúria',
    'Logan',
    'John Wick',
    'Dredd',
    'Matrix',
    'Kill Bill: Volume 1',
    'Os Infiltrados',
    'Sicario: Terra de Ninguém',
    'Drive',
    'Os Suspeitos',
    'Ilha do Medo',
    'Oldboy',
    'História de um Casamento',
    'Brilho Eterno de uma Mente sem Lembranças',
    'Antes do Amanhecer',
    'O Grande Truque',
    'Cisne Negro',
    'Paris, Texas',
    'Central do Brasil',
    'Tropa De Elite',
    'Into The Wild',
    'Ela',
    'A Outra Metade'
  );
