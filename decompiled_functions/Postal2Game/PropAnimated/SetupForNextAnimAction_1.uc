Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PropAnimated.LoopAnims.SetupForNextAnimAction'
function SetupForNextAnimAction()
{
	// End:0x29
	if(__NFUN_154__(DesiredGlobalLoopCount, -1))
	{
		CCurrentAction = __NFUN_167__(AnimAction.Actions.Length);		
	}
	else
	{
		__NFUN_165__(CCurrentAction);
	}
	// End:0x9E
	if(__NFUN_153__(CCurrentAction, AnimAction.Actions.Length))
	{
		__NFUN_165__(CTotalLoopCount);
		TriggerEvent(AnimAction.PostTrigger, self, none);
		// End:0x97
		if(__NFUN_130__(__NFUN_151__(DesiredGlobalLoopCount, 0), __NFUN_153__(CTotalLoopCount, DesiredGlobalLoopCount)))
		{
			__NFUN_113__('None');
			// End:0x95
			if(bDestroyOnCompletion)
			{
				__NFUN_279__();
			}
			return;
		}
		CCurrentAction = 0;
	}
	CCurrentLoopCount = 0;
	TriggerEvent(AnimAction.Actions[CCurrentAction].PreTrigger, self, none);
	PlayCurrentAnimAction();
	CurrentFloat = int(AnimAction.Actions[CCurrentAction].Duration);
	return;
}
