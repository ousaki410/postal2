Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CheckDeadHead'
function CheckDeadHead()
{
	local @NULL DeadHead;

	// End:0x9C
	if(__NFUN_130__(__NFUN_114__(InterestActor, none), CanSeePoint(MyPawn, DeadHead.Location, 0.3000000)))
	{
		UseSafeRangeMin = __NFUN_171__(__NFUN_175__(1.0000000, MyPawn.Curiosity), MyPawn.SafeRangeMin);
		// End:0x7C
		if(__NFUN_176__(UseSafeRangeMin, float(__NFUN_144__(2, 70))))
		{
			UseSafeRangeMin = __NFUN_171__(2.0000000, float(70));
		}
		InterestActor = DeadHead;
		GotoStateSave('InvestigateDeadThing');
		StateChange = 1;
		return;
	}
	return;
}
