--
-- `#prefix#Logs`
--
CREATE TABLE IF NOT EXISTS `#prefix#Cache`
(
    `key` VARCHAR(255) NOT NULL,
    `data` MEDIUMBLOB NOT NULL,
    `valid_until` DATETIME DEFAULT null,
    `created_at` DATETIME DEFAULT null,
    `updated_at` DATETIME DEFAULT null,
    PRIMARY KEY( `key`)
) ENGINE=InnoDB DEFAULT CHARSET=#charset# DEFAULT COLLATE #collation#;

