// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.WeaponsVendingMachine.RecordMoneySpent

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
