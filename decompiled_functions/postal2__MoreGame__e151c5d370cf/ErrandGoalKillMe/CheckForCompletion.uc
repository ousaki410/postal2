Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ErrandGoalKillMe.CheckForCompletion'
function CheckForCompletion()
{
	local @NULL Other;

	// End:0x5B
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(FPSPawn(ActionPawn), none), __NFUN_152__(ActionPawn.Health, 0)), FPSPawn(ActionPawn).bUseForErrands), __NFUN_254__(ActionPawn.Tag, KillMeTag)))
	{
		return true;
	}
	return false;
	return;
}
