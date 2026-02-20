select * from tabela_de_clientes;

select cpf, nome from tabela_de_clientes;

select * from tabela_de_clientes where cpf = '1471156710';

select * from tabela_de_clientes where nome = 'Petra Oliveira';

select * from tabela_de_produtos where preco_de_lista > 8.41;

select * from tabela_de_produtos where preco_de_lista between 8.40 and 8.42;

select * from tabela_de_produtos where sabor = 'Manga' or tamanho = '350ml'; 

select * from tabela_de_produtos where sabor = 'Manga' and tamanho = '350ml'; 

select * from tabela_de_produtos where not (sabor = 'Manga' or tamanho = '350ml'); 

select * from tabela_de_produtos where not (sabor = 'Manga' and tamanho = '350ml');