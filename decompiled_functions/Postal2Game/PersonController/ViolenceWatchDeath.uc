Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ViolenceWatchDeath'
function ViolenceWatchDeath()
{
	local @NULL DyingPawn;

	tryrand = __NFUN_195__();
	// End:0x70
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(DyingPawn), none), __NFUN_129__(P2Pawn(DyingPawn).bHasHead)), __NFUN_132__(__NFUN_114__(P2MoCapPawn(DyingPawn), none), __NFUN_155__(int(P2MoCapPawn(DyingPawn).MyRace), int(8)))))
	{
		CheckToPuke(0.7000000);
	}
	// End:0x97
	if(__NFUN_176__(tryrand, 0.3000000))
	{
		GotoStateSave('LaughAtSomething');
		StateChange = 1;
		return;		
	}
	else
	{
		// End:0xBE
		if(__NFUN_176__(tryrand, 0.6000000))
		{
			GotoStateSave('ClapAtSomething');
			StateChange = 1;
			return;			
		}
		else
		{
			Focus = Attacker;
			// End:0xFA
			if(bForceDecision)
			{
				CurrentFloat = __NFUN_174__(__NFUN_171__(__NFUN_195__(), float(5)), float(1));
				GotoStateSave('StareAtSomething');
				StateChange = 1;
				return;
			}
		}
	}
	return;
}
