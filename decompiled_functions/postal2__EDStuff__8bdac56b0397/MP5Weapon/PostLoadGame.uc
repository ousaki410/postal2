Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.MP5Weapon.PostLoadGame'
event PostLoadGame()
{
	FixOldAmmo(Class'EDStuff.MP5AmmoInv', AmmoName);
	// End:0x3A
	if(__NFUN_130__(__NFUN_114__(Class, Class'EDStuff.MP5Weapon'), __NFUN_129__(bThreeStageFire)))
	{
		bThreeStageFire = true;
		PlayIdleAnim();
	}
	super(P2DualWieldWeapon).PostLoadGame();
	return;
}
