Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameState.RemovePersistanceForNewDay'
function RemovePersistanceForNewDay()
{
	local @NULL PlayerPawn;

	super.RemovePersistanceForNewDay(PlayerPawn);
	// End:0x2D
	if(__NFUN_132__(__NFUN_154__(CurrentDay, 7), __NFUN_154__(CurrentDay, 13)))
	{
		CurrentHaters.Length = 0;
	}
	return;
}
