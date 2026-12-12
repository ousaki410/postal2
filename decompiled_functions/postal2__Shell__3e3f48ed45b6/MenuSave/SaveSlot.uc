Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuSave.SaveSlot'
function SaveSlot()
{
	local int i;

	// End:0xC9
	if(__NFUN_153__(i, 0))
	{
		// End:0x43
		if(GetGameSingle().TheGameState.DidPlayerCheat())
		{
			ShellLookAndFeel(LookAndFeel).SaveTextColor = CheatedColor;			
		}
		else
		{
			ShellLookAndFeel(LookAndFeel).SaveTextColor = ShellLookAndFeel(LookAndFeel).NormalTextColor;
		}
		// End:0xB3
		if(GetGameSingle().SaveGame(aiSlotOrder[i], false))
		{
			UpdateSlotUI(i);
			SaveCompleteBox = MessageBox(SavedGameTitle, SavedGameText, 2, 3, 3);			
		}
		else
		{
			MessageBox(SavedGameFailTitle, SavedGameFailText, 2, 3, 3);
		}
	}
	return;
}
