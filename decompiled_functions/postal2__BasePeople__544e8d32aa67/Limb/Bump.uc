Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Limb.Bump'
event Bump()
{
	local @NULL Other;

	// End:0x4F
	if(__NFUN_119__(MyPartFire, none))
	{
		Other.TakeDamage(int(MyPartFire.Damage), Instigator, Location, vect(0.0000000, 0.0000000, 0.0000000), MyPartFire.MyDamageType);
	}
	// End:0xB5
	if(bBounce)
	{
		// End:0xB5
		if(__NFUN_130__(__NFUN_119__(FPSPawn(Other), none), __NFUN_119__(LambController(FPSPawn(Other).Controller), none)))
		{
			LambController(FPSPawn(Other).Controller).GetHitByDeadThing(self, FPSPawn(Instigator));
		}
	}
	return;
}
