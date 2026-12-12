Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.GetOutOfMyWay'
function GetOutOfMyWay()
{
	local @NULL Shouter;

	// End:0xA7
	if(__NFUN_130__(__NFUN_178__(__NFUN_195__(), __NFUN_172__(MyPawn.Cowardice, float(2))), __NFUN_129__(MyPawn.bHasViolentWeapon)))
	{
		// End:0x7B
		if(__NFUN_178__(__NFUN_195__(), MyPawn.Confidence))
		{
			SetAttacker(Shouter);
			DangerPos = Shouter.Location;
			GotoStateSave('FleeFromAttacker');
			StateChange = 1;			
		}
		else
		{
			InterestPawn = Shouter;
			InterestPawn2 = AttackingShouter;
			GotoStateSave('QuakeBetweenAttackers');
			StateChange = 1;
		}		
	}
	else
	{
		// End:0xFD
		if(SameGang(Shouter))
		{
			// End:0xE2
			if(__NFUN_130__(__NFUN_119__(Attacker, none), Attacker.HasPantsDown()))
			{
				StrategicSideStep(StateChange);				
			}
			else
			{
				MyPawn.ShouldCrouch(true);
				StateChange = 1;
			}			
		}
		else
		{
			RespondToTalker(Shouter, AttackingShouter, 0, StateChange);
		}
	}
	return;
}
