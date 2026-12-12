Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLDudePlayer.ServerGetDown'
function ServerGetDown()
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
	// End:0x400
	if(__NFUN_130__(__NFUN_129__(bStillTalking), __NFUN_119__(P2Pawn(Pawn).myDialog, none)))
	{
		// End:0x2A1
		if(__NFUN_132__(__NFUN_119__(PLHandsWeapon(Pawn.Weapon), none), __NFUN_154__(int(Pawn.Weapon.InventoryGroup), int(Class'PLInventory.PLHandsWeapon'.default.InventoryGroup))))
		{
			SayTime = __NFUN_174__(P2Pawn(Pawn).Say(P2Pawn(Pawn).myDialog.lDude_FuckYou), 0.5000000);
			__NFUN_280__(SayTime, false);
			bStillTalking = true;
			bShoutGetDown = 0;
			// End:0x16F
			if(__NFUN_119__(PLHandsWeapon(Pawn.Weapon), none))
			{
				// End:0x136
				if(__NFUN_178__(__NFUN_195__(), 0.0500000))
				{
					PLHandsWeapon(Pawn.Weapon).PlayAltFiring();					
				}
				else
				{
					PLHandsWeapon(Pawn.Weapon).PlayFiring();
				}
				Pawn.Weapon.__NFUN_113__('ClientFiring');				
			}
			else
			{
				// End:0x1F7
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(PLPostalDude(Pawn), none), __NFUN_129__(P2Weapon(Pawn.Weapon).bHideFoot)), __NFUN_119__(PLPostalDude(Pawn).LeftHandBird, none)), __NFUN_114__(BucketWeapon(Pawn.Weapon), none)))
				{
					PLPostalDude(Pawn).LeftHandBird.__NFUN_113__('NormalFire');
				}
			}
			MyPawn.PlayTellOffAnim();
			peoplecount = 0;
			// End:0x29D
			foreach __NFUN_310__(Class'FPSGame.FPSPawn', CheckP, 1800.0000000, Pawn.Location)
			{
				// End:0x29C
				if(__NFUN_130__(__NFUN_119__(CheckP, Pawn), __NFUN_119__(LambController(CheckP.Controller), none)))
				{
					StateChange = 0;
					LambController(CheckP.Controller).RespondToTalker(MyPawn, P2Pawn(Enemy), 3, StateChange);
					__NFUN_165__(peoplecount);
				}				
			}						
		}
		else
		{
			// End:0x312
			if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
			{
				SayTime = __NFUN_174__(P2Pawn(Pawn).Say(P2Pawn(Pawn).myDialog.lGetDown), 0.5000000);				
			}
			else
			{
				SayTime = __NFUN_174__(P2Pawn(Pawn).Say(P2Pawn(Pawn).myDialog.lGetDownMP), 0.5000000);
			}
			__NFUN_280__(SayTime, false);
			bStillTalking = true;
			bShoutGetDown = 0;
			peoplecount = 0;
			// End:0x3FF
			foreach __NFUN_310__(Class'FPSGame.FPSPawn', CheckP, 1800.0000000, Pawn.Location)
			{
				// End:0x3FE
				if(__NFUN_130__(__NFUN_119__(CheckP, Pawn), __NFUN_119__(LambController(CheckP.Controller), none)))
				{
					StateChange = 0;
					LambController(CheckP.Controller).RespondToTalker(MyPawn, P2Pawn(Enemy), 0, StateChange);
					__NFUN_165__(peoplecount);
				}				
			}			
		}
	}
	return;
}
