# ArtBeer | Gestão de vendas

Aplicativo Java Swing para Windows com autenticação por e-mail e senha no PostgreSQL. O painel permite consultar, inserir, alterar e excluir categorias, produtos, clientes, endereços, pedidos, itens de pedido, pagamentos e entregas. A ação Comprar registra a venda, reserva o estoque e cria os registros de pagamento Pix simulado e entrega na mesma transação.

## Preparar o banco

Use Java 17 ou superior e PostgreSQL. A integração foi testada com PostgreSQL 18.6. O driver JDBC está incluído em lib/postgresql.jar.

1. No pgAdmin, abra o Query Tool do banco que será usado. Para o banco existente artbeer_crud, vá direto ao passo 2. Apenas para uma instalação em banco vazio, execute sql/01_estrutura.sql antes de continuar.
2. Execute sql/02_login.sql como proprietário do esquema. Esse script adiciona a tabela de autenticação. O primeiro cadastro deve ser feito no aplicativo, inclusive para quem usava o login local de uma versão anterior.
3. Em Login/Group Roles do servidor, crie o papel artbeer_gestao com permissão de login e uma senha definida por você. Se o papel já existir, utilize-o. No banco escolhido, execute sql/03_permissoes.sql como proprietário das tabelas. Ele libera as operações de gestão nesse banco para o papel dedicado.
4. Na sua cópia de execução, copie conexao.exemplo.properties para conexao.local.properties. Preencha a senha do papel PostgreSQL. A URL padrão aponta para artbeer_crud na porta 5432. Se restaurou o banco com o nome artbeer_faculdade, altere o nome no fim da URL. Outra opção é definir ARTBEER_DB_URL, ARTBEER_DB_USER e ARTBEER_DB_PASSWORD no ambiente.
5. Execute iniciar.bat. No primeiro acesso escolha Criar conta, informe o e-mail autorizado do responsável e defina sua senha pessoal. Depois use Entrar. A conta fica disponível nas instalações configuradas para esse mesmo banco. Sair encerra o aplicativo.

## Arquivos do projeto

- src/artbeer contém a interface, o acesso JDBC e os modelos.
- sql contém a estrutura para instalações novas, a tabela de autenticação e as permissões.
- lib contém o driver PostgreSQL. GestaoVendas.jar é o aplicativo compilado.
- iniciar.bat executa o aplicativo. Para recompilar após editar as fontes, instale um JDK 17 ou superior e use compilar.bat.

## Publicação

A pasta de entrega contém o exemplo de configuração com senha em branco. Mantenha sua configuração pessoal na cópia local de execução. Para enviar pelo navegador, arraste todo o conteúdo da pasta de entrega para Upload files no GitHub.

## Verificação

A integração foi exercitada em PostgreSQL 18.6 isolado com o papel de aplicação: cadastro, bloqueio de e-mail não autorizado, cadastro duplicado, autenticação após nova conexão, rejeição de senha incorreta, quatro operações nas oito tabelas e registro de uma compra. O teste de compra usou Pix simulado.
