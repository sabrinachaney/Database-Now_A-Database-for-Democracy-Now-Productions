INSERT INTO democracynow_v1.department (departmentName,departmentDescription) VALUES
	 ('Admin','Handles finance and human resources for Democracy Now!’s internal and external staff.'),
	 ('Development','Handles fundraising and donor relations to ensure the financial longevity of Democracy Now!.'),
	 ('Video','Consists of the editing team and other staff that helps with the production of video'),
	 ('Technology','Maintains IT and systems management for Democracy Now!’s information infrastructure'),
	 ('Archive','Cataloging and preservation of Democracy Now!’s assets and legacy materials'),
	 ('Journalism','Includes on-camera talent, such as hosts, who are responsible for interviewing news program subjects'),
	 ('Digital','Responsible for maintaining Democracy Now! website and social media accounts');
INSERT INTO democracynow_v1.person (firstName,lastName,email,phoneNumber) VALUES
	 ('Amy','Goodman','ag001@dm.com','111-111-1111'),
	 ('Juan','Gonzalez','jg001@dm.com','222-222-2222'),
	 ('Nermeen','Shaikh','ns001@dm.com','333-333-3333'),
	 ('Julie','Crosby','jc001@dm.com','555-555-5555'),
	 ('Mike','Burke','mb001@dm.com','666-666-6666'),
	 ('Sam','Alcoff','sa001@dm.com','777-777-7777'),
	 ('Brendan','Allen','ba001@dm.com','888-888-8888'),
	 ('Tey-Marie','Astudillo','ta001@dm.com','999-999-9999'),
	 ('Ishmael','Daro','id001@dm.com','111-111-1112'),
	 ('Deena','Guzder','dg001@dm.com','222-222-2223');
INSERT INTO democracynow_v1.person (firstName,lastName,email,phoneNumber) VALUES
	 ('John','Hamilton','jh001@dm.com','333-333-3334'),
	 ('Zohran','Mamdani','mayorzohran@cityhall.nyc.gov','212-639-9675'),
	 ('Nathan','Schneider','ns@fake-email.com','121-212-2211'),
	 ('Mary Ellen','Marino','mem@fake-email.com','221-212-2211'),
	 ('Lorenzo','Serna','ls@fake-email.com','321-257-2211'),
	 ('Roseanna','Barr','rb@fake-email.com','421-019-2681'),
	 ('David','Graeber','dg@fake-email.com','521-712-2211'),
	 ('Jon','Gerberg','jg@fake-email.com','621-312-2281'),
	 ('Jane','Goodall','janeg@fake-email.com','721-212-2211'),
	 ('Linda','Sarsour','ls@fake-email.com','821-212-2611');
INSERT INTO democracynow_v1.person (firstName,lastName,email,phoneNumber) VALUES
	 ('Renee','Feltz','rf@fake-email.com','931-212-2211'),
	 ('Martyna','Starosta','ms@fake-email.com','941-236-2211'),
	 ('Nikkita','Oliver','no@fake-email.com','951-210-2236'),
	 ('E.D.','Mondainé','em@fake-email.com','961-200-8711');
INSERT INTO democracynow_v1.employee (personID,hireDate) VALUES
	 (1,'02/19/1996'),
	 (2,'02/19/1996'),
	 (3,'09/07/2011'),
	 (5,'12/25/2006'),
	 (6,'03/01/2011'),
	 (7,'03/01/2011'),
	 (8,'11/14/2011'),
	 (9,'09/03/2018'),
	 (10,'06/14/2007'),
	 (11,'01/14/2011');
INSERT INTO democracynow_v1.employee (personID,hireDate) VALUES
	 (12,'10/12/2010'),
	 (29,'01/14/2011'),
	 (30,'04/05/2012');
INSERT INTO democracynow_v1.work_role (roleTitle,roleDescription) VALUES
	 ('Host','The host acts as a news anchor that interviews guests and contextualizes current events for the viewer.'),
	 ('Executive Producer','A creative and operational leader who directs the program’s content, direction, and production.'),
	 ('Producer','Responsible for overseeing the creation, coordination, and delivery of the program’s daily news hour across TV, radio, and online platforms'),
	 ('Executive Director','Focuses on strategic, operational, and organizational planning.'),
	 ('News Director','Senior editorial leader responsible for overseeing the day‑to‑day operations of the program’s news production.'),
	 ('Editorial Director','Responsible for shaping the newsroom’s editorial strategy, content production, and public-facing messaging.'),
	 ('Social Media Manager','Responsible for managing and growing the organization’s online presence across multiple platforms'),
	 ('Co-Host','Senior journalist who shares the program’s lead hosting duties with the principal host.'),
	 ('Archivist','Responsible for preserving, organizing, and providing access to the organization’s historical collections.'),
	 ('Interviewee','A guest who is the subject of an interview on the news program.');
INSERT INTO democracynow_v1.work_role (roleTitle,roleDescription) VALUES
	 ('Independent Reporter','A contracted journalist responsible for covering a news story.'),
	 ('Field Reporter','A journalist responsible for covering a news story in the field, who visits civilians at a given location.'),
	 ('Cameraperson','A camera operator responsible for filming a news segment.'),
	 ('General Manager','An administrator responsible for managing day-to-day operations under the leadership of department directors.');
INSERT INTO democracynow_v1.`work` (personID,departmentID,roleID) VALUES
	 (1,6,1),
	 (9,3,3),
	 (12,3,3),
	 (29,3,3),
	 (5,2,4),
	 (11,3,5),
	 (6,3,6),
	 (10,7,7),
	 (2,6,8),
	 (3,6,8);
INSERT INTO democracynow_v1.`work` (personID,departmentID,roleID) VALUES
	 (8,5,9),
	 (7,6,12),
	 (30,3,13);
INSERT INTO democracynow_v1.subject_heading (identifierLCSH,subjectName) VALUES
	 ('sh2017004206','Protest camps'),
	 ('sh2023000618','Activism'),
	 ('sh85027037','Climatic changes'),
	 ('sh85041557','Elections'),
	 ('sh85147765','Women’s rights');
INSERT INTO democracynow_v1.episode (episodeTitle,broadcastDate) VALUES
	 ('dn2024-1023','10/23/2024'),
	 ('dn2011-1119','11/19/2011'),
	 ('dn2016-0114','01/14/2016'),
	 ('dn2017-0124','01/24/2017'),
	 ('dn2020-0727','07/27/2020');
INSERT INTO democracynow_v1.article (episodeID,articleURL,articleTitle,publishDate) VALUES
	 (1,'https://www.democracynow.org/2024/10/23/zohran_mamdani_nyc_mayor','Democratic Socialist Zohran Mamdani Enters NYC Race as Indicted Mayor Eric Adams Refuses to Resign','10/23/2024'),
	 (3,'https://www.democracynow.org/2011/9/19/occupy_wall_street_thousands_march_in','“Occupy Wall Street”: Thousands March in NYC Financial District, Set Up Protest Encampment','09/19/2011'),
	 (4,'https://www.democracynow.org/2016/1/14/jane_goodall_on_the_threat_of','Jane Goodall on the Threat of Animal Agriculture, GOP Climate Change Denial & Why She’s a Vegetarian','01/14/2016'),
	 (5,'https://www.democracynow.org/2017/1/24/amy_goodman_interviews_women_s_march','WATCH: Amy Goodman Interviews Women’s March Organizer Linda Sarsour, Now a Target of Islamophobic Attacks','01/24/2017'),
	 (8,'https://www.democracynow.org/2020/7/27/trump_federal_agents_seattle_portland','Seattle & Portland Activists: Protest Federal and City Police Crackdowns & Keep Focus on BLM Agenda','07/27/2020');
INSERT INTO democracynow_v1.episode_subject (episodeID,identifierLCSH) VALUES
	 (3,'sh2017004206'),
	 (8,'sh2023000618'),
	 (4,'sh85027037'),
	 (1,'sh85041557'),
	 (5,'sh85147765');
INSERT INTO democracynow_v1.contribution (personID,episodeID,roleID) VALUES
	 (1,1,1),
	 (1,3,1),
	 (1,4,1),
	 (1,5,1),
	 (1,8,1),
	 (7,1,3),
	 (7,4,3),
	 (7,8,3),
	 (9,1,3),
	 (9,8,3);
INSERT INTO democracynow_v1.contribution (personID,episodeID,roleID) VALUES
	 (11,1,3),
	 (11,3,3),
	 (11,4,3),
	 (11,8,3),
	 (12,1,3),
	 (12,8,3),
	 (25,3,3),
	 (5,1,4),
	 (6,1,6),
	 (6,4,6);
INSERT INTO democracynow_v1.contribution (personID,episodeID,roleID) VALUES
	 (6,8,6),
	 (10,1,7),
	 (10,8,7),
	 (2,1,8),
	 (2,4,8),
	 (2,8,8),
	 (3,1,8),
	 (3,4,8),
	 (3,8,8),
	 (8,1,9);
INSERT INTO democracynow_v1.contribution (personID,episodeID,roleID) VALUES
	 (8,3,9),
	 (8,4,9),
	 (8,5,9),
	 (8,8,9),
	 (19,1,10),
	 (21,3,10),
	 (22,3,10),
	 (23,3,10),
	 (24,3,10),
	 (26,4,10);
INSERT INTO democracynow_v1.contribution (personID,episodeID,roleID) VALUES
	 (27,5,10),
	 (31,8,10),
	 (32,8,10),
	 (20,3,11),
	 (7,3,12),
	 (5,4,14),
	 (5,8,14);
INSERT INTO democracynow_v1.location (country,state_municipality,City_town) VALUES
	 ('United States of America','New York','New York'),
	 ('France','Paris','Le Bourget'),
	 ('United States of America','District of Columbia','Washington, D.C.'),
	 ('United States of America','Oregon','Portland'),
	 ('United States of America','Washington','Seattle');
INSERT INTO democracynow_v1.vendor (organizationTitle) VALUES
	 ('Democracy Now!'),
	 ('Reuters'),
	 ('Associated Press'),
	 ('CNN'),
	 ('The New York Times');
INSERT INTO democracynow_v1.hardware_type (maximumSpace,medium) VALUES
	 ('12 TB','LTO Magnetic Tape'),
	 ('12 TB','OWC Mercury Elite Pro External Hard Drive'),
	 ('56 TB','On-site RAID Server'),
	 ('50 GB','Dual-layer rewritable optical disc'),
	 ('250 GB','Macintosh solid state drive');
INSERT INTO democracynow_v1.storage_location (hardwareID,storageDescription) VALUES
	 (1,'Long-term offsite storage. Expires in 5-10 years.'),
	 (2,'On-site archive. Serves as the staging drive before files are written to magnetic tape. For preservation copies only.'),
	 (3,'On-site storage for working files and backup copies. As storage limits are reached, files will move to the on-site archive.'),
	 (4,'On-site backup for XDCAM footage, created immediately after the live broadcast.'),
	 (5,'On-site computers used by the archival team. Acts as a terminal to connect to on-site RAID servers and cataloging software.');
INSERT INTO democracynow_v1.preservation_copy (hardwareID,dateWritten) VALUES
	 (1,'07/08/2022'),
	 (1,'12/11/2023'),
	 (1,'05/20/2024'),
	 (1,'04/13/2025'),
	 (1,'10/24/2026');
INSERT INTO democracynow_v1.collection (preservationID,storageID,collectionDescription) VALUES
	 (NULL,3,'Collection contains interview footage filmed in-studio at Democracy Now! from 2024 to 2025.'),
	 (1,1,'Collection contains field coverage filmed in New York City from 2010 to 2012.'),
	 (2,1,'Collection contains interview footage filmed at the Paris Climate Summit in 2015.'),
	 (3,1,'Collection contains field coverage of protests filmed in the year 2017.'),
	 (NULL,2,'Collection contains field coverage of protests filmed in the year 2020.');
INSERT INTO democracynow_v1.raw_camera_footage (rcfFileName,vendorID,locationID,collectionID,storageID,formatPhysical,formatDigital,formatDuration,formatEncoding,dateFilmed,footageDescription,fileSizeKB) VALUES
	 ('20110918_Occupy_FCAM01',1,1,2,1,'video/HDV','video/mp4','02:06:19','h264','2011-09-18','Footage filmed by a field reporter at the Occupy Wall Street protests in New York City.',15000000),
	 ('20160113_Goodall_FCAM01',1,2,3,1,NULL,'video/mpeg4','00:47:38','QuickTime','2016-01-13','Host Amy Goodman interviews Jane Goodall during the Paris Climate Summit in 2015.',10400000),
	 ('20170123_Sarsour_FCAM01',1,3,4,1,NULL,'video/mpeg4','00:34:21','XDCAM','2017-01-23','Host Amy Goodman interviews Linda Sarsour during the Women’s March on Washington in 2017.',738700),
	 ('20200725_SeattleProtest_FCAM01',3,5,5,2,NULL,'video/mov','00:14:03','QuickTime','2020-07-25','Associated Press stock footage of a protest against police brutality filmed in Seattle in 2020.',698334),
	 ('20200726_PortlandProtest_FCAM02',2,4,5,2,NULL,'video/mov','00:06:32','QuickTime','2020-07-26','Reuters stock footage of a protest against police brutality filmed in Portland in 2020.',28461),
	 ('20200727_Mondainé_ZOOM01',1,4,5,2,NULL,'video/mp4','00:43:12','h264','2020-07-27','Interview footage with E.D. Mondainé filmed via screen recording on Zoom regarding 2020 protests in Portland and Seattle.',94672),
	 ('20200727_Oliver_ZOOM01',1,5,5,2,NULL,'video/mp4','00:43:12','h264','2020-07-27','Interview footage with Nikkita Oliver filmed via screen recording on Zoom regarding 2020 protests in Portland and Seattle.',87922),
	 ('20241023_Mamdani_CAM01',1,1,1,3,NULL,'video/mpeg4','01:12:41','QuickTime','2024-10-23','Interview footage of Zohran Mamdani filmed in the Democracy Now! studio from the Camera 01 feed.',12000000);
INSERT INTO democracynow_v1.transcript (rcfFileName,storageID,transcriptFileName) VALUES
	 ('20241023_Mamdani_CAM01',3,'20241023_Mamdani_Transcript'),
	 ('20110918_Occupy_FCAM01',1,'20110918_Occupy_Transcript'),
	 ('20170123_Sarsour_FCAM01',1,'20170123_Sarsour_Transcript'),
	 ('20200727_Oliver_ZOOM01',2,'20200727_Oliver_Transcript'),
	 ('20200727_Mondainé_ZOOM01',2,'20200727_Mondainé_Transcript');
INSERT INTO democracynow_v1.episode_asset (collectionID,timecodeStart,timecodeEnd) VALUES
	 (1,'00:00:00','00:55:00'),
	 (2,'00:34:02','00:52:31'),
	 (3,'00:02:13','00:45:04'),
	 (4,'00:01:04','00:28:24'),
	 (5,'00:05:34','00:36:45');
