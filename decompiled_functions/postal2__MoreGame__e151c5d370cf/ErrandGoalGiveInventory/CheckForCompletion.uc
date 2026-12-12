Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ErrandGoalGiveInventory.CheckForCompletion'
function CheckForCompletion()
{
	local @NULL Other;

	pcheck = P2PowerupInv(Other);
	// End:0x9A
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(pcheck, none), __NFUN_119__(ActionPawn, none)), __NFUN_151__(ActionPawn.Health, 0)), __NFUN_114__(P2Player(ActionPawn.Controller), none)))
	{
		// End:0x73
		if(__NFUN_255__(GiveToMeTag, ActionPawn.Tag))
		{
			return false;
		}
		// End:0x9A
		if(__NFUN_130__(__NFUN_255__(InvClassName, 'None'), pcheck.__NFUN_303__(InvClassName)))
		{
			return true;
		}
	}
	return false;
	return;
}
