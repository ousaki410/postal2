Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.BlindedByFlashBang'
function BlindedByFlashBang()
{
	local @NULL Doer;

	SetAttacker(Doer);
	SetNextState('AssessAttacker');
	// End:0x9C
	if(__NFUN_177__(__NFUN_195__(), MyPawn.PainThreshold))
	{
		ScreamState = 0;
		// End:0x51
		if(__NFUN_177__(__NFUN_195__(), MyPawn.Reactivity))
		{
			ThrowWeapon();			
		}
		else
		{
			SwitchToHands();
		}
		TryToScream(true);
		FlashbangStartTime = __NFUN_175__(__NFUN_175__(Level.TimeSeconds, __NFUN_171__(__NFUN_195__(), float(2))), __NFUN_171__(MyPawn.Fitness, float(2)));
		__NFUN_113__('ImBlind');		
	}
	else
	{
		GotoStateSave('RestAfterFlashbangHit');
	}
	return;
}
