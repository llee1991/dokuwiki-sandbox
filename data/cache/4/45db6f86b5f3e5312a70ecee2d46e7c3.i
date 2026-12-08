a:6:{i:0;a:3:{i:0;s:14:"document_start";i:1;a:0:{}i:2;i:0;}i:1;a:3:{i:0;s:6:"header";i:1;a:3:{i:0;s:15:"Change Requests";i:1;i:2;i:2;i:1;}i:2;i:1;}i:2;a:3:{i:0;s:12:"section_open";i:1;a:1:{i:0;i:2;}i:2;i:1;}i:3;a:3:{i:0;s:6:"plugin";i:1;a:4:{i:0;s:10:"data_table";i:1;a:13:{s:7:"classes";s:0:"";s:5:"limit";i:0;s:10:"dynfilters";b:0;s:9:"summarize";b:0;s:10:"rownumbers";b:0;s:12:"sepbyheaders";b:0;s:7:"headers";a:7:{i:0;s:2:"ID";i:1;s:4:"Date";i:2;s:4:"Time";i:3;s:9:"Requester";i:4;s:11:"Change Type";i:5;s:6:"System";i:6;s:8:"Location";}s:6:"widths";a:0:{}s:6:"filter";a:1:{i:0;a:6:{s:3:"key";s:8:"%pageid%";s:5:"value";s:19:"'config:requests:%'";s:7:"compare";s:4:"LIKE";s:7:"colname";s:8:"%pageid%";s:4:"type";s:4:"page";s:5:"logic";s:3:"AND";}}s:4:"cols";a:7:{s:8:"%pageid%";a:6:{s:7:"colname";s:8:"%pageid%";s:5:"multi";b:0;s:3:"key";s:8:"%pageid%";s:7:"origkey";s:8:"%pageid%";s:5:"title";s:5:"Title";s:4:"type";s:4:"page";}s:4:"date";a:6:{s:7:"colname";s:4:"Date";s:5:"multi";b:0;s:3:"key";s:4:"date";s:7:"origkey";s:4:"Date";s:5:"title";s:4:"Date";s:4:"type";s:0:"";}s:4:"time";a:6:{s:7:"colname";s:4:"Time";s:5:"multi";b:0;s:3:"key";s:4:"time";s:7:"origkey";s:4:"Time";s:5:"title";s:4:"Time";s:4:"type";s:0:"";}s:9:"requester";a:6:{s:7:"colname";s:9:"Requester";s:5:"multi";b:0;s:3:"key";s:9:"requester";s:7:"origkey";s:9:"Requester";s:5:"title";s:9:"Requester";s:4:"type";s:0:"";}s:10:"changetype";a:6:{s:7:"colname";s:10:"ChangeType";s:5:"multi";b:0;s:3:"key";s:10:"changetype";s:7:"origkey";s:10:"ChangeType";s:5:"title";s:10:"ChangeType";s:4:"type";s:0:"";}s:14:"affectedsystem";a:6:{s:7:"colname";s:14:"AffectedSystem";s:5:"multi";b:0;s:3:"key";s:14:"affectedsystem";s:7:"origkey";s:14:"AffectedSystem";s:5:"title";s:14:"AffectedSystem";s:4:"type";s:0:"";}s:12:"sitelocation";a:6:{s:7:"colname";s:12:"SiteLocation";s:5:"multi";b:0;s:3:"key";s:12:"sitelocation";s:7:"origkey";s:12:"SiteLocation";s:5:"title";s:12:"SiteLocation";s:4:"type";s:0:"";}}s:4:"sort";a:2:{i:0;s:9:"%lastmod%";i:1;s:4:"DESC";}s:3:"sql";s:1026:"SELECT " " || pages.page, GROUP_CONCAT_DISTINCT(" " || T1.value,'
'), GROUP_CONCAT_DISTINCT(" " || T2.value,'
'), GROUP_CONCAT_DISTINCT(" " || T3.value,'
'), GROUP_CONCAT_DISTINCT(" " || T4.value,'
'), GROUP_CONCAT_DISTINCT(" " || T5.value,'
'), GROUP_CONCAT_DISTINCT(" " || T6.value,'
')
                FROM (
                    SELECT DISTINCT pages.pid AS pid
                    FROM pages 
                    WHERE 1 = 1 AND pages.page LIKE 'config:requests:%'
                ) AS W1
                 LEFT JOIN data AS T1 ON T1.pid = W1.pid AND T1.key = 'date' LEFT JOIN data AS T2 ON T2.pid = W1.pid AND T2.key = 'time' LEFT JOIN data AS T3 ON T3.pid = W1.pid AND T3.key = 'requester' LEFT JOIN data AS T4 ON T4.pid = W1.pid AND T4.key = 'changetype' LEFT JOIN data AS T5 ON T5.pid = W1.pid AND T5.key = 'affectedsystem' LEFT JOIN data AS T6 ON T6.pid = W1.pid AND T6.key = 'sitelocation'
                LEFT JOIN pages ON W1.pid=pages.pid
                GROUP BY W1.pid
                ORDER BY pages.lastmod DESC";s:9:"cur_param";a:0:{}}i:2;i:5;i:3;s:233:"---- datatable ----
cols    : %pageid%, Date, Time, Requester, ChangeType, AffectedSystem, SiteLocation
headers : ID, Date, Time, Requester, Change Type, System, Location
filter  : %pageid%~config:requests:*
sort    : ^%lastmod%
----";}i:2;i:31;}i:4;a:3:{i:0;s:13:"section_close";i:1;a:0:{}i:2;i:267;}i:5;a:3:{i:0;s:12:"document_end";i:1;a:0:{}i:2;i:267;}}