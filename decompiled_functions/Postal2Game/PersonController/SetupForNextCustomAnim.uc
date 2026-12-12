Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.LoopCustomAnim.SetupForNextCustomAnim'
function SetupForNextCustomAnim()
{
	// End:0x44
	if(__NFUN_154__(MyPawn.CustomAnim.LoopCount, -1))
	{
		CCurrentAction = __NFUN_167__(MyPawn.CustomAnim.Actions.Length);		
	}
	else
	{
		__NFUN_165__(CCurrentAction);
	}
	// End:0xE7
	if(__NFUN_153__(CCurrentAction, MyPawn.CustomAnim.Actions.Length))
	{
		__NFUN_165__(CTotalLoopCount);
		TriggerEvent(MyPawn.CustomAnim.PostTrigger, self, Pawn);
		// End:0xE0
		if(__NFUN_130__(__NFUN_151__(MyPawn.CustomAnim.LoopCount, 0), __NFUN_153__(CTotalLoopCount, MyPawn.CustomAnim.LoopCount)))
		{
			__NFUN_113__('Thinking');
			return;
		}
		CCurrentAction = 0;
	}
	CCurrentLoopCount = 0;
	TriggerEvent(MyPawn.CustomAnim.Actions[CCurrentAction].PreTrigger, self, Pawn);
	// End:0x151
	if(MyPawn.CustomAnim.Actions[CCurrentAction].bAddBolton)
	{
		MyPawn.SetupTempBolton();
	}
	PlayCurrentCustomAnim();
	CurrentFloat = MyPawn.CustomAnim.Actions[CCurrentAction].Duration;
	return;
}
