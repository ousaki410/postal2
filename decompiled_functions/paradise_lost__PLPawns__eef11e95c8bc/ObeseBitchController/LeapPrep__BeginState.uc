Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.LeapPrep.BeginState'
function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(__NFUN_226__(__NFUN_216__(LeapDestination, Pawn.Location)), float(32768)));
	// End:0x9A
	if(bLeapToDude)
	{
		ObeseBitch.PlayDialogBellyFlop();
		PlayAnimByDuration(BellyFlopStartAnim, BellyFlopStartTime, AnimBlendTime);
		__NFUN_280__(BellyFlopStartTime, false);		
	}
	else
	{
		ObeseBitch.PlayDialogLeap();
		PlayAnimByDuration(LeapPrepAnim, LeapPrepTime, AnimBlendTime);
		__NFUN_280__(LeapPrepTime, false);
	}
	return;
}
