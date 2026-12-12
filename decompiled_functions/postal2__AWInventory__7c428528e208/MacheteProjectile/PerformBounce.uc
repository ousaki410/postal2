Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteProjectile.PerformBounce'
function PerformBounce()
{
	local @NULL HitNormal;

	Velocity = __NFUN_216__(Velocity, __NFUN_212__(__NFUN_213__(float(2), HitNormal), __NFUN_219__(Velocity, HitNormal)));
	UpdateRotation();
	// End:0x5C
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		spark1 = __NFUN_278__(Class'FX.SparkHitScissors', Owner,, Location, Rotator(HitNormal));
	}
	return;
}
