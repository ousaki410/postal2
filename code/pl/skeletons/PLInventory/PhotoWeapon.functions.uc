// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.PhotoWeapon.AddToAskedList

function AddToAskedList()
{
	local @NULL Other;

	AskedPawns.Insert(AskedPawns.Length, 1);
	AskedPawns[__NFUN_147__(AskedPawns.Length, 1)] = Other;
	return;
}

// obj decompile PLInventory.PhotoWeapon.CauseAltFire

function CauseAltFire()
{
	AmmoType.AddAmmo(1);
	P2GameInfoSingle(Level.Game).CheckForErrandCompletion(self, none, none, P2Player(Pawn(Owner).Controller), false);
	// End:0x7E
	if(__NFUN_130__(__NFUN_119__(AmmoType, none), __NFUN_154__(AmmoType.AmmoAmount, AmmoType.MaxAmmo)))
	{
		__NFUN_113__('ReturnToIdle');
	}
	return;
}

// obj decompile PLInventory.PhotoWeapon.Fire

simulated function Fire()
{
	local float f;

	// End:0x2C
	if(__NFUN_150__(AmmoType.AmmoAmount, AmmoType.MaxAmmo))
	{
		super.Fire(f);
	}
	return;
}

// obj decompile PLInventory.PhotoWeapon.HavePreviouslyAsked

function HavePreviouslyAsked()
{
	local @NULL Other;

	i = 0;
	J0x07:

	// End:0x38 [Loop If]
	if(__NFUN_150__(i, AskedPawns.Length))
	{
		// End:0x2E
		if(__NFUN_114__(Other, AskedPawns[i]))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return false;
	return;
}

// obj decompile PLInventory.PhotoWeapon.NormalFire.AltFire

simulated function AltFire()
{
	local float f;

	return;
}

// obj decompile PLInventory.PhotoWeapon.NormalFire.BeginState

function BeginState()
{
	CurrentAskTime = 0.0000000;
	AskTime = __NFUN_172__(98.0000000, __NFUN_171__(30.0000000, WeaponSpeedShoot1));
	return;
}

// obj decompile PLInventory.PhotoWeapon.NormalFire.DecideNextState

function DecideNextState()
{
	// End:0x22
	if(__NFUN_132__(__NFUN_129__(bHasAskedSomeone), __NFUN_114__(AskedPawnController, none)))
	{
		__NFUN_113__('ReturnToIdle');		
	}
	else
	{
		__NFUN_113__('WaitForResponse');
	}
	return;
}

// obj decompile PLInventory.PhotoWeapon.NormalFire.Fire

simulated function Fire()
{
	local float f;

	return;
}

// obj decompile PLInventory.PhotoWeapon.NormalFire.Tick

function Tick()
{
	local float DeltaTime;

	CurrentAskTime = __NFUN_244__(__NFUN_174__(CurrentAskTime, DeltaTime), AskTime);
	// End:0x2E
	if(__NFUN_180__(CurrentAskTime, AskTime))
	{
		DecideNextState();
	}
	return;
}

// obj decompile PLInventory.PhotoWeapon.PlayFiring

simulated function PlayFiring()
{
	__NFUN_259__('Gesture_Begin', WeaponSpeedShoot1, 0.0500000);
	return;
}

// obj decompile PLInventory.PhotoWeapon.PlayGestureEnd

simulated function PlayGestureEnd()
{
	__NFUN_259__('Gesture_End', WeaponSpeedShoot1, 0.0500000);
	return;
}

// obj decompile PLInventory.PhotoWeapon.PlayGestureLoop

simulated function PlayGestureLoop()
{
	__NFUN_260__('Gesture_Loop', WeaponSpeedShoot1, 0.0500000);
	return;
}

// obj decompile PLInventory.PhotoWeapon.PlayReactionDialog

simulated function PlayReactionDialog()
{
	switch(AmmoType.AmmoAmount)
	{
		// End:0x6C
		case 2:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeReact1);
			// End:0x292
			break;
		// End:0xC8
		case 3:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeReact2);
			// End:0x292
			break;
		// End:0x124
		case 4:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeReact3);
			// End:0x292
			break;
		// End:0x180
		case 5:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeReact4);
			// End:0x292
			break;
		// End:0x1DC
		case 6:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeReact5);
			// End:0x292
			break;
		// End:0x238
		case 7:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeReact6);
			// End:0x292
			break;
		// End:0xFFFF
		default:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeReact7);
			// End:0x292
			break;
			break;
	}
	return;
}

// obj decompile PLInventory.PhotoWeapon.PlaySamePersonDialog

simulated function PlaySamePersonDialog()
{
	P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeAskSomeoneElse);
	return;
}

// obj decompile PLInventory.PhotoWeapon.ReturnToIdle.AltFire

simulated function AltFire()
{
	local float f;

	return;
}

// obj decompile PLInventory.PhotoWeapon.ReturnToIdle.AnimEnd

event AnimEnd()
{
	local int Channel;

	__NFUN_113__('Idle');
	return;
}

// obj decompile PLInventory.PhotoWeapon.ReturnToIdle.BeginState

function BeginState()
{
	PlayGestureEnd();
	// End:0x48
	if(__NFUN_150__(AmmoType.AmmoAmount, AmmoType.MaxAmmo))
	{
		// End:0x39
		if(bPreviouslyAsked)
		{
			PlaySamePersonDialog();			
		}
		else
		{
			// End:0x48
			if(bHasAskedSomeone)
			{
				PlayReactionDialog();
			}
		}
	}
	AskedPawnController = none;
	return;
}

// obj decompile PLInventory.PhotoWeapon.ReturnToIdle.Fire

simulated function Fire()
{
	local float f;

	return;
}

// obj decompile PLInventory.PhotoWeapon.ReturnToIdleDelay.AltFire

simulated function AltFire()
{
	local float f;

	return;
}

// obj decompile PLInventory.PhotoWeapon.ReturnToIdleDelay.BeginState

function BeginState()
{
	__NFUN_280__(RandRange(PhotoGestureEndDelay.Min, PhotoGestureEndDelay.Max), false);
	return;
}

// obj decompile PLInventory.PhotoWeapon.ReturnToIdleDelay.Fire

simulated function Fire()
{
	local float f;

	return;
}

// obj decompile PLInventory.PhotoWeapon.ReturnToIdleDelay.Timer

function Timer()
{
	__NFUN_113__('ReturnToIdle');
	return;
}

// obj decompile PLInventory.PhotoWeapon.TraceFire

function TraceFire()
{
	local float Accuracy;

	TurnOffHint();
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StartTrace = GetFireStart(X, Y, Z);
	AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
	EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(__NFUN_174__(YOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Y), float(1000))), __NFUN_212__(__NFUN_213__(__NFUN_174__(ZOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Z), float(1000)));
	X = Vector(AdjustedAim);
	__NFUN_223__(EndTrace, __NFUN_213__(TraceDist, X));
	p2p = P2Player(Instigator.Controller);
	// End:0x202
	if(__NFUN_119__(p2p, none))
	{
		Other = __NFUN_277__(LastHitLocation, HitNormal, EndTrace, StartTrace, true);
		// End:0x142
		if(__NFUN_119__(Other, none))
		{
			EndTrace = LastHitLocation;
		}
		AskingState = 1;
		p2p.DudeAskForMoney(EndTrace, AskRadius, Other, bMoneyGoesToCharity);
		bHasAskedSomeone = __NFUN_119__(p2p.InterestPawn, none);
		// End:0x202
		if(bHasAskedSomeone)
		{
			// End:0x1C8
			if(__NFUN_119__(p2p.InterestPawn.Controller, none))
			{
				AskedPawnController = p2p.InterestPawn.Controller;
			}
			bPreviouslyAsked = HavePreviouslyAsked(p2p.InterestPawn);
			// End:0x202
			if(__NFUN_129__(bPreviouslyAsked))
			{
				AddToAskedList(p2p.InterestPawn);
			}
		}
	}
	return;
}

// obj decompile PLInventory.PhotoWeapon.WaitForResponse.AltFire

simulated function AltFire()
{
	local float f;

	return;
}

// obj decompile PLInventory.PhotoWeapon.WaitForResponse.BeginState

function BeginState()
{
	PlayGestureLoop();
	__NFUN_280__(0.1000000, false);
	return;
}

// obj decompile PLInventory.PhotoWeapon.WaitForResponse.Fire

simulated function Fire()
{
	local float f;

	return;
}

// obj decompile PLInventory.PhotoWeapon.WaitForResponse.Timer

function Timer()
{
	// End:0x45
	if(__NFUN_132__(__NFUN_130__(__NFUN_129__(AskedPawnController.__NFUN_281__('CheckToDonate')), __NFUN_129__(AskedPawnController.__NFUN_281__('ScreamingStill'))), __NFUN_114__(AskedPawnController, none)))
	{
		__NFUN_113__('ReturnToIdleDelay');		
	}
	else
	{
		__NFUN_280__(0.1000000, false);
	}
	return;
}

// obj decompile PLInventory.PhotoWeapon.wisewang

exec function wisewang()
{
	AmmoType.AddAmmo(999);
	P2GameInfoSingle(Level.Game).CheckForErrandCompletion(self, none, none, P2Player(Pawn(Owner).Controller), false);
	return;
}
