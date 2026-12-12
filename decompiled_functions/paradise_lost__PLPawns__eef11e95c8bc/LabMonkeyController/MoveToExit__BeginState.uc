Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.MoveToExit.BeginState'
function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	// End:0x3E
	if(__NFUN_119__(LabMonkey, none))
	{
		LabMonkey.DropPistol();
	}
	PLBaseGameInfo(Level.Game).MonkeySurvived(Pawn);
	__NFUN_280__(MoveThinkInterval, true);
	return;
}
