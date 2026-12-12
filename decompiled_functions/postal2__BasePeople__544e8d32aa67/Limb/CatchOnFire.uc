Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Limb.CatchOnFire'
function CatchOnFire()
{
	local @NULL Doer;

	// End:0x6B
	if(__NFUN_130__(__NFUN_114__(MyPartFire, none), __NFUN_119__(Skins[0], BurnSkin)))
	{
		tfire = __NFUN_278__(Class'FX.FireLimbEmitter', self,, Location);
		tfire.SetOwners(self, Doer);
		tfire.SetFireType(bIsNapalm);
		bExtraFlammable = false;
		SwapToBurnVictim();
	}
	return;
}
