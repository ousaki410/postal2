Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DeadHeadMarker.NotifyControllers'
function NotifyControllers()
{
	local @NULL CheckP;

	// End:0x11
	if(__NFUN_114__(OriginActor, none))
	{
		__NFUN_279__();		
	}
	else
	{
		// End:0x114
		foreach __NFUN_321__(Class'FPSGame.FPSPawn', CheckP, CollisionRadius, OriginActor.Location)
		{
			lambc = LambController(CheckP.Controller);
			// End:0xA9
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(lambc, none), __NFUN_119__(CheckP, CreatorPawn)), __NFUN_119__(CheckP, OriginActor)))
			{
				lambc.MarkerIsHere(Class, CreatorPawn, OriginActor, OriginActor.Location);
				// End:0x113
				continue;
			}
			// End:0xC3
			if(CheckP.bPlayer)
			{
				bPlayerNear = true;
			}
			p2p = P2Player(CheckP.Controller);
			// End:0x113
			if(__NFUN_119__(p2p, none))
			{
				p2p.MarkerIsHere(Class, CreatorPawn, OriginActor, OriginActor.Location);
			}			
		}		
		// End:0x162
		if(__NFUN_130__(__NFUN_154__(P2GameInfo(Level.Game).GetBodiesMax(), 0), __NFUN_129__(bPlayerNear)))
		{
			// End:0x162
			if(__NFUN_129__(OriginActor.__NFUN_532__()))
			{
				OriginActor.__NFUN_279__();
			}
		}
	}
	return;
}
