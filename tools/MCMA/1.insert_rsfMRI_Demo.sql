-- insert new scan type for MCMA rsfMRI
INSERT INTO mri_scan_type (Scan_type) Values 
('rsfMRI-MCMA');

-- add selection criteria for new scan type
INSERT INTO mri_protocol (Scan_type, series_description_regex, MriProtocolGroupID)
VALUES
((SELECT ID FROM mri_scan_type WHERE Scan_type = 'rsfMRI-MCMA'),'RESTING STATE',1);
select * from mri_protocol;
-- bids_category
-- already have 'func'

-- use BIDS scan type for rsfMRI = 'bold' (already set up)
-- bids_scan_type

-- bids_scan_type_subcategory
-- already inserted as 'task-rest'

-- resting_state func_task-rest -> func/bold + task-rest
INSERT INTO bids_mri_scan_type_rel (MRIScanTypeID , BIDSCategoryID , BIDSScanTypeID, BIDSScanTypeSubCategoryID)
VALUES (
    (SELECT ID FROM mri_scan_type WHERE Scan_type = 'rsfMRI-MCMA'),
    (SELECT BIDSCategoryID FROM bids_category WHERE BIDSCategoryName='func'),
    (SELECT BIDSScanTypeID FROM bids_scan_type WHERE BIDSScanType='bold'),
    (SELECT BIDSScanTypeSubCategoryID FROM bids_scan_type_subcategory WHERE BIDSScanTypeSubCategory='task-rest')
);

-- insert the proper mri protocol group target for this new project ID for McMaster
insert into mri_protocol_group_target (MriProtocolGroupID, ProjectID)
values (1, (select ProjectID from Project where Name = 'McMaster'));