ALTER TABLE `usuario` ADD `username_original` VARCHAR(180) NULL AFTER `username`;
UPDATE `usuario` SET `username_original` = `username` where estado=0;