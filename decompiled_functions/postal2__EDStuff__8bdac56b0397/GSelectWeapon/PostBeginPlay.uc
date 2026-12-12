Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GSelectWeapon.PostBeginPlay'
function PostBeginPlay()
{
	super(P2DualWieldWeapon).PostBeginPlay();
	// End:0x52
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(PersonPawn(Instigator), none), __NFUN_129__(PersonPawn(Instigator).bPlayer)), PersonPawn(Instigator).bAdvancedFiring))
	{
		FireMode = 1;
	}
	return;
}
