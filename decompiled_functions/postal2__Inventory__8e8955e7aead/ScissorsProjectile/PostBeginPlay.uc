Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ScissorsProjectile.PostBeginPlay'
simulated function PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	TimeCreated = Level.TimeSeconds;
	// End:0x8B
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		// End:0x78
		if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(Level.Game.bIsSingleplayer)))
		{
			swake = __NFUN_278__(Class'FX.ScissorsWake', self);			
		}
		else
		{
			swake = __NFUN_278__(Class'FX.ScissorsWake', Instigator);
		}
	}
	// End:0xA3
	if(__NFUN_119__(swake, none))
	{
		swake.__NFUN_298__(self);
	}
	Velocity = GetThrownVelocity(Instigator, Rotation, 0.4000000);
	UpdateRotation();
	__NFUN_280__(0.2000000, true);
	return;
}
