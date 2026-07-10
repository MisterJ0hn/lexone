update contrato set cliente_id = null;

ALTER TABLE `contrato` DROP FOREIGN KEY `FK_66696523DE734E51`; 
ALTER TABLE `contrato` ADD CONSTRAINT `FK_66696523DE734E51` 
FOREIGN KEY (`cliente_id`) 
REFERENCES `cliente`(`id`) 
ON DELETE RESTRICT ON UPDATE RESTRICT;

update contrato 
set cliente_id = (select id 
                from cliente 
                where cliente.contrato_id = contrato.id);

ALTER TABLE `contrato` DROP `nombre`, 
DROP `email`, 
DROP `telefono`, 
DROP `rut`, 
DROP `clave_unica`, 
DROP `sexo`, 
DROP `telefono_recado`, 
DROP `direccion`;

delete from usuario where usuario_tipo_id = 9;
