Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWDudePlayer.PlayerStartingHeadInjury.BeginState'
function BeginState()
{
	super.BeginState();
	// End:0x41
	if(__NFUN_119__(P2Pawn(Pawn), none))
	{
		P2Pawn(Pawn).SetWalking(true);
		P2Pawn(Pawn).bCanClimbLadders = false;
	}
	StateCount = 0;
	// End:0x66
	if(__NFUN_119__(HeadFlowEffects, none))
	{
		HeadFlowEffects.__NFUN_279__();
		HeadFlowEffects = none;
	}
	return;
}
