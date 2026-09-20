#include "script_component.hpp"
/*
 * Author: ACRE2Team
 * Stops using all rack radios and removes the rack PFH. Used when the local player dies or changes unit, so no stale rack state (radios or PFH bound to the old unit) is left behind.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * [] call acre_sys_rack_fnc_resetRackState
 *
 * Public: No
 */

// Copy the radios and clear the arrays first. stopUsingRadio selects the next active radio from the player radio list, which includes these arrays.
private _radios = ACRE_ACCESSIBLE_RACK_RADIOS + ACRE_HEARABLE_RACK_RADIOS;
ACRE_ACCESSIBLE_RACK_RADIOS = [];
ACRE_HEARABLE_RACK_RADIOS = [];

{
    [_x] call EFUNC(sys_radio,stopUsingRadio);
} forEach _radios;

if (GVAR(rackPFH) != -1) then {
    [GVAR(rackPFH)] call CBA_fnc_removePerFrameHandler;
    TRACE_1("del rack PFH (reset)",GVAR(rackPFH));
    GVAR(rackPFH) = -1;
};
