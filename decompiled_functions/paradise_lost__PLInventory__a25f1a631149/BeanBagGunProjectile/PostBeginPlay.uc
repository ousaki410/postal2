Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.BeanBagGunProjectile.PostBeginPlay'
simulated function PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	// End:0x69
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), Instigator.Controller.bIsPlayer))
	{
		__NFUN_182__(speed, float(2));
	}
	// End:0x9D
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		Velocity = GetThrownVelocity(Instigator, Rotation, 0.4000000);
	}
	UpdateRotation();
	__NFUN_280__(0.2000000, true);
	return;
}
