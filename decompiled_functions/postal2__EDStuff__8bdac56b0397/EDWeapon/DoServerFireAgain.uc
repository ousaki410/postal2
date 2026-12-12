Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.DoServerFireAgain'
function DoServerFireAgain()
{
	local bool bForce;

	// End:0x6E
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
	{
		return __NFUN_132__(__NFUN_132__(__NFUN_177__(StopFiringTime, Level.TimeSeconds), bForce), Instigator.PressingFire());		
	}
	else
	{
		return __NFUN_132__(__NFUN_132__(__NFUN_177__(StopFiringTime, Level.TimeSeconds), bForce), Instigator.PressingFire());
	}
	return;
}
