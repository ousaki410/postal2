Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.QStartPoint.FindNextBeforeMe'
function FindNextBeforeMe()
{
	local @NULL Other;

	useend = ProjectPointOntoQLine(Other.Location);
	// End:0x6E
	foreach __NFUN_309__(Class'Postal2Game.P2Pawn', HitActor, HitLocation, HitNormal, StartLoc, useend, UseExtent)
	{
		// End:0x6D
		if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_119__(HitActor, Other)))
		{
			CheckA = HitActor;
			// End:0x6E
			break;
		}		
	}	
	// End:0x11A
	if(__NFUN_114__(CheckA, none))
	{
		// End:0x10C
		if(__NFUN_130__(__NFUN_130__(__NFUN_150__(CurrentOperatorI, MyOperators.Length), __NFUN_119__(MyOperators[CurrentOperatorI].InterestPawn, none)), __NFUN_119__(Other, MyOperators[CurrentOperatorI].InterestPawn)))
		{
			CheckA = MyOperators[CurrentOperatorI].InterestPawn;
			lastpoint = __NFUN_215__(Location, __NFUN_213__(__NFUN_174__(CollisionRadius, CheckA.CollisionRadius), LineDirection));			
		}
		else
		{
			lastpoint = Location;
		}		
	}
	else
	{
		lastpoint = CheckA.Location;
	}
	return;
}
