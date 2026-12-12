Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.InvestigateDeadThing.MoveCloser'
function MoveCloser()
{
	local float Dist;

	// End:0xA4
	if(__NFUN_119__(InterestActor, none))
	{
		// End:0x96
		if(__NFUN_132__(__NFUN_114__(InterestPawn, none), __NFUN_114__(InterestPawn.MyBodyFire, none)))
		{
			Dist = __NFUN_225__(__NFUN_216__(MyPawn.Location, InterestActor.Location));
			// End:0x93
			if(__NFUN_177__(Dist, UseSafeRangeMin))
			{
				SetEndPoint(InterestActor.Location, UseSafeRangeMin);
				SetNextState(__NFUN_284__(), 'CloseEnough');
				GotoStateSave('WalkToDeadThing');
			}			
		}
		else
		{
			GotoStateSave('InvestigateDeadThing');
		}		
	}
	else
	{
		GotoStateSave('Thinking');
	}
	return;
}
