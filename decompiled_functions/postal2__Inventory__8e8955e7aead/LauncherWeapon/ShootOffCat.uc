Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherWeapon.ShootOffCat'
function ShootOffCat()
{
	// End:0x8F
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(Instigator), none)), P2Pawn(Instigator).bPlayer))
	{
		__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.CatsKilled);
	}
	// End:0xA2
	if(__NFUN_154__(CatOnGun, 1))
	{
		bCatWasOnGun = true;
	}
	CatOnGun = 0;
	return;
}
