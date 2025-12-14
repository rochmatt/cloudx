INSERT INTO `#prefix#IpServers` (`ip_id`, `sid`) SELECT `id`, `sid` FROM `#prefix#Ip` addon_ips WHERE NOT EXISTS
    (SELECT id FROM `#prefix#IpServers` ip_servers WHERE ip_servers.ip_id = addon_ips.id);
    INSERT INTO `#prefix#IpNodes` (`ip_id`, `node`) SELECT `id`, `node` FROM `#prefix#Ip` addon_ips WHERE NOT EXISTS
    (SELECT id FROM `#prefix#IpNodes` ip_nodes WHERE ip_nodes.ip_id = addon_ips.id);