-- ===========================================================
-- Parche Base acore_world: Human Druid (Raza 1 / Clase 11)
-- ===========================================================

-- 1. Posición e información de inicio (Bosque de Elwynn, copiada de Guerrero Humano)
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 11;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`)
SELECT 1, 11, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`
FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 1 LIMIT 1;

-- 2. Barras de acción iniciales (Copiadas de Druida - Elfo de la Noche, sin Fusión con las sombras)
DELETE FROM `playercreateinfo_action` WHERE `race` = 1 AND `class` = 11;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`)
SELECT 1, 11, `button`, `action`, `type`
FROM `playercreateinfo_action`
WHERE `race` = 4 AND `class` = 11 AND `action` <> 58984;
-- Racial activa del Humano: Cada hombre por su cuenta (Every Man for Himself)
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(1, 11, 3, 59752, 0);

-- 3. Skills (competencia de armas de Druida para Humano: raceMask = 1, classMask = 1024)
DELETE FROM `playercreateinfo_skills`
WHERE `raceMask` = 1 AND `classMask` = 1024
  AND `skill` IN (136, 54, 160, 173, 473, 229, 162);

INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`) VALUES
(1, 1024, 136, 0, 'Human Druid - Staves'),
(1, 1024, 54,  0, 'Human Druid - Maces'),
(1, 1024, 160, 0, 'Human Druid - Two-Handed Maces'),
(1, 1024, 173, 0, 'Human Druid - Daggers'),
(1, 1024, 473, 0, 'Human Druid - Fist Weapons'),
(1, 1024, 229, 0, 'Human Druid - Polearms'),
(1, 1024, 162, 0, 'Human Druid - Unarmed');
