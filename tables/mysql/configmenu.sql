CREATE TABLE %dbpre%configmenu (
  num int(11) unsigned NOT NULL auto_increment,
  url varchar(200) NOT NULL default '',
  descr varchar(30) NOT NULL default '',
  UNIQUE KEY num (num)
) ENGINE=MyISAM;
