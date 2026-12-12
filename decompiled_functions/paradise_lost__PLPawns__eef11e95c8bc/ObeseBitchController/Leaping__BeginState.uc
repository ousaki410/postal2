Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.Leaping.BeginState'
function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	LeapStartTime = Level.TimeSeconds;
	bOldFalling = false;
	bNewFalling = false;
	// End:0x64
	if(bLeapToDude)
	{
		LoopAnimInfo(BellyFlopAnim, AnimBlendTime);		
	}
	else
	{
		LoopAnimInfo(LeapAnim, AnimBlendTime);
	}
	// End:0x91
	if(bLeapToLedge)
	{
		LeapToDestination(LeapToLedgeSpeed, bUseHigherLeapArcToLedge);		
	}
	else
	{
		// End:0xAE
		if(bLeapToDude)
		{
			LeapToDestination(LeapToDudeSpeed, bUseHigherLeapArcToDude);			
		}
		else
		{
			LeapToDestination(LeapBackFromDudeSpeed, bUseHigherLeapArcFromDude);
		}
	}
	// End:0xD1
	if(bLeapToLedge)
	{
		__NFUN_280__(LeapAnimUpdateInterval, true);
	}
	return;
}
