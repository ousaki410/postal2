Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DayBase.TakeInventoryFromPlayer'
function TakeInventoryFromPlayer()
{
	local @NULL PlayerPawn;

	checkg = P2GameInfoSingle(PlayerPawn.Level.Game);
	i = 0;
	J0x29:

	// End:0x18A [Loop If]
	if(__NFUN_150__(i, TakeFromPlayerList.Length))
	{
		// End:0x180
		if(__NFUN_132__(__NFUN_132__(__NFUN_154__(int(TakeFromPlayerList[i].GuyType), int(0)), __NFUN_130__(checkg.TheGameState.bNiceDude, __NFUN_154__(int(TakeFromPlayerList[i].GuyType), int(2)))), __NFUN_130__(__NFUN_129__(checkg.TheGameState.bNiceDude), __NFUN_154__(int(TakeFromPlayerList[i].GuyType), int(1)))))
		{
			// End:0x180
			if(__NFUN_255__(TakeFromPlayerList[i].InvClassName, 'None'))
			{
				checkinv = PlayerPawn.FindInventoryType(Class<Inventory>(DynamicLoadObject(string(TakeFromPlayerList[i].InvClassName), Class'Core.Class')));
				// End:0x180
				if(__NFUN_119__(checkinv, none))
				{
					// End:0x174
					if(__NFUN_119__(checkinv.Instigator, none))
					{
						checkinv.DetachFromPawn(checkinv.Instigator);
						checkinv.Instigator.DeleteInventory(checkinv);
					}
					checkinv.__NFUN_279__();
				}
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x29;
	}
	return;
}
