Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.RobbedInv.ReturnThisItem'
function ReturnThisItem()
{
	local Class GiveMeBack;

	// End:0x75
	if(__NFUN_119__(Class<P2Weapon>(GiveMeBack), none))
	{
		i = 0;
		J0x17:

		// End:0x75 [Loop If]
		if(__NFUN_150__(i, StolenWeapons.Length))
		{
			// End:0x6B
			if(__NFUN_114__(StolenWeapons[i].WeaponClass, GiveMeBack))
			{
				returnval = float(StolenWeapons[i].AmmoAmount);
				StolenWeapons.Remove(i, 1);
				return returnval;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x17;
		}
	}
	// End:0xE8
	if(__NFUN_119__(Class<P2PowerupInv>(GiveMeBack), none))
	{
		i = 0;
		J0x8C:

		// End:0xE8 [Loop If]
		if(__NFUN_150__(i, StolenPowerups.Length))
		{
			// End:0xDE
			if(__NFUN_114__(StolenPowerups[i].PowerupClass, GiveMeBack))
			{
				returnval = StolenPowerups[i].Amount;
				StolenPowerups.Remove(i, 1);
				return returnval;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x8C;
		}
	}
	return -1.0000000;
	return;
}
