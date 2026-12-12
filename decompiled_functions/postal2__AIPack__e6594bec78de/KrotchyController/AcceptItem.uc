Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.KrotchyController.AcceptItem'
function AcceptItem()
{
	local @NULL Payer;

	// End:0x1C
	if(__NFUN_132__(__NFUN_154__(BribeStatusMoney, 2), __NFUN_154__(BribeStatusBook, 2)))
	{
		return false;
	}
	// End:0x29
	if(__NFUN_114__(thisitem, none))
	{
		return false;
	}
	// End:0x7F
	if(__NFUN_114__(thisitem.Class, InterestInventoryClass))
	{
		// End:0x68
		if(__NFUN_154__(BribeStatusMoney, 0))
		{
			PayerMoney = P2PowerupInv(thisitem);
			__NFUN_113__('SetupBribeMoney');
			return true;			
		}
		else
		{
			// End:0x7C
			if(__NFUN_154__(BribeStatusMoney, 1))
			{
				__NFUN_113__('TakeBribeMoney');
				return true;
			}
		}		
	}
	else
	{
		// End:0xD2
		if(__NFUN_114__(thisitem.Class, InterestInventoryClass2))
		{
			// End:0xBE
			if(__NFUN_154__(BribeStatusBook, 0))
			{
				PayerMoney = P2PowerupInv(thisitem);
				__NFUN_113__('SetupBribeBook');
				return true;				
			}
			else
			{
				// End:0xD2
				if(__NFUN_154__(BribeStatusBook, 1))
				{
					__NFUN_113__('TakeBribeBook');
					return true;
				}
			}
		}
	}
	return;
}
