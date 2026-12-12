Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CowHeadProjectile.BounceRecoil'
simulated function BounceRecoil()
{
	local @NULL HitNormal;

	super.BounceRecoil(HitNormal);
	// End:0x5B
	if(bCanPlayBounceSound)
	{
		self.__NFUN_264__(CowHeadBounce,, 1.0000000, false, 200.0000000, GetRandPitch());
		__NFUN_280__(GetSoundDuration(CowHeadBounce), false);
		// End:0x5B
		if(__NFUN_176__(__NFUN_225__(Velocity), MinExtraSoundSpeed))
		{
			bCanPlayBounceSound = false;
		}
	}
	return;
}
