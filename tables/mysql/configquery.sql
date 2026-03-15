CREATE TABLE %dbpre%configquery (
  num int(11) unsigned NOT NULL auto_increment,
  server varchar(200) NOT NULL default '',
  port int(11) unsigned NOT NULL default 7777,
  type int(11) NOT NULL default 0,
  password varchar(40) NOT NULL default '',
  link varchar(200) NOT NULL default '',
  spectators int(11) NOT NULL default 1,
  bots int(11) NOT NULL default 1,
  UNIQUE KEY num (num)
) ENGINE=MyISAM;
