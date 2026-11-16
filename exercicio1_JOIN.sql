USE sistema_empresa;

SELECT * FROM users
SELECT * FROM users_has_projects
SELECT * FROM projects

SELECT users.ID,users.email, users.Nome, projects.ID, projects.Nome, projects.descricao, projects.dataa
FROM users
INNER JOIN users_has_projects
    ON users.ID = users_has_projects.users_ID
INNER JOIN projects
    ON users_has_projects.projects_ID = projects.ID
WHERE projects.Nome = 'Re-folha';
/* conectei a tab associativa, para q os ids se encontrassem.*/

SELECT projects.Nome
FROM projects
LEFT JOIN users_has_projects
    ON users_has_projects.projects_ID = projects.ID
WHERE users_has_projects.projects_ID IS NULL;
/* name dos projects q não tem users*/

SELECT users.Nome
FROM users
LEFT JOIN users_has_projects
 ON users_has_projects.users_ID = users.ID
 WHERE users_has_projects.users_ID IS NULL;
/* users que não tem projects*/