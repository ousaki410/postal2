Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MolotovProjectile.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x6D
	if(__NFUN_119__(Pawn(Other), none))
	{
		// End:0x6A
		if(__NFUN_119__(Other, Instigator))
		{
			// End:0x6A
			if(__NFUN_130__(bArmed, __NFUN_151__(Pawn(Other).Health, 0)))
			{
				GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(HitLocation, Other.Location)), Other);
			}
		}		
	}
	else
	{
		// End:0xA9
		if(Other.bStatic)
		{
			GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(HitLocation, Other.Location)), Other);			
		}
		else
		{
			Other.Bump(self);
		}
	}
	return;
}
