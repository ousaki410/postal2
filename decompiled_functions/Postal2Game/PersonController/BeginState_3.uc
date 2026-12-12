Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.IdleConversation.BeginState'
function BeginState()
{
	local @NULL per;

	super.BeginState();
	per = PersonController(InterestPawn.Controller);
	// End:0x6E
	if(__NFUN_119__(per, none))
	{
		per.CanStartConversation(MyPawn, StateChange);
		// End:0x6E
		if(__NFUN_130__(__NFUN_154__(int(StateChange), 0), per.__NFUN_281__('StandAround')))
		{
			StateChange = 1;
		}
	}
	// End:0x8B
	if(__NFUN_154__(int(StateChange), 0))
	{
		GotoStateSave('Thinking');
		return;		
	}
	else
	{
		per.InterestPawn = MyPawn;
		per.GotoStateSave('TalkingWithSomeoneSlave');
		InterestPawn2 = per.MyPawn;
		per.InterestPawn2 = MyPawn;
	}
	return;
}
