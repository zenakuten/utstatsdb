CREATE TABLE %dbpre%gitems (
  gi_match int(8) unsigned NOT NULL default 0,
  gi_item int(11) unsigned NOT NULL default 0,
  gi_plr int(11) NOT NULL default 0,
  gi_pickups int(11) unsigned NOT NULL default 0,
  KEY gi_gnumit (gi_match,gi_item)
) ENGINE=MyISAM;
