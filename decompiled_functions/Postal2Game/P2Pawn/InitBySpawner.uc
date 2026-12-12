Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.InitBySpawner'
function InitBySpawner()
{
	local @NULL initsp;

	super.InitBySpawner(initsp);
	// End:0x39
	if(__NFUN_181__(initsp.InitVoicePitch, float(-1)))
	{
		VoicePitch = initsp.InitVoicePitch;
	}
	// End:0x67
	if(__NFUN_181__(initsp.InitTwitch, float(-1)))
	{
		Twitch = initsp.InitTwitch;
	}
	// End:0x95
	if(__NFUN_181__(initsp.InitPsychic, float(-1)))
	{
		Psychic = initsp.InitPsychic;
	}
	// End:0xC3
	if(__NFUN_181__(initsp.InitChamp, float(-1)))
	{
		Champ = initsp.InitChamp;
	}
	// End:0xF1
	if(__NFUN_181__(initsp.InitCajones, float(-1)))
	{
		Cajones = initsp.InitCajones;
	}
	// End:0x11F
	if(__NFUN_181__(initsp.InitTemper, float(-1)))
	{
		Temper = initsp.InitTemper;
	}
	// End:0x14D
	if(__NFUN_181__(initsp.InitGlaucoma, float(-1)))
	{
		Glaucoma = initsp.InitGlaucoma;
	}
	// End:0x17B
	if(__NFUN_181__(initsp.InitRat, float(-1)))
	{
		Rat = initsp.InitRat;
	}
	// End:0x1A9
	if(__NFUN_181__(initsp.InitCompassion, float(-1)))
	{
		Compassion = initsp.InitCompassion;
	}
	// End:0x1D7
	if(__NFUN_181__(initsp.InitWarnPeople, float(-1)))
	{
		WarnPeople = initsp.InitWarnPeople;
	}
	// End:0x205
	if(__NFUN_181__(initsp.InitConscience, float(-1)))
	{
		Conscience = initsp.InitConscience;
	}
	// End:0x233
	if(__NFUN_181__(initsp.InitBeg, float(-1)))
	{
		Beg = initsp.InitBeg;
	}
	// End:0x261
	if(__NFUN_181__(initsp.InitPainThreshold, float(-1)))
	{
		PainThreshold = initsp.InitPainThreshold;
	}
	// End:0x28F
	if(__NFUN_181__(initsp.InitReactivity, float(-1)))
	{
		Reactivity = initsp.InitReactivity;
	}
	// End:0x2BD
	if(__NFUN_181__(initsp.InitConfidence, float(-1)))
	{
		Confidence = initsp.InitConfidence;
	}
	// End:0x2EB
	if(__NFUN_181__(initsp.InitRebel, float(-1)))
	{
		Rebel = initsp.InitRebel;
	}
	// End:0x319
	if(__NFUN_181__(initsp.InitCuriosity, float(-1)))
	{
		Curiosity = initsp.InitCuriosity;
	}
	// End:0x347
	if(__NFUN_181__(initsp.InitPatience, float(-1)))
	{
		Patience = initsp.InitPatience;
	}
	// End:0x375
	if(__NFUN_181__(initsp.InitWillDodge, float(-1)))
	{
		WillDodge = initsp.InitWillDodge;
	}
	// End:0x3A3
	if(__NFUN_181__(initsp.InitWillKneel, float(-1)))
	{
		WillKneel = initsp.InitWillKneel;
	}
	// End:0x3D1
	if(__NFUN_181__(initsp.InitWillUseCover, float(-1)))
	{
		WillUseCover = initsp.InitWillUseCover;
	}
	// End:0x3FF
	if(__NFUN_181__(initsp.InitTalkative, float(-1)))
	{
		Talkative = initsp.InitTalkative;
	}
	// End:0x42D
	if(__NFUN_181__(initsp.InitStomach, float(-1)))
	{
		Stomach = initsp.InitStomach;
	}
	// End:0x45B
	if(__NFUN_181__(initsp.InitArmor, float(-1)))
	{
		Armor = initsp.InitArmor;
	}
	// End:0x489
	if(__NFUN_181__(initsp.InitArmorMax, float(-1)))
	{
		ArmorMax = initsp.InitArmorMax;
	}
	// End:0x4B7
	if(__NFUN_181__(initsp.InitGreed, float(-1)))
	{
		Greed = initsp.InitGreed;
	}
	// End:0x4E5
	if(__NFUN_181__(initsp.InitTalkWhileFighting, float(-1)))
	{
		TalkWhileFighting = initsp.InitTalkWhileFighting;
	}
	// End:0x511
	if(__NFUN_155__(initsp.InitMaxMoneyToStart, -1))
	{
		MaxMoneyToStart = initsp.InitMaxMoneyToStart;
	}
	// End:0x530
	if(__NFUN_154__(initsp.InitbScaredOfPantsDown, 0))
	{
		bScaredOfPantsDown = false;		
	}
	else
	{
		// End:0x54C
		if(__NFUN_154__(initsp.InitbScaredOfPantsDown, 1))
		{
			bScaredOfPantsDown = true;
		}
	}
	// End:0x56B
	if(__NFUN_154__(initsp.InitbTeamLeader, 0))
	{
		bTeamLeader = false;		
	}
	else
	{
		// End:0x587
		if(__NFUN_154__(initsp.InitbTeamLeader, 1))
		{
			bTeamLeader = true;
		}
	}
	// End:0x5B5
	if(__NFUN_181__(initsp.InitTakesShotgunHeadShot, float(-1)))
	{
		TakesShotgunHeadShot = initsp.InitTakesShotgunHeadShot;
	}
	// End:0x5E3
	if(__NFUN_181__(initsp.InitTakesRifleHeadShot, float(-1)))
	{
		TakesRifleHeadShot = initsp.InitTakesRifleHeadShot;
	}
	// End:0x611
	if(__NFUN_181__(initsp.InitTakesShovelHeadShot, float(-1)))
	{
		TakesShovelHeadShot = initsp.InitTakesShovelHeadShot;
	}
	// End:0x63F
	if(__NFUN_181__(initsp.InitTakesOnFireDamage, float(-1)))
	{
		TakesOnFireDamage = initsp.InitTakesOnFireDamage;
	}
	// End:0x66D
	if(__NFUN_181__(initsp.InitTakesAnthraxDamage, float(-1)))
	{
		TakesAnthraxDamage = initsp.InitTakesAnthraxDamage;
	}
	// End:0x69B
	if(__NFUN_181__(initsp.InitTakesShockerDamage, float(-1)))
	{
		TakesShockerDamage = initsp.InitTakesShockerDamage;
	}
	// End:0x6BA
	if(__NFUN_154__(initsp.InitbGunCrazy, 0))
	{
		bGunCrazy = false;		
	}
	else
	{
		// End:0x6D6
		if(__NFUN_154__(initsp.InitbGunCrazy, 1))
		{
			bGunCrazy = true;
		}
	}
	// End:0x702
	if(__NFUN_255__(initsp.InitStartInterest, 'None'))
	{
		StartInterest = initsp.InitStartInterest;
	}
	// End:0x730
	if(__NFUN_181__(initsp.InitTakesPistolHeadShot, float(-1)))
	{
		TakesPistolHeadShot = initsp.InitTakesPistolHeadShot;
	}
	// End:0x75E
	if(__NFUN_181__(initsp.InitTakesMachinegunDamage, float(-1)))
	{
		TakesMachinegunDamage = initsp.InitTakesMachinegunDamage;
	}
	// End:0x78C
	if(__NFUN_181__(initsp.InitTalkBeforeFighting, float(-1)))
	{
		TalkBeforeFighting = initsp.InitTalkBeforeFighting;
	}
	// End:0x7BA
	if(__NFUN_181__(initsp.InitWeapChangeDist, float(-1)))
	{
		WeapChangeDist = initsp.InitWeapChangeDist;
	}
	// End:0x7E8
	if(__NFUN_181__(initsp.InitFitness, float(-1)))
	{
		Fitness = initsp.InitFitness;
	}
	// End:0x807
	if(__NFUN_154__(initsp.InitbAdvancedFiring, 0))
	{
		bAdvancedFiring = false;		
	}
	else
	{
		// End:0x823
		if(__NFUN_154__(initsp.InitbAdvancedFiring, 1))
		{
			bAdvancedFiring = true;
		}
	}
	// End:0x96A
	if(__NFUN_151__(initsp.InitBaseEquipment.Length, 0))
	{
		i = 0;
		J0x83F:

		// End:0x897 [Loop If]
		if(__NFUN_150__(i, BaseEquipment.Length))
		{
			tmp = FindInventoryType(BaseEquipment[i].WeaponClass);
			// End:0x88D
			if(__NFUN_119__(tmp, none))
			{
				DeleteInventory(tmp);
				tmp.__NFUN_279__();
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x83F;
		}
		BaseEquipment.Remove(0, BaseEquipment.Length);
		i = 0;
		J0x8AB:

		// End:0x96A [Loop If]
		if(__NFUN_150__(i, initsp.InitBaseEquipment.Length))
		{
			// End:0x927
			if(__NFUN_114__(initsp.InitBaseEquipment[i], none))
			{
				__NFUN_231__(__NFUN_168__(__NFUN_168__(string(initsp), "No inventory class in InitBaseEquipment at index"), string(i)));
				// [Explicit Continue]
				goto J0x960;
			}
			BaseEquipment.Length = __NFUN_146__(BaseEquipment.Length, 1);
			BaseEquipment[__NFUN_147__(BaseEquipment.Length, 1)].WeaponClass = initsp.InitBaseEquipment[i];
			J0x960:

			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x8AB;
		}
	}
	// End:0x9A6
	if(__NFUN_255__(initsp.InitPatrolTag, 'None'))
	{
		PatrolTags.Insert(0, 1);
		PatrolTags[0] = initsp.InitPatrolTag;
		BuildPatrolPath();
	}
	return;
}
