Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PropAnimated.LoopAnims.PlayCurrentAnimAction'
function PlayCurrentAnimAction()
{
	local float AnimRate;

	// End:0x2F
	if(__NFUN_180__(AnimAction.Actions[CCurrentAction].AnimRate, float(0)))
	{
		AnimRate = 1.0000000;		
	}
	else
	{
		AnimRate = AnimAction.Actions[CCurrentAction].AnimRate;
	}
	// End:0x7D
	if(__NFUN_180__(AnimAction.Actions[CCurrentAction].TweenTime, float(0)))
	{
		TweenTime = 0.1500000;		
	}
	else
	{
		TweenTime = AnimAction.Actions[CCurrentAction].TweenTime;
	}
	__NFUN_259__(AnimAction.Actions[CCurrentAction].AnimName, AnimRate, TweenTime);
	DesiredLoopCount = AnimAction.Actions[CCurrentAction].LoopCount;
	return;
}
