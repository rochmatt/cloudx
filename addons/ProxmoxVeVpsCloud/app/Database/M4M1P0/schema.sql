--
-- `#prefix#Proxies`
--
CREATE TABLE IF NOT EXISTS `#prefix#Proxies` (
    `id` int(11) NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `host` varchar(255) NOT NULL,
    `api_key` varchar(255) NOT NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=#charset# DEFAULT COLLATE #collation#;