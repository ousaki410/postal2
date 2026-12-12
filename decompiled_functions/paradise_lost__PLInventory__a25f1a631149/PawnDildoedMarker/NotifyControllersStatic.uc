Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.PawnDildoedMarker.NotifyControllersStatic'
static function NotifyControllersStatic()
{
	local @NULL UseLevel;

	// End:0x143
	foreach UseLevel.__NFUN_321__(Class'FPSGame.FPSPawn', CheckP, UseCollisionRadius, Loc)
	{
		personc = PersonController(CheckP.Controller);
		// End:0x8F
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(personc, none), __NFUN_119__(CheckP, CheckCreatorPawn)), __NFUN_119__(CheckP, CheckOriginActor)))
		{
			personc.MarkerIsHere(UseClass, CheckCreatorPawn, CheckOriginActor, Loc);
			// End:0x142
			continue;
		}
		animalc = AnimalController(CheckP.Controller);
		// End:0xFB
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(animalc, none), __NFUN_119__(CheckP, CheckCreatorPawn)), __NFUN_119__(CheckP, CheckOriginActor)))
		{
			animalc.MarkerIsHere(UseClass, CheckCreatorPawn, CheckOriginActor, Loc);
			// End:0x142
			continue;
		}
		p2p = P2Player(CheckP.Controller);
		// End:0x142
		if(__NFUN_119__(p2p, none))
		{
			p2p.MarkerIsHere(UseClass, CheckCreatorPawn, CheckOriginActor, Loc);
		}		
	}	
	return;
}
