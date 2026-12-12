Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DayBase.AddInStartingInventory'
function AddInStartingInventory()
{
	local @NULL PlayerPawn;

	checkg = P2GameInfoSingle(PlayerPawn.Level.Game);
	bverified = checkg.VerifySeqTime();
	i = 0;
	J0x3F:

	// End:0x1BF [Loop If]
	if(__NFUN_150__(i, PlayerInvList.Length))
	{
		// End:0x1B5
		if(__NFUN_130__(__NFUN_132__(__NFUN_132__(__NFUN_154__(int(PlayerInvList[i].GuyType), int(0)), __NFUN_130__(checkg.TheGameState.bNiceDude, __NFUN_154__(int(PlayerInvList[i].GuyType), int(2)))), __NFUN_130__(__NFUN_129__(checkg.TheGameState.bNiceDude), __NFUN_154__(int(PlayerInvList[i].GuyType), int(1)))), __NFUN_132__(__NFUN_129__(PlayerInvList[i].bEnhancedOnly), bverified)))
		{
			// End:0x1B5
			if(__NFUN_255__(PlayerInvList[i].InvClassName, 'None'))
			{
				invadd = PlayerPawn.CreateInventoryByClass(Class<Inventory>(DynamicLoadObject(string(PlayerInvList[i].InvClassName), Class'Core.Class')));
				ppinv = P2PowerupInv(invadd);
				// End:0x1B5
				if(__NFUN_130__(__NFUN_119__(ppinv, none), __NFUN_176__(ppinv.Amount, float(PlayerInvList[i].NeededAmount))))
				{
					ppinv.SetAmount(PlayerInvList[i].NeededAmount);
				}
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x3F;
	}
	return;
}
