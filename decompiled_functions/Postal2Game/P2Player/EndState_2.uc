Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.WaitMapScreen.EndState'
function EndState()
{
	local @NULL TriggerMe;

	super.EndState();
	ResetMapReminder(true);
	// End:0xB2
	if(bErrandCompleted)
	{
		// End:0x51
		if(__NFUN_255__(CompletionTrigger, 'None'))
		{
			// End:0x50
			foreach __NFUN_304__(Class'Engine.Actor', TriggerMe, CompletionTrigger)
			{
				TriggerMe.Trigger(none, Pawn);				
			}			
		}
		// End:0xAA
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(InterestPawn, none), __NFUN_151__(InterestPawn.Health, 0)), __NFUN_119__(LambController(InterestPawn.Controller), none)))
		{
			LambController(InterestPawn.Controller).DudeErrandComplete();
		}
		bErrandCompleted = false;
	}
	return;
}
