CREATE TABLE %dbpre%mwkills (
  mwk_num int(11) unsigned NOT NULL auto_increment,
  mwk_map int(11) unsigned NOT NULL default 0,
  mwk_weapon int(11) unsigned NOT NULL default 0,
  mwk_kills int(11) unsigned NOT NULL default 0,
  mwk_deaths int(11) unsigned NOT NULL default 0,
  mwk_held int(11) unsigned NOT NULL default 0,
  mwk_suicides int(11) unsigned NOT NULL default 0,
  UNIQUE KEY mwk_num (mwk_num),
  KEY mwk_mapwp (mwk_map,mwk_weapon)
) ENGINE=MyISAM;
