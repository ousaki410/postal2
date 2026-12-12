Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.SledgeProjectile.PostBeginPlay'
simulated function PostBeginPlay()
{
	local int usetemp;

	super(Actor).PostBeginPlay();
	// End:0x77
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		// End:0x64
		if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(Level.Game.bIsSingleplayer)))
		{
			WakeEffect = __NFUN_278__(WakeEffectClass, self);			
		}
		else
		{
			WakeEffect = __NFUN_278__(WakeEffectClass, Instigator);
		}
	}
	// End:0x8F
	if(__NFUN_119__(WakeEffect, none))
	{
		WakeEffect.__NFUN_298__(self);
	}
	Velocity = GetThrownVelocity(Instigator, Rotation, 0.4000000);
	UpdateRotation();
	RotationRate.Roll = int(StartSpinMag);
	// End:0xE9
	if(__NFUN_119__(projalertclass, none))
	{
		projalert = __NFUN_278__(projalertclass, self);
		projalert.__NFUN_298__(self);
	}
	// End:0x139
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_119__(SledgeWeapon(Instigator.Weapon), none)), SledgeWeapon(Instigator.Weapon).bHulkSmash))
	{
		bNoPickup = true;
	}
	return;
}
