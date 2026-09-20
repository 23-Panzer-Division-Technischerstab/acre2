#include "script_component.hpp"
/*
 * Author: ACRE2Team
 * Handles death of unit, primarily for handling local player death. Stops using all rack radios.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player] call acre_sys_rack_fnc_onPlayerKilled
 *
 * Public: No
 */

params ["_unit"];

if (hasInterface && {_unit == acre_player}) then {
    [] call FUNC(resetRackState);
};
