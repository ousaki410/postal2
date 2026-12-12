Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.WeaponsVendingMachine.RecordMoneySpent'
function RecordMoneySpent()
{
	local int moneyused;

	// End:0x1CB
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(PLGameState(P2GameInfoSingle(Level.Game).TheGameState), none)))
	{
		p2p = P2GameInfoSingle(Level.Game).GetPlayer();
		// End:0xD5
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			p2p.GetEntryLevel().GetAchievementManager().UpdateStatInt(p2p, 'PLVendingSpent', moneyused, true);
		}
		__NFUN_161__(PLGameState(P2GameInfoSingle(Level.Game).TheGameState).MoneySpentOnVendors, moneyused);
		gs = P2GameInfoSingle(Level.Game).TheGameState;
		i = 0;
		J0x12F:

		// End:0x1CB [Loop If]
		if(__NFUN_150__(i, gs.VendorInfo.Length))
		{
			j = 0;
			J0x14F:

			// End:0x1C1 [Loop If]
			if(__NFUN_150__(j, ItemList.Length))
			{
				// End:0x1B7
				if(__NFUN_122__(gs.VendorInfo[i].PickupClass, ItemList[j].ItemPickupName))
				{
					gs.VendorInfo[i].Quantity = ItemList[j].QuantityAvailable;
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x14F;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x12F;
		}
	}
	return;
}
