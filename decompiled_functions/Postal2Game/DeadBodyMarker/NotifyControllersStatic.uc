Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DeadBodyMarker.NotifyControllersStatic'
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
	// End:0x106
	if(__NFUN_181__(P2GameInfo(UseLevel.Game).BodiesLifetimeMax, float(0)))
	{
		return;
	}
	// End:0x1CD
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfo(UseLevel.Game), none), P2GameInfo(UseLevel.Game).CanRemoveThisBody(FPSPawn(CheckOriginActor))), __NFUN_119__(FPSPawn(CheckOriginActor), none)), FPSPawn(CheckOriginActor).bBodyDisappears), __NFUN_129__(FPSPawn(CheckOriginActor).bPersistent)), __NFUN_129__(FPSPawn(CheckOriginActor).bPlayer)), __NFUN_129__(bPlayerNear)))
	{
		FPSPawn(CheckOriginActor).TryToRemoveDeadBody();
	}
	return;
}
