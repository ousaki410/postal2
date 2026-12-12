Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RocketIsAfterMe'
function RocketIsAfterMe()
{
	local @NULL shooter;

	// End:0x16B
	if(__NFUN_548__(MyPawn.Location, therocket.Location))
	{
		DangerPos = therocket.Location;
		__NFUN_184__(DangerPos.X, float(__NFUN_147__(__NFUN_167__(256), 128)));
		__NFUN_184__(DangerPos.Y, float(__NFUN_147__(__NFUN_167__(256), 128)));
		MyPawn.DropBoltons(MyPawn.Velocity);
		UseSafeRangeMin = __NFUN_171__(10.0000000, MyPawn.SafeRangeMin);
		InterestPawn = shooter;
		SetAttacker(shooter);
		// End:0x112
		if(CanSeePoint(MyPawn, therocket.Location, 0.1000000))
		{
			// End:0x104
			if(__NFUN_130__(MyPawn.bHasViolentWeapon, __NFUN_119__(Attacker, none)))
			{
				GotoStateSave('AssessAttacker');				
			}
			else
			{
				GotoStateSave('FleeFromDanger');
			}			
		}
		else
		{
			Focus = therocket;
			InterestActor = therocket;
			// End:0x155
			if(__NFUN_130__(MyPawn.bHasViolentWeapon, __NFUN_119__(Attacker, none)))
			{
				SetNextState('AssessAttacker');				
			}
			else
			{
				SetNextState('FleeFromDanger');
			}
			GotoStateSave('ConfusedByDanger');
		}
	}
	return;
}
