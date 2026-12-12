Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.FlipMiddleFinger'
function FlipMiddleFinger()
{
	local @NULL CheckP;

	// End:0x12
	if(__NFUN_114__(P2Pawn(Pawn), none))
	{
		return;
	}
	// End:0x2C
	if(__NFUN_114__(Level.Pauser, PlayerReplicationInfo))
	{
		return;
	}
	// End:0x2C3
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bStillTalking), __NFUN_119__(P2Pawn(Pawn).myDialog, none)), P2Weapon(Pawn.Weapon).__NFUN_281__('Idle')))
	{
		// End:0x12C
		if(__NFUN_130__(__NFUN_119__(HandsWeapon(Pawn.Weapon), none), __NFUN_129__(HandsWeapon(Pawn.Weapon).UsingOldHands())))
		{
			HandsWeapon(Pawn.Weapon).__NFUN_113__('NormalFire');
			// End:0xFD
			if(__NFUN_178__(__NFUN_195__(), 0.0500000))
			{
				HandsWeapon(Pawn.Weapon).PlayAltFiring();				
			}
			else
			{
				HandsWeapon(Pawn.Weapon).PlayFiring();
			}
			MyPawn.PlayFlipOffAnim();			
		}
		else
		{
			// End:0x1CB
			if(__NFUN_130__(__NFUN_119__(AWPostalDude(Pawn), none), __NFUN_119__(AWPostalDude(Pawn).LeftHandBird, none)))
			{
				// End:0x1B9
				if(__NFUN_130__(P2Weapon(Pawn.Weapon).bAllowMiddleFinger, __NFUN_129__(P2Weapon(Pawn.Weapon).bOldHands)))
				{
					AWPostalDude(Pawn).LeftHandBird.__NFUN_113__('NormalFire');
				}
				MyPawn.PlayFlipOffAnim();				
			}
			else
			{
				return;
			}
		}
		bFire = 0;
		peoplecount = 0;
		// End:0x26C
		foreach __NFUN_310__(Class'FPSGame.FPSPawn', CheckP, 1800.0000000, Pawn.Location)
		{
			// End:0x26B
			if(__NFUN_130__(__NFUN_119__(CheckP, Pawn), __NFUN_119__(LambController(CheckP.Controller), none)))
			{
				StateChange = 0;
				LambController(CheckP.Controller).RespondToTalker(MyPawn, P2Pawn(Enemy), 3, StateChange);
				__NFUN_165__(peoplecount);
			}			
		}		
		SayTime = __NFUN_174__(P2Pawn(Pawn).Say(P2Pawn(Pawn).myDialog.lDude_FuckYou), 0.5000000);
		__NFUN_280__(SayTime, false);
		bStillTalking = true;
		bShoutGetDown = 0;
	}
	return;
}
