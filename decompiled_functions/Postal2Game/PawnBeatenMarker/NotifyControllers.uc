Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PawnBeatenMarker.NotifyControllers'
function NotifyControllers()
{
	local @NULL CheckP;

	// End:0x153
	foreach __NFUN_321__(Class'FPSGame.FPSPawn', CheckP, CollisionRadius)
	{
		personc = PersonController(CheckP.Controller);
		// End:0x9F
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(personc, none), __NFUN_119__(CheckP, CreatorPawn)), __NFUN_119__(CheckP, OriginActor)), personc.CanSeePoint(CheckP, Location)))
		{
			personc.MarkerIsHere(Class, CreatorPawn, OriginActor, Location);
			// End:0x152
			continue;
		}
		animalc = AnimalController(CheckP.Controller);
		// End:0x10B
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(animalc, none), __NFUN_119__(CheckP, CreatorPawn)), __NFUN_119__(CheckP, OriginActor)))
		{
			animalc.MarkerIsHere(Class, CreatorPawn, OriginActor, Location);
			// End:0x152
			continue;
		}
		p2p = P2Player(CheckP.Controller);
		// End:0x152
		if(__NFUN_119__(p2p, none))
		{
			p2p.MarkerIsHere(Class, CreatorPawn, OriginActor, Location);
		}		
	}	
	return;
}
