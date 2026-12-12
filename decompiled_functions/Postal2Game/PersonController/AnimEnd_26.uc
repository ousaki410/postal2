Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RestAfterBigHurt.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0xAB
	if(__NFUN_154__(Channel, 0))
	{
		CurrentFloat = __NFUN_175__(CurrentFloat, float(1));
		// End:0x4E
		if(__NFUN_177__(CurrentFloat, float(0)))
		{
			MyPawn.PlayRestStanding();			
		}
		else
		{
			// End:0xA4
			if(__NFUN_119__(Attacker, none))
			{
				MyPawn.ChangeAnimation();
				InterestPawn = Attacker;
				SetAttacker(InterestPawn);
				// End:0x9A
				if(MyPawn.bHasViolentWeapon)
				{
					__NFUN_113__('AssessAttacker');					
				}
				else
				{
					__NFUN_113__('FleeFromPisser');
				}				
			}
			else
			{
				__NFUN_113__('Thinking');
			}
		}
	}
	return;
}
