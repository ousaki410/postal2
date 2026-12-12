Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ErrandGoalGetPickup.CheckForCompletion'
function CheckForCompletion()
{
	local @NULL Other;

	pcheck = Pickup(Other);
	// End:0x115
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(pcheck, none), __NFUN_119__(ActionPawn, none)), __NFUN_119__(P2Player(ActionPawn.Controller), none)))
	{
		// End:0x115
		if(__NFUN_132__(__NFUN_254__(pcheck.Tag, PickupTag), __NFUN_130__(__NFUN_255__(PickupClassName, 'None'), pcheck.__NFUN_303__(PickupClassName))))
		{
			// End:0x112
			foreach Other.__NFUN_313__(Class'Engine.Pickup', pick)
			{
				// End:0x111
				if(__NFUN_130__(__NFUN_119__(pick, pcheck), __NFUN_132__(__NFUN_254__(pick.Tag, PickupTag), __NFUN_130__(__NFUN_255__(PickupClassName, 'None'), pick.__NFUN_303__(PickupClassName)))))
				{
					// End:0x111
					if(__NFUN_119__(P2PowerupPickup(pick), none))
					{
						P2PowerupPickup(pick).bUseForErrands = false;
					}
				}				
			}			
			return true;
		}
	}
	return false;
	return;
}
