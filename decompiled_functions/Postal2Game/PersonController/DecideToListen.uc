Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.DecideToListen'
function DecideToListen()
{
	local @NULL Shouter;

	// End:0xA6
	if(__NFUN_154__(int(MyPawn.Physics), int(1)))
	{
		// End:0x89
		if(__NFUN_132__(__NFUN_178__(__NFUN_195__(), MyPawn.Rebel), __NFUN_154__(int(MyPawn.PawnInitialState), int(MyPawn.12))))
		{
			PrintDialogue("Go screw yourself!");
			Say(MyPawn.myDialog.lDefiant);
		}
		InterestPawn = Shouter;
		GotoStateSave('WatchFireFromSafeRange', 'ListenToFocus');
		return;
	}
	return;
}
