Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWDudePlayer.PlayerStartingHeadInjury.FinishInjuryTransition'
function FinishInjuryTransition()
{
	// End:0x65
	if(__NFUN_153__(StateCount, 3))
	{
		// End:0x4A
		if(__NFUN_119__(HeadFlowClass, none))
		{
			HeadFlowEffects = __NFUN_278__(HeadFlowClass, MyPawn,, MyPawn.Location);
			HeadFlowEffects.__NFUN_298__(MyPawn);
		}
		P2HUD(myHUD).DoWalkHeadInjury();
		__NFUN_113__('PlayerWalking');
	}
	return;
}
