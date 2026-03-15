CREATE TABLE %dbpre%pitems (
  pi_plr int(11) unsigned NOT NULL default 0,
  pi_item int(11) unsigned NOT NULL default 0,
  pi_pickups int(11) unsigned NOT NULL default 0,
  KEY pi_plritm(pi_plr,pi_item)
) ENGINE=MyISAM;
