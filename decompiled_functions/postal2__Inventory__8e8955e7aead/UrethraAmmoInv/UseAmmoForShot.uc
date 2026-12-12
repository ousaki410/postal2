Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.UrethraAmmoInv.UseAmmoForShot'
function UseAmmoForShot()
{
	local float UseThisAmmo;

	// End:0x1A
	if(__NFUN_180__(UseThisAmmo, float(0)))
	{
		UseThisAmmo = float(AmmoCountPerShot);
	}
	__NFUN_162__(AmmoAmount, int(UseThisAmmo));
	// End:0xB7
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(Instigator), none)), P2Pawn(Instigator).bPlayer))
	{
		__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.PeeTotal);
	}
	// End:0x117
	if(bAmmoNotNormal)
	{
		__NFUN_162__(AmmoAmountToReturnToNormal, int(UseThisAmmo));
		// End:0x117
		if(__NFUN_132__(__NFUN_152__(AmmoAmountToReturnToNormal, 0), __NFUN_154__(AmmoAmount, 0)))
		{
			AmmoAmountToReturnToNormal = 0;
			bAmmoNotNormal = false;
			UrethraWeapon(P2Pawn(Owner).MyUrethra).MakeClean();
		}
	}
	return;
}
