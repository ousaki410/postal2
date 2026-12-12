Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.BulletTracer.PostBeginPlay'
simulated function PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	// End:0x74
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		// End:0x74
		if(__NFUN_119__(Owner, none))
		{
			SetDirection(Vector(Rotation), __NFUN_171__(2.0000000, __NFUN_225__(__NFUN_216__(Owner.Location, Location))));
		}
	}
	return;
}
