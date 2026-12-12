Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.StartConversation'
function StartConversation()
{
	local @NULL Other;

	// End:0x137
	if(__NFUN_130__(__NFUN_119__(Other, Attacker), __NFUN_119__(InterestPawn2, Other)))
	{
		per = PersonController(Other.Controller);
		// End:0x137
		if(__NFUN_130__(__NFUN_119__(per, none), __NFUN_119__(per.InterestPawn2, MyPawn)))
		{
			per.CanStartConversation(MyPawn, StateChange);
			// End:0x137
			if(__NFUN_154__(int(StateChange), 1))
			{
				StateChange = 0;
				per.Focus = MyPawn;
				per.InterestPawn = MyPawn;
				Focus = per.MyPawn;
				InterestPawn = Other;
				// End:0x137
				if(__NFUN_178__(__NFUN_225__(__NFUN_216__(Other.Location, MyPawn.Location)), float(__NFUN_144__(2, 50))))
				{
					per.GotoStateSave('StandAround');
					SetupBackStep(50.0000000, 50.0000000);
					MyOldState = 'IdleConversation';
					StateChange = 1;
				}
			}
		}
	}
	return;
}
