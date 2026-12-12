Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.VomitProjectile.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x6A
	if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_151__(Pawn(Other).Health, 0)))
	{
		// End:0x67
		if(__NFUN_129__(RelatedToMe(Pawn(Other))))
		{
			GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(HitLocation, Other.Location)), Other);
		}		
	}
	else
	{
		// End:0x98
		if(Other.bStatic)
		{
			GenExplosion(Location, vect(0.0000000, 0.0000000, 1.0000000), none);			
		}
		else
		{
			Other.Bump(self);
		}
	}
	return;
}
