Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_Errand.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	switch(ErrandAction)
	{
		// End:0x3A
		case 0:
			P2GameInfoSingle(C.Level.Game).ActivateErrand(UniqueName);
			// End:0x98
			break;
		// End:0x92
		case 1:
			P2GameInfoSingle(C.Level.Game).CheckForErrandCompletion(C.__NFUN_278__(Class'FPSGame.RawActor',, UniqueTag), none, none, GetPlayer(C), false, GoalMet_SendToURL);
			// End:0x98
			break;
		// End:0xFFFF
		default:
			// End:0x98
			break;
			break;
	}
	return false;
	return;
}
