Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEditGamepad2.LoadValues'
function LoadValues()
{
	local string UseKey;

	super.LoadValues();
	Sensitivity = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("GET", "Postal2Game.P2Player JoySensitivity")));
	SensitivitySlider = __NFUN_147__(11, __NFUN_251__(int(__NFUN_171__(Sensitivity, 5.0000000)), 1, 10));
	MoveSenseSlider.SetValue(float(SensitivitySlider), true);
	ResponsivenessX = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("GET", "Postal2Game.P2Player LookSensitivityX")));
	ResponsivenessSliderX.SetValue(__NFUN_246__(__NFUN_171__(__NFUN_175__(ResponsivenessX, 1.0000000), 10.0000000), 1.0000000, 10.0000000));
	ResponsivenessY = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("GET", "Postal2Game.P2Player LookSensitivityY")));
	ResponsivenessSliderY.SetValue(__NFUN_246__(__NFUN_171__(__NFUN_175__(ResponsivenessY, 1.0000000), 10.0000000), 1.0000000, 10.0000000));
	UseKey = aBindings[0].astrKeys[0];
	useBinding = GetPlayerOwner().ConsoleCommand(__NFUN_168__("KEYBINDING", UseKey));
	GetSliderValues(useBinding, SpeedBase, DeadZone, Invert);
	MoveSpeedSlider.SetValue(SpeedBase, true);
	MoveDeadZoneSlider.SetValue(__NFUN_171__(DeadZone, float(10)), true);
	MoveInvertCheckbox.SetValue(__NFUN_154__(Invert, -1));
	UseKey = aBindings[1].astrKeys[0];
	useBinding = GetPlayerOwner().ConsoleCommand(__NFUN_168__("KEYBINDING", UseKey));
	GetSliderValues(useBinding, SpeedBase, DeadZone, Invert);
	StrafeSpeedSlider.SetValue(SpeedBase, true);
	StrafeDeadZoneSlider.SetValue(__NFUN_171__(DeadZone, float(10)), true);
	StrafeInvertCheckbox.SetValue(__NFUN_154__(Invert, -1));
	UseKey = aBindings[2].astrKeys[0];
	useBinding = GetPlayerOwner().ConsoleCommand(__NFUN_168__("KEYBINDING", UseKey));
	GetSliderValues(useBinding, SpeedBase, DeadZone, Invert);
	LookYSpeedSlider.SetValue(SpeedBase, true);
	LookYDeadZoneSlider.SetValue(__NFUN_171__(DeadZone, float(10)), true);
	LookYInvertCheckbox.SetValue(__NFUN_154__(Invert, -1));
	UseKey = aBindings[3].astrKeys[0];
	useBinding = GetPlayerOwner().ConsoleCommand(__NFUN_168__("KEYBINDING", UseKey));
	GetSliderValues(useBinding, SpeedBase, DeadZone, Invert);
	LookXSpeedSlider.SetValue(SpeedBase, true);
	LookXDeadZoneSlider.SetValue(__NFUN_171__(DeadZone, float(10)), true);
	LookXInvertCheckbox.SetValue(__NFUN_154__(Invert, -1));
	return;
}
