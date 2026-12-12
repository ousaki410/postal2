Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RestFromFlashbang.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0x127
	if(__NFUN_154__(Channel, 0))
	{
		CurrentFloat = __NFUN_175__(CurrentFloat, float(1));
		__NFUN_185__(DistanceRun, __NFUN_171__(MyPawn.Fitness, float(3000)));
		// End:0x65
		if(__NFUN_176__(DistanceRun, float(0)))
		{
			DistanceRun = 0.0000000;
		}
		// End:0x84
		if(__NFUN_177__(CurrentFloat, float(0)))
		{
			MyPawn.PlayPantingAnim();			
		}
		else
		{
			DistanceRun = 0.0000000;
			MyPawn.ChangeAnimation();
			// End:0xB4
			if(__NFUN_114__(Attacker, none))
			{
				SetAttacker(InterestPawn);
			}
			DangerPos = MyPawn.Location;
			UseSafeRangeMin = __NFUN_171__(2.0000000, MyPawn.SafeRangeMin);
			// End:0x11C
			if(__NFUN_119__(Attacker, none))
			{
				// End:0x10E
				if(MyPawn.bHasViolentWeapon)
				{
					GotoStateSave('AssessAttacker');					
				}
				else
				{
					GotoStateSave('WatchForViolence');
				}				
			}
			else
			{
				GotoStateSave('WatchForViolence');
			}
		}
	}
	return;
}
