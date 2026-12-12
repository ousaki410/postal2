Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CheckDeadBody'
function CheckDeadBody()
{
	local @NULL DeadBodyPawn;

	// End:0x9E
	if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_114__(Attacker, DeadBodyPawn)), __NFUN_119__(DeadBodyPawn, none)), __NFUN_132__(__NFUN_130__(__NFUN_119__(IgnoreBody, DeadBodyPawn), CanSeePawn(MyPawn, DeadBodyPawn, 0.1000000)), DeadBodyPawn.bPlayer)))
	{
		InterestActor = DeadBodyPawn;
		InterestPawn = DeadBodyPawn;
		IgnoreBody = DeadBodyPawn;
		GotoStateSave('InvestigateDeadThing');
		StateChange = 1;
		return;
	}
	return;
}
