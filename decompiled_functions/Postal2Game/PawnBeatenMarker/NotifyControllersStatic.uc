Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PawnBeatenMarker.NotifyControllersStatic'
static function NotifyControllersStatic()
{
	local @NULL UseLevel;

	// End:0x161
	foreach UseLevel.__NFUN_321__(Class'FPSGame.FPSPawn', CheckP, UseCollisionRadius, Loc)
	{
		personc = PersonController(CheckP.Controller);
		// End:0xAD
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(personc, none), __NFUN_119__(CheckP, CheckCreatorPawn)), __NFUN_119__(CheckP, CheckOriginActor)), personc.CanSeePoint(CheckP, Loc)))
		{
			personc.MarkerIsHere(UseClass, CheckCreatorPawn, CheckOriginActor, Loc);
			// End:0x160
			continue;
		}
		animalc = AnimalController(CheckP.Controller);
		// End:0x119
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(animalc, none), __NFUN_119__(CheckP, CheckCreatorPawn)), __NFUN_119__(CheckP, CheckOriginActor)))
		{
			animalc.MarkerIsHere(UseClass, CheckCreatorPawn, CheckOriginActor, Loc);
			// End:0x160
			continue;
		}
		p2p = P2Player(CheckP.Controller);
		// End:0x160
		if(__NFUN_119__(p2p, none))
		{
			p2p.MarkerIsHere(UseClass, CheckCreatorPawn, CheckOriginActor, Loc);
		}		
	}	
	return;
}
