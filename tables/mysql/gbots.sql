CREATE TABLE %dbpre%gbots (
  gb_match int(10) unsigned NOT NULL default 0,
  gb_bot int(11) unsigned NOT NULL default 0,
  gb_skill int(11) NOT NULL default 0,
  gb_alertness float NOT NULL default 0,
  gb_accuracy float NOT NULL default 0,
  gb_aggressive float NOT NULL default 0,
  gb_strafing float NOT NULL default 0,
  gb_style float NOT NULL default 0,
  gb_tactics float NOT NULL default 0,
  gb_transloc float NOT NULL default 0,
  gb_reaction float NOT NULL default 0,
  gb_jumpiness float NOT NULL default 0,
  gb_favorite int(11) unsigned NOT NULL default 0,
  KEY gb_mbot (gb_match,gb_bot)
) ENGINE=MyISAM;
