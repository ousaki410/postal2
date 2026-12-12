Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_SetMood.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	P = P2Pawn(C.Pawn);
	// End:0x63
	if(__NFUN_114__(P, none))
	{
		__NFUN_232__(__NFUN_168__(string(C), "Pawn is missing or not a P2Pawn, cannot setmood"));		
	}
	else
	{
		P.SetMood(mood, Amount);
	}
	return false;
	return;
}
