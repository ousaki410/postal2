// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.CanWeapon.ActivateZackErrand.Fire

function Fire()
{
	local float Value;

	return;
}

// obj decompile PLInventory.CanWeapon.ActivateZackErrandNow

exec function ActivateZackErrandNow()
{
	P2GameInfoSingle(Level.Game).ActivateLocationTex("CollectCharityMoney");
	// End:0x72
	if(__NFUN_119__(P2Player(P2Pawn(Instigator).Controller), none))
	{
		P2Player(P2Pawn(Instigator).Controller).DisplayMapErrands();
	}
	return;
}

// obj decompile PLInventory.CanWeapon.CauseAltFire

function CauseAltFire()
{
	__NFUN_113__('ReceiveMoney');
	return;
}

// obj decompile PLInventory.CanWeapon.CheckForFinishedErrand

function CheckForFinishedErrand()
{
	// End:0x3B
	if(P2GameInfoSingle(Level.Game).IsErrandCompleted("CollectCharityMoney"))
	{
		SwapBackToHands();
	}
	return;
}

// obj decompile PLInventory.CanWeapon.NormalFire.AnimEnd

event AnimEnd()
{
	local int Channel;

	// End:0x95
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(P2Player(Instigator.Controller).InterestPawn, none), __NFUN_114__(P2Player(Instigator.Controller).InterestPawn.Controller, none)), __NFUN_129__(P2Player(Instigator.Controller).InterestPawn.Controller.__NFUN_281__('CheckToDonate'))))
	{
		super.AnimEnd(Channel);		
	}
	else
	{
		PlayFiringIdle();
	}
	return;
}

// obj decompile PLInventory.CanWeapon.Notify_PetitionSigned

simulated function Notify_PetitionSigned()
{
	local @NULL p2p;

	i = 0;
	J0x07:

	// End:0xD0 [Loop If]
	if(__NFUN_150__(i, DonationTable.Length))
	{
		__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(AskedPawn), "vs"), string(DonationTable[i].PawnClass)), string(DonationTable[i].MoneyGiven.Min)), string(DonationTable[i].MoneyGiven.Max)));
		// End:0xC6
		if(AskedPawn.__NFUN_303__(DonationTable[i].PawnClass))
		{
			DonationAmount = int(RandRange(DonationTable[i].MoneyGiven.Min, DonationTable[i].MoneyGiven.Max));
			// [Explicit Break]
			goto J0xD0;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0xD0:

	__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(self), "cause alt fire asked pawn"), string(AskedPawn)), "adding"), string(DonationAmount)));
	PendingMoney = DonationAmount;
	// End:0x13D
	if(__NFUN_119__(Instigator, none))
	{
		p2p = P2Player(Instigator.Controller);
	}
	// End:0x1B0
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_119__(p2p.InterestPawn, none)), __NFUN_119__(PersonController(p2p.InterestPawn.Controller), none)))
	{
		PersonController(p2p.InterestPawn.Controller).CheckTalkerAttention(StateChange);		
	}
	else
	{
		StateChange = 1;
	}
	// End:0x254
	if(__NFUN_154__(int(StateChange), 0))
	{
		// End:0x201
		if(__NFUN_153__(PendingMoney, 100))
		{
			Instigator.PlayOwnedSound(MoneyReceivedLots, 1, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));			
		}
		else
		{
			Instigator.PlayOwnedSound(MoneyReceivedLittle, 1, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
		}
		AmmoType.AddAmmo(PendingMoney);
		__NFUN_165__(DonationsReceived);
		AskingState = 3;		
	}
	else
	{
		AskingState = 2;
	}
	return;
}

// obj decompile PLInventory.CanWeapon.PlayFiring

simulated function PlayFiring()
{
	__NFUN_259__('Gesture_Begin', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
	return;
}

// obj decompile PLInventory.CanWeapon.PlayFiringIdle

simulated function PlayFiringIdle()
{
	__NFUN_259__('Gesture_Loop', WeaponSpeedShoot1, 0.0500000);
	return;
}

// obj decompile PLInventory.CanWeapon.PlayIdleAnim

simulated function PlayIdleAnim()
{
	local @NULL p2p;

	// End:0x31
	if(bWasFiring)
	{
		__NFUN_259__('Gesture_End', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
		bWasFiring = false;		
	}
	else
	{
		// End:0xFA
		if(__NFUN_130__(__NFUN_119__(AmmoType, none), __NFUN_153__(AmmoType.AmmoAmount, AmmoType.MaxAmmo)))
		{
			checkg = P2GameInfoSingle(Level.Game);
			p2p = P2Player(Instigator.Controller);
			// End:0xF1
			if(__NFUN_119__(checkg, none))
			{
				checkg.CheckForErrandCompletion(self, none, none, p2p, false);
				// End:0xF1
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					p2p.GetEntryLevel().EvaluateAchievement(p2p, 'PLCollectMoney', true);
				}
			}
			SwapBackToHands();			
		}
		else
		{
			super.PlayIdleAnim();
		}
	}
	return;
}

// obj decompile PLInventory.CanWeapon.ReceiveMoney.EndState

event EndState()
{
	P2GameInfoSingle(Level.Game).CheckForErrandCompletion(self, none, none, P2Player(Pawn(Owner).Controller), false);
	super.EndState();
	return;
}

// obj decompile PLInventory.CanWeapon.ReceiveMoney.SayThanks

function SayThanks()
{
	switch(DonationsReceived)
	{
		// End:0x62
		case 1:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived1);
			// End:0x2F3
			break;
		// End:0xBE
		case 2:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived2);
			// End:0x2F3
			break;
		// End:0x11A
		case 3:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived3);
			// End:0x2F3
			break;
		// End:0x176
		case 4:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived4);
			// End:0x2F3
			break;
		// End:0x1D2
		case 5:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived5);
			// End:0x2F3
			break;
		// End:0x22E
		case 6:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived6);
			// End:0x2F3
			break;
		// End:0x28A
		case 7:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived7);
			// End:0x2F3
			break;
		// End:0x299
		case 8:
			__NFUN_113__('ActivateZackErrand');
			// End:0x2F3
			break;
		// End:0xFFFF
		default:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived_SeeZack2);
			// End:0x2F3
			break;
			break;
	}
	return;
}

// obj decompile PLInventory.CanWeapon.TraceFire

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
	// End:0x186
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
		AskedPawn = P2MoCapPawn(p2p.InterestPawn);
	}
	bWasFiring = true;
	return;
}
