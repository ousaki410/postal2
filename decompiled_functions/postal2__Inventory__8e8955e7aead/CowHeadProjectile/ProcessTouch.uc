Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CowHeadProjectile.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x84
	if(__NFUN_119__(Other, Instigator))
	{
		// End:0x32
		if(__NFUN_119__(Window(Other), none))
		{
			Other.Bump(self);			
		}
		else
		{
			HitNormal = __NFUN_211__(__NFUN_226__(Velocity));
			BounceOffSomething(HitNormal, Other);
			Other.TakeDamage(int(Damage), Instigator, HitLocation, __NFUN_213__(__NFUN_169__(MomentumTransfer), HitNormal), MyDamageType);
		}
	}
	return;
}
