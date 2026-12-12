Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.LavaSpewProjectile.PostBeginPlay'
event PostBeginPlay()
{
	RotationRate = __NFUN_320__();
	MyFire = __NFUN_278__(FireClass, Instigator,, Location);
	MyFire.__NFUN_298__(self);
	MyFire.SetPawns(none, FPSPawn(Instigator));
	super(Actor).PostBeginPlay();
	return;
}
