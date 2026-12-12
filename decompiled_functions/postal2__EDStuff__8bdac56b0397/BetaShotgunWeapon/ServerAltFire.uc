Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BetaShotgunWeapon.ServerAltFire'
function ServerAltFire()
{
	TurnOffHint();
	// End:0x45
	if(__NFUN_114__(AmmoType, none))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__("WARNING ", string(self)), " HAS NO AMMO!!!"));
		GiveAmmo(Pawn(Owner));
	}
	// End:0x6E
	if(__NFUN_130__(HasAmmo(), bUsesAltFire))
	{
		bAltFiring = true;
		__NFUN_113__('NormalFire');
		LocalAltFire();
	}
	return;
}
