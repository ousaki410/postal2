Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ChainsawPickup.SpawnCopy'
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
	chainweap = ChainsawWeapon(Copy);
	// End:0x5C
	if(__NFUN_119__(chainweap, none))
	{
		chainweap.bJustMade = true;
	}
	Copy.GiveTo(Other);
	// End:0x132
	if(__NFUN_119__(chainweap, none))
	{
		// End:0xCD
		if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
		{
			chainweap.GiveAmmoFromPickup(Other, AmmoGiveCount);			
		}
		else
		{
			chainweap.GiveAmmoFromPickup(Other, MPAmmoGiveCount);
		}
		// End:0x121
		if(__NFUN_119__(Owner, none))
		{
			// End:0x121
			if(__NFUN_155__(SavedBloodTextureIndex, 0))
			{
				chainweap.BloodTextureIndex = SavedBloodTextureIndex;
				chainweap.bForceBlood = true;
			}
		}
		chainweap.bJustMade = false;
	}
	return Copy;
	return;
}
