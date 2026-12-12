Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.LoopCustomAnim.PlayCurrentCustomAnim'
function PlayCurrentCustomAnim()
{
	// End:0x52
	if(__NFUN_180__(MyPawn.CustomAnim.Actions[CCurrentAction].AnimRate, float(0)))
	{
		MyPawn.CustomAnim.Actions[CCurrentAction].AnimRate = 1.0000000;
	}
	// End:0xA4
	if(__NFUN_180__(MyPawn.CustomAnim.Actions[CCurrentAction].TweenTime, float(0)))
	{
		MyPawn.CustomAnim.Actions[CCurrentAction].TweenTime = 0.1500000;
	}
	MyPawn.__NFUN_259__(MyPawn.CustomAnim.Actions[CCurrentAction].AnimName, MyPawn.CustomAnim.Actions[CCurrentAction].AnimRate, MyPawn.CustomAnim.Actions[CCurrentAction].TweenTime);
	return;
}
