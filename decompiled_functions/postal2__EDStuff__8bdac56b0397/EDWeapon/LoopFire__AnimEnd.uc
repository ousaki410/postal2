Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.LoopFire.AnimEnd'
simulated function AnimEnd()
{
	local int Channel;

	// End:0x45
	if(__NFUN_132__(__NFUN_130__(CanFire(), Instigator.PressingFire()), __NFUN_130__(CanFire(), Instigator.PressingAltFire())))
	{
		BeginState();		
	}
	else
	{
		__NFUN_113__('EndFire');
	}
	return;
}
