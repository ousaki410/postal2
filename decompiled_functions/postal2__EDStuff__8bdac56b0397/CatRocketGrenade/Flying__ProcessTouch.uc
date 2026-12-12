Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.CatRocketGrenade.Flying.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x23
	if(__NFUN_119__(Window(Other), none))
	{
		Other.Bump(self);		
	}
	else
	{
		// End:0x59
		if(__NFUN_119__(Other, Instigator))
		{
			GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(HitLocation, Other.Location)), Other);
		}
	}
	return;
}
