CREATE TABLE %dbpre%configlogs (
  num int(11) unsigned NOT NULL auto_increment,
  logpath varchar(200) NOT NULL default '',
  backuppath varchar(200) NOT NULL default '',
  prefix varchar(60) NOT NULL default '',
  chatprefix varchar(60) NOT NULL default '',
  chatrequire int(11) NOT NULL default 0,
  noport int(11) NOT NULL default 0,
  ftpserver varchar(100) NOT NULL default '',
  ftppath varchar(200) NOT NULL default '',
  passive int(11) NOT NULL default 1,
  alllogs int(11) NOT NULL default 1,
  ftpuser varchar(30) NOT NULL default '',
  ftppass varchar(30) NOT NULL default '',
  deftype int(11) NOT NULL default 0,
  defteam int(11) NOT NULL default 0,
  demoftppath varchar(200) NOT NULL default '',
  multicheck int(11) NOT NULL default 0,
  UNIQUE KEY num (num)
) ENGINE=MyISAM;

INSERT INTO %dbpre%configlogs (logpath,prefix) VALUES('./Logs/','Stats_');
#INSERT INTO %dbpre%configlogs (logpath,prefix) VALUES('./Logs/','Unreal.ngLog.');
