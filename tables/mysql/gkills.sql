CREATE TABLE %dbpre%gkills (
  gk_match int(10) unsigned NOT NULL default 0,
  gk_killer int(11) NOT NULL default 0,
  gk_victim int(11) NOT NULL default 0,
  gk_time int(10) unsigned NOT NULL default 0,
  gk_kweapon int(11) NOT NULL default 0,
  gk_vweapon int(11) NOT NULL default 0,
  gk_kteam int(11) NOT NULL default 0,
  gk_vteam int(11) NOT NULL default 0,
  KEY gk_gnum (gk_match)
) ENGINE=MyISAM;
