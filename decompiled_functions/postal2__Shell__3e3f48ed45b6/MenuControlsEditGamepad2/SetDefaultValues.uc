Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEditGamepad2.SetDefaultValues'
function SetDefaultValues()
{
	local string UseKey;

	super.SetDefaultValues();
	Sensitivity = DefJoySensitivity;
	SensitivitySlider = __NFUN_147__(11, __NFUN_251__(int(__NFUN_171__(Sensitivity, 5.0000000)), 1, 10));
	MoveSenseSlider.SetValue(float(SensitivitySlider), true);
	ResponsivenessX = DefLookSensitivityX;
	ResponsivenessSliderX.SetValue(__NFUN_246__(__NFUN_171__(__NFUN_175__(ResponsivenessX, 1.0000000), 10.0000000), 1.0000000, 10.0000000));
	ResponsivenessY = DefLookSensitivityY;
	ResponsivenessSliderY.SetValue(__NFUN_246__(__NFUN_171__(__NFUN_175__(ResponsivenessY, 1.0000000), 10.0000000), 1.0000000, 10.0000000));
	SpeedBase = DefSpeedBase;
	DeadZone = DefDeadZone;
	Invert = 0;
	MoveSpeedSlider.SetValue(SpeedBase, true);
	MoveDeadZoneSlider.SetValue(__NFUN_171__(DeadZone, float(10)), true);
	MoveInvertCheckbox.SetValue(__NFUN_154__(Invert, -1));
	StrafeSpeedSlider.SetValue(SpeedBase, true);
	StrafeDeadZoneSlider.SetValue(__NFUN_171__(DeadZone, float(10)), true);
	StrafeInvertCheckbox.SetValue(__NFUN_154__(Invert, -1));
	LookYSpeedSlider.SetValue(SpeedBase, true);
	LookYDeadZoneSlider.SetValue(__NFUN_171__(DeadZone, float(10)), true);
	LookYInvertCheckbox.SetValue(__NFUN_154__(Invert, -1));
	LookXSpeedSlider.SetValue(__NFUN_174__(SpeedBase, float(1)), true);
	LookXDeadZoneSlider.SetValue(__NFUN_171__(DeadZone, float(10)), true);
	LookXInvertCheckbox.SetValue(__NFUN_154__(Invert, -1));
	return;
}
