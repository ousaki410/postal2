Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEditGamepad.LoadValues'
function LoadValues()
{
	local float SpeedX;

	super.LoadValues();
	SpeedX = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("GET", "UWindow.JoyMouseInteraction XJoyMult")));
	SpeedY = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("GET", "UWindow.JoyMouseInteraction YJoyMult")));
	XDeadZone = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("GET", "UWindow.JoyMouseInteraction XDeadZone")));
	YDeadZone = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("GET", "UWindow.JoyMouseInteraction YDeadZone")));
	// End:0x13E
	if(__NFUN_176__(SpeedX, float(0)))
	{
		bXInvert = true;
		SpeedX = __NFUN_169__(SpeedX);
	}
	// End:0x160
	if(__NFUN_176__(SpeedY, float(0)))
	{
		bYInvert = true;
		SpeedY = __NFUN_169__(SpeedY);
	}
	MouseYSpeedSlider.SetValue(SpeedY, true);
	MouseYDeadZoneSlider.SetValue(YDeadZone, true);
	MouseYInvertCheckbox.SetValue(bYInvert);
	MouseXSpeedSlider.SetValue(SpeedX, true);
	MouseXDeadZoneSlider.SetValue(XDeadZone, true);
	MouseXInvertCheckbox.SetValue(bXInvert);
	return;
}
