Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.LoopCustomAnim.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	__NFUN_165__(CCurrentLoopCount);
	// End:0x89
	if(__NFUN_130__(__NFUN_130__(__NFUN_151__(MyPawn.CustomAnim.Actions[CCurrentAction].LoopCount, 0), __NFUN_153__(CCurrentLoopCount, MyPawn.CustomAnim.Actions[CCurrentAction].LoopCount)), __NFUN_180__(CurrentFloat, float(0))))
	{
		FinishCurrentCustomAnim();		
	}
	else
	{
		PlayCurrentCustomAnim();
	}
	return;
}
