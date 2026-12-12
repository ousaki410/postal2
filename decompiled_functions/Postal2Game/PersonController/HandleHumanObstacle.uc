Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShootAtAttacker.HandleHumanObstacle'
function HandleHumanObstacle()
{
	local @NULL ObstructingPawn;

	// End:0x4A
	if(__NFUN_119__(PersonController(ObstructingPawn.Controller), none))
	{
		PersonController(ObstructingPawn.Controller).GetOutOfMyWay(MyPawn, P2Pawn(Attacker), StateChange);
	}
	// End:0x59
	if(__NFUN_154__(int(StateChange), 1))
	{
		return;
	}
	GetSideOfHumanObstacle(ObstructingPawn, Attacker, usepoint);
	SetEndPoint(usepoint, 70.0000000);
	SetNextState('LineUpShot');
	bStraightPath = false;
	GotoStateSave('RunToTargetIgnoreAll');
	// End:0x151
	if(__NFUN_132__(__NFUN_129__(FriendWithMe(ObstructingPawn)), __NFUN_176__(__NFUN_195__(), 0.3000000)))
	{
		PrintDialogue("Get out of the way, I'm going to attack! ");
		// End:0x12E
		if(__NFUN_129__(MyPawn.Weapon.bMeleeWeapon))
		{
			SayTime = Say(MyPawn.myDialog.lCleanShot);			
		}
		else
		{
			SayTime = Say(MyPawn.myDialog.lCleanMeleeHit);
		}
	}
	return;
}
