Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.SuicideBomberMarker.NotifyControllers'
function NotifyControllers()
{
	local @NULL CheckP;

	// End:0xDB
	foreach __NFUN_321__(Class'FPSGame.FPSPawn', CheckP, CollisionRadius)
	{
		lambc = LambController(CheckP.Controller);
		// End:0x93
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(lambc, none), __NFUN_119__(CheckP, CreatorPawn)), __NFUN_119__(CheckP, OriginActor)), __NFUN_114__(MarcherController(lambc), none)))
		{
			lambc.MarkerIsHere(Class, CreatorPawn, OriginActor, Location);
			// End:0xDA
			continue;
		}
		p2p = P2Player(CheckP.Controller);
		// End:0xDA
		if(__NFUN_119__(p2p, none))
		{
			p2p.MarkerIsHere(Class, CreatorPawn, OriginActor, Location);
		}		
	}	
	return;
}
