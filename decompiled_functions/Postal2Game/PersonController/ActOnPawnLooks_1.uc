Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShootAtAttacker.ActOnPawnLooks'
function ActOnPawnLooks()
{
	local @NULL LookAtMe;

	// End:0x35
	if(__NFUN_132__(__NFUN_119__(LookAtMe, Attacker), __NFUN_154__(int(MyPawn.PawnInitialState), int(MyPawn.12))))
	{
		return;
	}
	// End:0x6C
	if(__NFUN_119__(Attacker.Weapon, none))
	{
		ViolenceRank = P2Weapon(Attacker.Weapon).GetViolenceRatio();
	}
	// End:0x20B
	if(__NFUN_130__(__NFUN_177__(ViolenceRank, float(0)), __NFUN_176__(__NFUN_195__(), ViolenceRank)))
	{
		Dir = __NFUN_216__(LastAttackerPos, Pawn.Location);
		DistToAttacker = __NFUN_225__(Dir);
		// End:0x20B
		if(__NFUN_176__(DistToAttacker, P2Weapon(Attacker.Weapon).MinRange))
		{
			// End:0x159
			if(__NFUN_130__(__NFUN_177__(__NFUN_195__(), __NFUN_172__(DistToAttacker, P2Weapon(Attacker.Weapon).MinRange)), __NFUN_176__(__NFUN_195__(), ViolenceRank)))
			{
				Say(MyPawn.myDialog.lCloseToWeapon);
				PrintDialogue("Crap that's a big gun that's too close!");
			}
			checkpoint = __NFUN_216__(MyPawn.Location, __NFUN_213__(P2Weapon(Attacker.Weapon).MinRange, __NFUN_226__(Dir)));
			GetMovePointOrHugWalls(checkpoint, MyPawn.Location, UseSafeRangeMin, true);
			SetEndPoint(checkpoint, 70.0000000);
			SetNextState('ShootAtAttacker', 'FaceHimBeforeLook');
			bStraightPath = UseStraightPath();
			MyPawn.SetMood(0, 1.0000000);
			GotoStateSave('RunToTargetIgnoreAll');
			StateChange = 1;
			return;
		}
	}
	return;
}
