-- Sample queries supporting user tasks;

-- 01 Insert data into the database. Add Sabrina Chaney as an archives intern;
	INSERT INTO person VALUES (033,'Sabrina','Chaney','schan849@pratt.edu','000-000-0000');
	INSERT INTO employee VALUES (033,'09/15/2026');
	INSERT INTO work_role VALUES (015,'Archives Intern','Assists the head Archivist with duties relating to preservation, cataloging, and digitization');
	INSERT INTO work VALUES (033,005,015);

-- 02 Delete data from the database. Remove CNN as a vendor for raw video footage;
	DELETE FROM `vendor` WHERE vendorID = 4;

-- 03 Update existing data from the database. Update the preservation_copy for episode 001 to long-term offsite storage;
	UPDATE democracynow_v1.raw_camera_footage
	SET storageID = 001;
	WHERE rcfFileName = '20241023_Mamdani_CAM01';

-- 04 Join two or more tables. Join raw camera footage, location, and vendor tables to retrieve provenance info;
	SELECT
		r.rcfFileName AS 'Raw Camera File',
		r.footageDescription AS 'Footage Description',
		r.dateFilmed AS 'Date Filmed',
		v.organizationTitle AS 'Vendor Name',
		l.country,
		l.state_municipality,
		l.City_town
	FROM vendor v
	JOIN raw_camera_footage r
	ON v.vendorID = r.vendorID
	JOIN location l
	ON l.locationID = r.locationID;

-- 05 A view that satisfies one of your user needs. Create a view for episode credits;
	CREATE VIEW Credits
	AS
	SELECT
		e.episodeTitle,
		p.firstName,
		p.lastName,
		w.roleTitle,
		w.roleDescription
	FROM contribution c
	JOIN episode e
	ON e.episodeID = c.episodeID
	JOIN person p
	ON p.personID = c.personID
	JOIN work_role w
	ON w.roleID = c.roleID;

-- 06 A transaction. Delete all related data about the intern Sabrina Chaney from the database;
	BEGIN TRANSACTION;
		DECLARE @personID INT = 033;
		DELETE FROM contribution WHERE personID = @personID;
		DELETE FROM work WHERE personID = @personID;
		DELETE FROM employee WHERE personID = @personID;
		DELETE FROM person WHERE personID = @personID;
	COMMIT TRANSACTION;

-- 07 A trigger. Add an episode_log table and use a trigger to add a timestamp to logged episodes for auditing;
	CREATE TABLE episode_log (
		episodeID INT PRIMARY KEY,
		update_timestamp TIMESTAMP,
		FOREIGN KEY (episodeID) REFERENCES episode(episodeID)
	);
	
	CREATE TRIGGER add_timestamp
	AFTER INSERT ON episode
	FOR EACH ROW
	BEGIN
	INSERT INTO episode_log (episodeID, update_timestamp)
	VALUES (NEW.episodeID, CURRENT_TIMESTAMP);
	END;
	
	INSERT INTO episode VALUES (009,'test','test');
	
	DELETE FROM `episode_log` WHERE episodeID = 009;
	DELETE FROM `episode` WHERE episodeID = 009;

-- 08 A query with a subquery. Select the file name and file size of all of the raw camera footage files whose file size is greater than the average file size;
	SELECT
	r.rcfFileName,
	r.fileSizeKB
	FROM raw_camera_footage r
	WHERE fileSizeKB > (SELECT AVG(fileSizeKB) FROM raw_camera_footage);

-- 09 Use the contribution table to determine how many episodes Amy Goodman appeared in;
	SELECT personID = 001 AS 'Amy Goodman', COUNT(episodeID) AS 'Number Of Episodes' FROM contribution WHERE personID = 001;

-- 10 Determine how many episodes covered a specific subject;
	SELECT
		s.subjectName AS 'Subject',
		COUNT(*) AS 'Number of Episodes'
	FROM subject_heading s
	JOIN episode_subject e
	ON s.identifierLCSH = e.identifierLCSH
	WHERE e.identifierLCSH = 'sh85147765';
