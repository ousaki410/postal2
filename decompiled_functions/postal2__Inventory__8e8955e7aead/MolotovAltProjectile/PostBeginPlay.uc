Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MolotovAltProjectile.PostBeginPlay'
simulated function PostBeginPlay()
{
	local @NULL uprot;

	super(GrenadeProjectile).PostBeginPlay();
	// End:0x47
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		wickfire = __NFUN_278__(Class'FX.MolotovWickFire', self,, Location);
		wickfire.__NFUN_298__(self);
		PlayFuseSound();
	}
	return;
}
