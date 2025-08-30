SELECT *
FROM images
INNER JOIN canonical_dives
	ON images.dive = canonical_dives.path
INNER JOIN laser_labels
    ON images.image_md5 = laser_labels.cksum
WHERE laser_labels.complete = TRUE
AND canonical_dives.path NOT IN (
	'2025-02-10 REEF Data Dump SMILE 6/102023_Alligator Dives/101823_Alligator/101823_Alligator_FSL03',
	'2025-02-10 REEF Data Dump SMILE 6/031424_Alligator_FSL01/031424_Alligator3_FSL01',
	'2025-02-10 REEF Data Dump SMILE 6/E4E Research Workspace Folders_Measured/Hogfish01_MolHITW_0926_080323',
	'2023-09-07 REEF Data Dump/080323_FSL-01 Photos/080323_0855_MolHITW',
	'2025-02-10 REEF Data Dump SMILE 6/102023_Alligator Dives/101923_Alligator/101923_Alligator_FSL02',
	'2025-02-10 REEF Data Dump SMILE 6/031424_Alligator_FSL02/031424_Alligator0_FSL02',
	'2024.06.20.REEF/08_2023/082923_Pool Calibration/082323_Slate_FSL02',
	'2024.06.20.REEF/112023_Alligator/111423_Alligator/111423_Alligator_FSL02/111423_Alligator 0_FSL02',
	'2025-02-10 REEF Data Dump SMILE 6/031424_Alligator_FSL01/031424_Alligator3_FSL01',
	'2025-02-10 REEF Data Dump SMILE 6/121123_Key Largo_Fred_Dylan/Fire Coral Cave/FSL-04',
	'2025-02-10 REEF Data Dump SMILE 6/031424_Alligator_FSL02/031424_Alligator3_FSL02',
	'2024.06.20.REEF/08_2023/082923_Pool Calibration/082923_Slate_FSL02',
	'drive-download-20240307T1050Z/.Trashes/501/082923_Pool Calibration/082323_Slate_FSL01',
	'2024.06.20.REEF/08_2023/082923_Pool Calibration/082323_Slate_FSL01',
	'2023-09-07 REEF Data Dump/080323_FSL-01 Photos/080323_1015_MolPeLe',
	'2025-02-10 REEF Data Dump SMILE 6/121123_Key Largo_Fred_Dylan/Paul''s Ledge/FSL-04',
	'2025-02-10 REEF Data Dump SMILE 6/031424_Alligator_FSL01/031424_Alligator3_FSL01',
	'2024.06.20.REEF/08_2023/082923_Pool Calibration/082323_Slate_FSL07',
	'drive-download-20240307T1050Z/.Trashes/501/082923_Pool Calibration/082323_Slate_FSL04',
	'2024.06.20.REEF/08_2023/082923_Pool Calibration/082323_Slate_FSL04',
	'drive-download-20240307T1050Z/.Trashes/501/082923_Pool Calibration/082329_Slate_FSL05',
	'2024.06.20.REEF/08_2023/082923_Pool Calibration/082329_Slate_FSL05',
	'2023-09-07 REEF Data Dump/080323_FSL-01 Photos/080323_1419_ConchReef',
	'2024.06.20.REEF/08_2023/082923_Pool Calibration/082323_Slate_FSL06',
	'2025-02-10 REEF Data Dump SMILE 6/E4E Research Workspace Folders_Measured/Hogfish01_ConchLed_1419_080323',
	'2023-09-07 REEF Data Dump/080323_FSL-01 Photos/080323_1419_ConchReef'
)


-- SELECT count(*)
-- FROM images
-- INNER JOIN canonical_dives
-- 	ON images.dive = canonical_dives.path
-- INNER JOIN laser_labels
--     ON images.image_md5 = laser_labels.cksum
-- WHERE laser_labels.complete = TRUE

-- SELECT count(*) 
-- FROM images
-- where laser_task_id IS NOT NULL;

-- SELECT images.image_md5, count(*)
-- FROM images
-- INNER JOIN canonical_dives
-- 	ON images.dive = canonical_dives.path
-- INNER JOIN laser_labels
--     ON images.image_md5 = laser_labels.cksum
-- WHERE laser_labels.complete = TRUE
-- AND canonical_dives.path NOT IN (
-- 	'2025-02-10 REEF Data Dump SMILE 6/102023_Alligator Dives/101823_Alligator/101823_Alligator_FSL03',
-- 	'2025-02-10 REEF Data Dump SMILE 6/031424_Alligator_FSL01/031424_Alligator3_FSL01',
-- 	'2025-02-10 REEF Data Dump SMILE 6/E4E Research Workspace Folders_Measured/Hogfish01_MolHITW_0926_080323',
-- 	'2023-09-07 REEF Data Dump/080323_FSL-01 Photos/080323_0855_MolHITW',
-- 	'2025-02-10 REEF Data Dump SMILE 6/102023_Alligator Dives/101923_Alligator/101923_Alligator_FSL02',
-- 	'2025-02-10 REEF Data Dump SMILE 6/031424_Alligator_FSL02/031424_Alligator0_FSL02',
-- 	'2024.06.20.REEF/08_2023/082923_Pool Calibration/082323_Slate_FSL02',
-- 	'2024.06.20.REEF/112023_Alligator/111423_Alligator/111423_Alligator_FSL02/111423_Alligator 0_FSL02',
-- 	'2025-02-10 REEF Data Dump SMILE 6/031424_Alligator_FSL01/031424_Alligator3_FSL01',
-- 	'2025-02-10 REEF Data Dump SMILE 6/121123_Key Largo_Fred_Dylan/Fire Coral Cave/FSL-04',
-- 	'2025-02-10 REEF Data Dump SMILE 6/031424_Alligator_FSL02/031424_Alligator3_FSL02',
-- 	'2024.06.20.REEF/08_2023/082923_Pool Calibration/082923_Slate_FSL02',
-- 	'drive-download-20240307T1050Z/.Trashes/501/082923_Pool Calibration/082323_Slate_FSL01',
-- 	'2024.06.20.REEF/08_2023/082923_Pool Calibration/082323_Slate_FSL01',
-- 	'2023-09-07 REEF Data Dump/080323_FSL-01 Photos/080323_1015_MolPeLe',
-- 	'2025-02-10 REEF Data Dump SMILE 6/121123_Key Largo_Fred_Dylan/Paul''s Ledge/FSL-04',
-- 	'2025-02-10 REEF Data Dump SMILE 6/031424_Alligator_FSL01/031424_Alligator3_FSL01',
-- 	'2024.06.20.REEF/08_2023/082923_Pool Calibration/082323_Slate_FSL07',
-- 	'drive-download-20240307T1050Z/.Trashes/501/082923_Pool Calibration/082323_Slate_FSL04',
-- 	'2024.06.20.REEF/08_2023/082923_Pool Calibration/082323_Slate_FSL04',
-- 	'drive-download-20240307T1050Z/.Trashes/501/082923_Pool Calibration/082329_Slate_FSL05',
-- 	'2024.06.20.REEF/08_2023/082923_Pool Calibration/082329_Slate_FSL05',
-- 	'2023-09-07 REEF Data Dump/080323_FSL-01 Photos/080323_1419_ConchReef',
-- 	'2024.06.20.REEF/08_2023/082923_Pool Calibration/082323_Slate_FSL06',
-- 	'2025-02-10 REEF Data Dump SMILE 6/E4E Research Workspace Folders_Measured/Hogfish01_ConchLed_1419_080323',
-- 	'2023-09-07 REEF Data Dump/080323_FSL-01 Photos/080323_1419_ConchReef'
-- )
-- GROUP BY images.image_md5
-- HAVING count(*) > 1

-- SELECT canonical_dives.path
-- FROM images
-- INNER JOIN canonical_dives
-- ON images.dive = canonical_dives.path
-- WHERE image_md5 = '97d293476982700ec09fb6d79d957e11'

-- SELECT COUNT(*) - COUNT(DISTINCT image_md5)
-- FROM images
-- where laser_task_id IS NOT NULL;

-- SELECT COUNT(DISTINCT image_md5) 
-- FROM images
-- where laser_task_id IS NOT NULL;

-- select count(*)
-- from laser_labels
-- where x > 4014 OR y > 3016