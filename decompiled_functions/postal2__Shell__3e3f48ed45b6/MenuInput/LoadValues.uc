Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuInput.LoadValues'
function LoadValues()
{
	local float val;

	bUpdate = false;
	val = Sense2Slider(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerInput MouseSensitivity"))));
	SenseInGameSlider.SetValue(val);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController bSnapToLevel")));
	AutoSlopeCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerInput bInvertMouse")));
	InvertMouseCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.ViewportManager UseJoystick")));
	EnableJoystickCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.ViewportManager UseXboxJoystick")));
	EnableXJoystickCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.ViewportManager UseXboxJoystick")));
	EnableXJoystickCheckboxLinux.SetValue(flag);
	JoystickTypeCombo.Clear();
	Buttons = FPSHUD(GetPlayerOwner().myHUD).MyButtons;
	i = 0;
	J0x284:

	// End:0x2CA [Loop If]
	if(__NFUN_150__(i, Buttons.GetJoystickCount()))
	{
		JoystickTypeCombo.AddItem(Buttons.GetJoystickName(i));
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x284;
	}
	buttonval = Buttons.GetJoystickType();
	JoystickTypeCombo.SetValue(Buttons.GetJoystickName(buttonval));
	JoystickTypeCombo.EditBoxWidth = __NFUN_171__(JoystickTypeCombo.WinWidth, 0.4000000);
	bUpdate = true;
	return;
}
