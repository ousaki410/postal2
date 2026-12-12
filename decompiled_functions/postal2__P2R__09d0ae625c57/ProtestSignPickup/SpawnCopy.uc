Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:281 Names Offset:64 Exports Count:98 Exports Offset:32794 Imports Count:166 Imports Offset:31327
GUID:6B0DB2D945E09F9F2BBD13987A2BFE8B
Generations Count:1
Performing command: 'obj decompile P2R.ProtestSignPickup.SpawnCopy'
function SpawnCopy()
{
	local @NULL Other;

	// End:0x20
	if(__NFUN_119__(Inventory, none))
	{
		Copy = Inventory;
		Inventory = none;		
	}
	else
	{
		GetCopy(Other, Copy);
	}
	p2weap = P2Weapon(Copy);
	signweap = ProtestSignWeaponBase(Copy);
	// End:0x6C
	if(__NFUN_119__(p2weap, none))
	{
		p2weap.bJustMade = true;
	}
	Copy.GiveTo(Other);
	// End:0x140
	if(__NFUN_119__(p2weap, none))
	{
		// End:0xDD
		if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
		{
			p2weap.GiveAmmoFromPickup(Other, AmmoGiveCount);			
		}
		else
		{
			p2weap.GiveAmmoFromPickup(Other, MPAmmoGiveCount);
		}
		p2weap.bJustMade = false;
		SaveProtestSkin = Skins[0];
		// End:0x140
		if(__NFUN_130__(__NFUN_119__(Owner, none), __NFUN_119__(signweap, none)))
		{
			signweap.ProtestSkin = SaveProtestSkin;
		}
	}
	return Copy;
	return;
}
