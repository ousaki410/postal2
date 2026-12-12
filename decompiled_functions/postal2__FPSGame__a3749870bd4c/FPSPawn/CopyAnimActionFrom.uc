Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPawn.CopyAnimActionFrom'
function CopyAnimActionFrom()
{
	local @NULL A;

	// End:0x1E
	if(__NFUN_114__(TempAnimAction, none))
	{
		TempAnimAction = new (Level) Class'FPSGame.CustomAnimAction';
	}
	TempAnimAction.Bolton = A.Bolton;
	TempAnimAction.LoopCount = A.LoopCount;
	TempAnimAction.PreTrigger = A.PreTrigger;
	TempAnimAction.PostTrigger = A.PostTrigger;
	TempAnimAction.ExitTrigger = A.ExitTrigger;
	TempAnimAction.CollidingStaticMeshTag = A.CollidingStaticMeshTag;
	TempAnimAction.CollidingStaticMeshRadius = A.CollidingStaticMeshRadius;
	TempAnimAction.Actions.Length = A.Actions.Length;
	i = 0;
	J0x10F:

	// End:0x301 [Loop If]
	if(__NFUN_150__(i, A.Actions.Length))
	{
		TempAnimAction.Actions[i].AnimName = A.Actions[i].AnimName;
		TempAnimAction.Actions[i].AnimRate = A.Actions[i].AnimRate;
		TempAnimAction.Actions[i].TweenTime = A.Actions[i].TweenTime;
		TempAnimAction.Actions[i].Duration = A.Actions[i].Duration;
		TempAnimAction.Actions[i].LoopCount = A.Actions[i].LoopCount;
		TempAnimAction.Actions[i].PreTrigger = A.Actions[i].PreTrigger;
		TempAnimAction.Actions[i].PostTrigger = A.Actions[i].PostTrigger;
		TempAnimAction.Actions[i].bAddBolton = A.Actions[i].bAddBolton;
		TempAnimAction.Actions[i].bDestroyBolton = A.Actions[i].bDestroyBolton;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x10F;
	}
	CustomAnim = TempAnimAction;
	return;
}
