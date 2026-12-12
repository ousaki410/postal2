Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DeadHeadMarker.NotifyControllersStatic'
static function NotifyControllersStatic()
{
	local @NULL UseLevel;

	// End:0xDF
	foreach UseLevel.__NFUN_321__(Class'FPSGame.FPSPawn', CheckP, UseCollisionRadius, Loc)
	{
		lambc = LambController(CheckP.Controller);
		// End:0x8F
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(lambc, none), __NFUN_119__(CheckP, CheckCreatorPawn)), __NFUN_119__(CheckP, CheckOriginActor)))
		{
			lambc.MarkerIsHere(UseClass, CheckCreatorPawn, CheckOriginActor, Loc);
			// End:0xDE
			continue;
		}
		p2p = P2Player(CheckP.Controller);
		// End:0xDE
		if(__NFUN_119__(p2p, none))
		{
			bPlayerNear = true;
			p2p.MarkerIsHere(UseClass, CheckCreatorPawn, CheckOriginActor, Loc);
		}		
	}	
	// End:0x12D
	if(__NFUN_130__(__NFUN_154__(P2GameInfo(UseLevel.Game).GetBodiesMax(), 0), __NFUN_129__(bPlayerNear)))
	{
		// End:0x12D
		if(__NFUN_129__(CheckOriginActor.__NFUN_532__()))
		{
			CheckOriginActor.__NFUN_279__();
		}
	}
	return;
}
