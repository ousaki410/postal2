Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WalkToTargetFindAttacker.damageAttitudeTo'
function damageAttitudeTo()
{
	local @NULL Other;

	// End:0x2D
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Other, none), __NFUN_114__(Other, Pawn)), __NFUN_178__(Damage, float(0))))
	{
		return;
	}
	// End:0x72
	if(__NFUN_132__(SameGang(FPSPawn(Other)), __NFUN_130__(FPSPawn(Other).bPlayer, MyPawn.bPlayerIsFriend)))
	{
		return;		
	}
	else
	{
		// End:0xA5
		if(__NFUN_130__(__NFUN_119__(MyPawn.MyBodyFire, none), __NFUN_114__(MyPawn.LastDamageType, Class'BaseFX.OnFireDamage')))
		{
			return;			
		}
		else
		{
			SetAttacker(FPSPawn(Other));
			GetAngryFromDamage(Damage);
			MakeMoreAlert();
			// End:0x133
			if(__NFUN_176__(float(MyPawn.Health), __NFUN_171__(__NFUN_175__(1.0000000, MyPawn.PainThreshold), MyPawn.HealthMax)))
			{
				InterestPawn = Attacker;
				MakeMoreAlert();
				DangerPos = InterestPawn.Location;
				GotoStateSave('FleeFromAttacker');				
			}
			else
			{
				Say(MyPawn.myDialog.lGotHit);
				SetNextState('ShootAtAttacker');
				MyPawn.StopAcc();
				GotoStateSave('AttackedWhileAttacking');
			}
			return;
		}
	}
	return;
}
