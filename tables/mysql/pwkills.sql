CREATE TABLE %dbpre%pwkills (
  pwk_num int(10) unsigned NOT NULL auto_increment,
  pwk_player int(11) unsigned NOT NULL default 0,
  pwk_weapon int(11) unsigned NOT NULL default 0,
  pwk_frags int(11) NOT NULL default 0,
  pwk_kills int(11) unsigned NOT NULL default 0,
  pwk_deaths int(11) unsigned NOT NULL default 0,
  pwk_held int(11) unsigned NOT NULL default 0,
  pwk_suicides int(11) unsigned NOT NULL default 0,
  pwk_fired int(10) unsigned NOT NULL default 0,
  pwk_hits int(10) unsigned NOT NULL default 0,
  pwk_damage int(10) unsigned NOT NULL default 0,
  UNIQUE KEY pwk_num (pwk_num),
  KEY pwk_plrwp (pwk_player,pwk_weapon)
) ENGINE=MyISAM;
