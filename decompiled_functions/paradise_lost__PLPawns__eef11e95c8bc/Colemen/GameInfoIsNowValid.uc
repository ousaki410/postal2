Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.Colemen.GameInfoIsNowValid'
function GameInfoIsNowValid()
{
	local string MyGang;

	MyGang = Gang;
	// End:0x17A
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_154__(P2GameInfoSingle(Level.Game).GetCurrentDay(), 3)), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_129__(P2GameInfoSingle(Level.Game).IsPlayerReadyForHome())))
	{
		bPlayerIsEnemy = false;
		bPlayerHater = false;
		Gang = MyGang;
		// End:0x100
		if(__NFUN_129__(P2GameInfo(Level.Game).TheyHateMeMode()))
		{
			bPlayerIsFriend = true;
			// End:0xFD
			if(__NFUN_177__(__NFUN_172__(HealthMax, float(4)), FriendDamageThreshold))
			{
				FriendDamageThreshold = __NFUN_172__(HealthMax, float(4));
			}			
		}
		else
		{
			J0x100:

			// End:0x17A [Loop If]
			if(bHasViolentWeapon)
			{
				Inv = Inventory;
				J0x114:

				// End:0x171 [Loop If]
				if(__NFUN_119__(Inv, none))
				{
					// End:0x15A
					if(__NFUN_130__(__NFUN_119__(P2Weapon(Inv), none), __NFUN_151__(int(P2Weapon(Inv).ViolenceRank), 0)))
					{
						DeleteInventory(Inv);
						// [Explicit Break]
						goto J0x171;
					}
					Inv = Inv.Inventory;
					// [Loop Continue]
					goto J0x114;
				}
				J0x171:

				EvaluateWeapons();
				// [Loop Continue]
				goto J0x100;
			}
		}
	}
	return;
}
