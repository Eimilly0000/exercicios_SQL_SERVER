USE sistema_empresa

SELECT * FROM users
SELECT * FROM users_has_projects
SELECT * FROM projects

--O username de aparecido (usar o nome como condição de mudança) está feio, mudar para
--Rh_cido
UPDATE users
SET username = 'Rh_cido'
WHERE Nome= 'Aparecido'

--- Mudar o password do username Rh_maria (usar o username como condição de mudança)
--para 888@*, mas a condição deve verificar se o password dela ainda é 123mudar
UPDATE users 
SET senha = '888@*'
WHERE username = 'Rh_maria'

--O user de id 2 não participa mais do projeto 10002, removê-lo da associativa
DELETE FROM users_has_projects
WHERE users_ID = 2

-- Fazer uma consulta que retorne id, nome, email, username e caso a senha seja diferente de
--123mudar, mostrar ******** (8 asteriscos), caso contrário, mostrar a própria senha.
SELECT users.ID, users.Nome, users.email, users.username,
CASE
	WHEN(users.senha) = '123mudar'
	THEN '*******'
	ELSE users.senha
END as senha
FROM users;

--- Considerando que o projeto 10001 durou 15 dias, fazer uma consulta que mostre o nome do
--projeto, descrição, data, data_final do projeto realizado por usuário de e-mail
--aparecido@empresa.com
SELECT projects.Nome, projects.descricao, projects.dataa
FROM projects
INNER JOIN users_has_projects
ON users_has_projects.users_ID = projects_ID
INNER JOIN users
ON users.ID = users_has_projects.users_ID
WHERE users.email = 'aparecido@empresa.com'

--Fazer uma consulta que retorne o nome e o email dos usuários que estão envolvidos no
--projeto de nome Auditoria
SELECT users.Nome, users.email
FROM users
INNER JOIN users_has_projects
ON users.ID = users_has_projects.projects_ID
INNER JOIN projects
ON projects.ID = users_has_projects.projects_ID
WHERE projects.Nome = 'Auditoria'

--- Considerando que o custo diário do projeto, cujo nome tem o termo Manutenção, é de 79.85
--e ele deve finalizar 16/09/2014, consultar, nome, descrição, data, data_final e custo_total do
--projeto
SELECT
    projects.Nome , projects.descricao, projects.dataa,
	'2014-09-16' AS data_final,
    DATEDIFF(DAY, projects.dataa, '2014-09-16') * 79.85 AS custo_total
FROM projects
WHERE projects.Nome LIKE 'Manutenção';