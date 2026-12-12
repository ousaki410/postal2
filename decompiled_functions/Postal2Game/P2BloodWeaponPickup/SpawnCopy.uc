Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2BloodWeaponPickup.SpawnCopy'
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
	// End:0x5C
	if(__NFUN_119__(p2weap, none))
	{
		p2weap.bJustMade = true;
	}
	Copy.GiveTo(Other);
	// End:0x14F
	if(__NFUN_119__(p2weap, none))
	{
		// End:0xCD
		if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
		{
			p2weap.GiveAmmoFromPickup(Other, AmmoGiveCount);			
		}
		else
		{
			p2weap.GiveAmmoFromPickup(Other, MPAmmoGiveCount);
		}
		p2bloodweap = P2BloodWeapon(Copy);
		// End:0x13E
		if(__NFUN_130__(__NFUN_119__(Owner, none), __NFUN_119__(p2bloodweap, none)))
		{
			// End:0x13E
			if(__NFUN_155__(SavedBloodTextureIndex, 0))
			{
				p2bloodweap.BloodTextureIndex = SavedBloodTextureIndex;
				p2bloodweap.bForceBlood = true;
			}
		}
		p2weap.bJustMade = false;
	}
	return Copy;
	return;
}
