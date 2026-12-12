Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GSelectWeapon.NormalFire.ServerFire'
function ServerFire()
{
	// End:0x42
	if(__NFUN_130__(bCanFireAgain, __NFUN_154__(int(FireMode), int(0))))
	{
		global.ServerFire();
		// End:0x42
		if(__NFUN_176__(TraceAccuracySemi, TraceAccuracyAuto))
		{
			TraceAccuracySemi = __NFUN_174__(TraceAccuracySemi, 0.0500000);
		}
	}
	return;
}
