Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GrenadeLauncherWeapon.Destroyed'
simulated function Destroyed()
{
	super.Destroyed();
	// End:0x2F
	if(__NFUN_119__(HandGrenade, none))
	{
		DetachFromBone(HandGrenade);
		HandGrenade.__NFUN_279__();
		HandGrenade = none;
	}
	return;
}
