Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ErrandGoalGetInvClassFromPerson.CheckForCompletion'
function CheckForCompletion()
{
	local @NULL Other;

	invcheck = Inventory(Other);
	// End:0x81
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(invcheck, none), __NFUN_255__(InvClassName, 'None')), invcheck.__NFUN_303__(InvClassName)), __NFUN_119__(ActionPawn, none)), __NFUN_151__(ActionPawn.Health, 0)), __NFUN_254__(ActionPawn.Tag, TalkToMeTag)))
	{
		return true;
	}
	return false;
	return;
}
