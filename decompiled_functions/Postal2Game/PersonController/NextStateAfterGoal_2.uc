Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RunToAttacker.NextStateAfterGoal'
function NextStateAfterGoal()
{
	local byte StateChange;

	// End:0xF9
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_254__(MyNextState, 'ShootAtAttacker'), MyPawn.Weapon.bMeleeWeapon), __NFUN_119__(Attacker, none)), CanSeePawn(MyPawn, Attacker, -0.3000000)), __NFUN_177__(__NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location)), __NFUN_174__(P2Weapon(MyPawn.Weapon).MaxRange, Attacker.CollisionRadius))))
	{
		SaveAttackerData();
		SetEndPoint(LastAttackerPos, MyPawn.Weapon.MaxRange);
		SetNextState('ShootAtAttacker', 'FaceHimBeforeLook');
		bStraightPath = UseStraightPath();
		GotoStateSave('RunToAttacker');		
	}
	else
	{
		FPSPawn(Pawn).StopAcc();
		__NFUN_113__(MyNextState, MyNextLabel);
	}
	return;
}
