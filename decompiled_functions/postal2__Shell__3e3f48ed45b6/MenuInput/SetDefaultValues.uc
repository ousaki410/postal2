Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuInput.SetDefaultValues'
function SetDefaultValues()
{
	local int val;

	bAsk = false;
	SenseInGameSlider.SetValue(3.0000000);
	AutoSlopeCheckbox.SetValue(false);
	InvertMouseCheckbox.SetValue(false);
	EnableJoystickCheckbox.SetValue(PlatformIsSteamDeck());
	// End:0x74
	if(__NFUN_119__(EnableXJoystickCheckbox, none))
	{
		EnableXJoystickCheckbox.SetValue(PlatformIsSteamDeck());		
	}
	else
	{
		// End:0x94
		if(__NFUN_119__(EnableXJoystickCheckboxLinux, none))
		{
			EnableXJoystickCheckboxLinux.SetValue(PlatformIsSteamDeck());
		}
	}
	// End:0xD8
	if(PlatformIsSteamDeck())
	{
		JoystickTypeCombo.SetValue(FPSHUD(GetPlayerOwner().myHUD).MyButtons.GetJoystickName(6));		
	}
	else
	{
		JoystickTypeCombo.SetValue(FPSHUD(GetPlayerOwner().myHUD).MyButtons.GetJoystickName(1));
	}
	bAsk = true;
	return;
}
