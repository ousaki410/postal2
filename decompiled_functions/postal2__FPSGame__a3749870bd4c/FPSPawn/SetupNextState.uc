Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPawn.SetupNextState'
function SetupNextState()
{
	local byte PrepState;

	fpscont = FPSController(Controller);
	// End:0x46
	if(__NFUN_114__(fpscont, none))
	{
		__NFUN_232__(__NFUN_112__(string(self), " ERROR: no fps controller for me"));
		return false;
	}
	switch(PrepState)
	{
		// End:0x57
		case 0:
			return false;
			// End:0x31F
			break;
		// End:0x73
		case 1:
			fpscont.SetToAttackPlayer(UsePlayer);
			// End:0x31F
			break;
		// End:0xF6
		case 22:
			// End:0xDF
			if(__NFUN_254__(AttackTag, 'None'))
			{
				__NFUN_232__(__NFUN_168__(__NFUN_168__("============================", string(self)), "set to AttackTag but no AttackTag is defined!!!"));
			}
			fpscont.SetToAttackTag(AttackTag);
			// End:0x31F
			break;
		// End:0x10D
		case 2:
			fpscont.SetToPanic();
			// End:0x31F
			break;
		// End:0x129
		case 3:
			fpscont.SetToBeScaredOfPlayer(UsePlayer);
			// End:0x31F
			break;
		// End:0x140
		case 4:
			fpscont.SetToHoldPosition();
			// End:0x31F
			break;
		// End:0x157
		case 5:
			fpscont.SetToKickNearest();
			// End:0x31F
			break;
		// End:0x16E
		case 6:
			fpscont.SetToPatrolJail();
			// End:0x31F
			break;
		// End:0x185
		case 7:
			fpscont.SetToDance();
			// End:0x31F
			break;
		// End:0x19C
		case 8:
			fpscont.SetToStandWithGun();
			// End:0x31F
			break;
		// End:0x1B3
		case 9:
			fpscont.SetToStandWithGunReady();
			// End:0x31F
			break;
		// End:0x1CA
		case 10:
			fpscont.SetToPlayArcadeGame();
			// End:0x31F
			break;
		// End:0x1E1
		case 11:
			fpscont.SetToStandInQ();
			// End:0x31F
			break;
		// End:0x1F8
		case 12:
			fpscont.SetToTurret();
			// End:0x31F
			break;
		// End:0x20F
		case 13:
			fpscont.SetToKeyboardType();
			// End:0x31F
			break;
		// End:0x22B
		case 14:
			fpscont.SetToWatchPlayer(UsePlayer);
			// End:0x31F
			break;
		// End:0x247
		case 15:
			fpscont.SetToConfusedWatchPlayer(UsePlayer);
			// End:0x31F
			break;
		// End:0x263
		case 16:
			fpscont.SetToCheerPlayer(UsePlayer);
			// End:0x31F
			break;
		// End:0x27F
		case 17:
			fpscont.SetToLaughAtPlayer(UsePlayer);
			// End:0x31F
			break;
		// End:0x29B
		case 18:
			fpscont.SetToFindCop(UsePlayer);
			// End:0x31F
			break;
		// End:0x2B2
		case 19:
			fpscont.SetToDead();
			// End:0x31F
			break;
		// End:0x2C9
		case 20:
			fpscont.SettoGuitar();
			// End:0x31F
			break;
		// End:0x2DD
		case 21:
			fpscont.SetToCustom();
		// End:0xFFFF
		default:
			__NFUN_232__(__NFUN_112__(__NFUN_112__(string(self), " ERROR: this initial state is not handled: "), string(PrepState)));
			return false;
			break;
	}
	return true;
	return;
}
