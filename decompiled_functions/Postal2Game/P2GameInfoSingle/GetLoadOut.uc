Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.GetLoadOut'
function GetLoadOut()
{
	local int myday;

	// End:0x1C
	if(__NFUN_155__(myday, 0))
	{
		Day = __NFUN_147__(myday, 1);		
	}
	else
	{
		Day = GetCurrentDay();
	}
	Dude = GetPlayer().MyPawn;
	i = 0;
	J0x44:

	// End:0x1D9 [Loop If]
	if(__NFUN_150__(i, LoadoutDays[Day].Items.Length))
	{
		bGive = true;
		// End:0xAD
		if(__NFUN_130__(LoadoutDays[Day].Items[i].NonClassic, __NFUN_132__(InClassicMode(), xManager.bAlwaysOGWeapons)))
		{
			bGive = false;
		}
		// End:0x1CF
		if(bGive)
		{
			Inv = Dude.CreateInventoryByClass(LoadoutDays[Day].Items[i].item);
			// End:0x1CF
			if(__NFUN_119__(Inv, none))
			{
				// End:0x14E
				if(__NFUN_119__(P2Weapon(Inv), none))
				{
					P2Weapon(Inv).GiveAmmoFromPickup(Dude, LoadoutDays[Day].Items[i].Amount);
					P2Weapon(Inv).bJustMade = false;
					// [Explicit Continue]
					goto J0x1CF;
				}
				// End:0x190
				if(__NFUN_119__(Ammunition(Inv), none))
				{
					Ammunition(Inv).AddAmmo(LoadoutDays[Day].Items[i].Amount);
					// [Explicit Continue]
					goto J0x1CF;
				}
				// End:0x1CF
				if(__NFUN_119__(P2PowerupInv(Inv), none))
				{
					P2PowerupInv(Inv).AddAmount(LoadoutDays[Day].Items[i].Amount);
				}
			}
		}
		J0x1CF:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x44;
	}
	return;
}
