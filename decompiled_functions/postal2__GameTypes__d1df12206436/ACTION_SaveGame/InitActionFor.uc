Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.ACTION_SaveGame.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	OurPlayer = GetPlayer(C);
	// End:0x50
	if(__NFUN_154__(int(SaveSlot), int(0)))
	{
		P2GameInfoSingle(OurPlayer.Level.Game).TryAutoSave(OurPlayer, true);		
	}
	else
	{
		// End:0x8F
		if(__NFUN_154__(int(SaveSlot), int(1)))
		{
			P2GameInfoSingle(OurPlayer.Level.Game).TryQuickSave(OurPlayer, true);			
		}
		else
		{
			P2GameInfoSingle(OurPlayer.Level.Game).TryCheckpointSave(OurPlayer, true);
		}
	}
	return false;
	return;
}
