Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAdminGameType.LoadGameTypes'
function LoadGameTypes()
{
	local Class TempClass;

	CurrentGame = GetPlayerOwner().GameReplicationInfo.GameName;
	GameTypeCombo.Clear();
	NextGame = GetPlayerOwner().GetNextInt("MultiBase.MpGameInfo", 0);
	J0x5A:

	// End:0x10D [Loop If]
	if(__NFUN_123__(NextGame, ""))
	{
		TempClass = Class<GameInfo>(DynamicLoadObject(NextGame, Class'Core.Class'));
		GameTypeCombo.AddItem(TempClass.default.GameName, NextGame);
		// End:0xD7
		if(__NFUN_124__(CurrentGame, TempClass.default.GameName))
		{
			GameTypeCombo.SetSelectedIndex(i);
			bHasCurrentGame = true;
		}
		NextGame = GetPlayerOwner().GetNextInt("MultiBase.MpGameInfo", __NFUN_163__(i));
		// [Loop Continue]
		goto J0x5A;
	}
	// End:0x128
	if(__NFUN_129__(bHasCurrentGame))
	{
		GameTypeCombo.SetSelectedIndex(0);
	}
	return;
}
