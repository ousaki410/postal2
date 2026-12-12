Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.PawnDildoedMarker.NotifyControllers'
function NotifyControllers()
{
	local @NULL CheckP;

	// End:0x135
	foreach __NFUN_321__(Class'FPSGame.FPSPawn', CheckP, CollisionRadius)
	{
		personc = PersonController(CheckP.Controller);
		// End:0x81
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(personc, none), __NFUN_119__(CheckP, CreatorPawn)), __NFUN_119__(CheckP, OriginActor)))
		{
			personc.MarkerIsHere(Class, CreatorPawn, OriginActor, Location);
			// End:0x134
			continue;
		}
		animalc = AnimalController(CheckP.Controller);
		// End:0xED
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(animalc, none), __NFUN_119__(CheckP, CreatorPawn)), __NFUN_119__(CheckP, OriginActor)))
		{
			animalc.MarkerIsHere(Class, CreatorPawn, OriginActor, Location);
			// End:0x134
			continue;
		}
		p2p = P2Player(CheckP.Controller);
		// End:0x134
		if(__NFUN_119__(p2p, none))
		{
			p2p.MarkerIsHere(Class, CreatorPawn, OriginActor, Location);
		}		
	}	
	return;
}
