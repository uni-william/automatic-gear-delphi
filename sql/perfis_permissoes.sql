select * from usuarios;
select * from perfis;
select * from permissoes;

select *
from usuarios u
inner join usuario_perfil up on u.id = up.usuario_id
inner join perfis p on up.perfil_id = p.id

insert into usuario_perfil values(1, 1);


insert into perfil_permissao
select 1, p.id
from permissoes p

select *
from perfis p
inner join perfil_permissao pp on p.id = pp.perfil_id
inner join permissoes pe on pp.permissao_id = pe.id