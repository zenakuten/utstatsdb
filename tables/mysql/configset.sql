CREATE TABLE %dbpre%configset (
  cnfs_num int(11) NOT NULL default 0,
  title_msg text NOT NULL,
  title_msgDesc varchar(150) NOT NULL default '',
  UNIQUE KEY cnfs_num (cnfs_num)
) ENGINE=MyISAM;

INSERT INTO %dbpre%configset VALUES(0,'Welcome to UTStatsDB.<br /><br />This site is running the Unreal Tournament local stats database program.<br />For more information on UTStatsDB visit the homepage at <a href=\"http://www.utstatsdb.com\">http://www.utstatsdb.com</a>.','Main page text.');
