Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.FlameProjectile.PostBeginPlay'
simulated function PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	// End:0x51
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(Level.Game.bIsSingleplayer)))
	{
		ArrowFire = __NFUN_278__(FireEffectsClass, self,, Location);		
	}
	else
	{
		ArrowFire = __NFUN_278__(FireEffectsClass, Instigator,, Location);
	}
	// End:0x82
	if(__NFUN_119__(ArrowFire, none))
	{
		ArrowFire.__NFUN_298__(self);
	}
	Velocity = GetThrownVelocity(Instigator, Rotation, 0.4000000);
	// End:0xEB
	if(__NFUN_130__(P2GameInfoSingle(Level.Game).VerifySeqTime(), Instigator.Controller.bIsPlayer))
	{
		Velocity = __NFUN_213__(float(3), Velocity);
	}
	return;
}
