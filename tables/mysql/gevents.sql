CREATE TABLE %dbpre%gevents (
  ge_num bigint(12) unsigned NOT NULL auto_increment,
  ge_match int(10) unsigned NOT NULL default 0,
  ge_plr int(11) NOT NULL default 0,
  ge_event int(11) unsigned NOT NULL default 0,
  ge_time int(10) unsigned NOT NULL default 0,
  ge_length int(10) unsigned NOT NULL default 0,
  ge_quant int(11) NOT NULL default 0,
  ge_reason int(11) unsigned NOT NULL default 0,
  ge_opponent int(11) NOT NULL default 0,
  ge_item int(11) unsigned NOT NULL default 0,
  UNIQUE KEY ge_num (ge_num),
  KEY ge_gnumev (ge_match,ge_event,ge_num),
  KEY ge_kstype (ge_event,ge_match,ge_plr,ge_time)
) ENGINE=MyISAM;
