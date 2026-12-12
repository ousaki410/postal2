Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAudio.DialogComboChanged'
function DialogComboChanged()
{
	local string NewDialogMode;

	// End:0x10A
	if(bUpdate)
	{
		NewDialogMode = DialogCombo.GetValue();
		// End:0x94
		if(__NFUN_122__(NewDialogMode, DialogModes[0]))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bLocalizedDialog"), string(false)));
			// End:0x94
			if(IsGameMenu())
			{
				MessageBox(InfoText, MapChangeText, 2, 3, 3);
			}
		}
		// End:0x10A
		if(__NFUN_122__(NewDialogMode, DialogModes[1]))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bLocalizedDialog"), string(true)));
			// End:0x10A
			if(IsGameMenu())
			{
				MessageBox(InfoText, MapChangeText, 2, 3, 3);
			}
		}
	}
	return;
}
