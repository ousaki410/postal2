// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.LawmenBase.PreBeginPlay

function PreBeginPlay()
{
	super(P2MoCapPawn).PreBeginPlay();
	ChameleonOnlyHasGender = 1;
	return;
}

// obj decompile PLPawns.LawmenBase.SetDialogClass

function SetDialogClass()
{
	DialogClass = Class'PLPawns.DialogMaleLawmen';
	return;
}

// obj decompile PLPawns.LawmenBase.SetupAppearance

function SetupAppearance()
{
	local @NULL cham;

	super(P2MoCapPawn).SetupAppearance();
	// End:0x150
	if(__NFUN_130__(bChameleon, __NFUN_119__(P2GameInfo(Level.Game), none)))
	{
		cham = P2GameInfo(Level.Game).GetChameleon();
		// End:0x150
		if(__NFUN_119__(cham, none))
		{
			Skins[2] = Skins[0];
			i = 0;
			J0x6F:

			// End:0xA9 [Loop If]
			if(__NFUN_150__(i, ChamelJacketSkins.Length))
			{
				// End:0x9F
				if(__NFUN_254__(ChamelJacketSkins[i], 'End'))
				{
					UseMax = i;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x6F;
			}
			// End:0xC0
			if(__NFUN_154__(UseMax, 0))
			{
				UseMax = ChamelJacketSkins.Length;
			}
			i = int(__NFUN_171__(cham.MyRand(), float(UseMax)));
			JacketSkin = Material(DynamicLoadObject(string(ChamelJacketSkins[i]), Class'Engine.Material'));
			// End:0x143
			if(__NFUN_114__(JacketSkin, none))
			{
				__NFUN_232__(__NFUN_168__(__NFUN_168__(string(self), "could not load jacket skin"), string(ChamelJacketSkins[i])));				
			}
			else
			{
				Skins[1] = JacketSkin;
			}
		}
	}
	return;
}

// obj decompile PLPawns.LawmenBase.SwapToBurnVictim

simulated function SwapToBurnVictim()
{
	// End:0x3A
	if(Class'Postal2Game.P2Player'.static.BloodMode())
	{
		Skins[2] = BurnSkin;
		// End:0x3A
		if(__NFUN_119__(Skins[1], none))
		{
			Skins[1] = BurnSkin;
		}
	}
	super(AWPerson).SwapToBurnVictim();
	return;
}

// obj decompile PLPawns.LawmenBase.TurnOffPistol

function TurnOffPistol()
{
	return;
}

// obj decompile PLPawns.LawmenBase.TurnOnPistol

function TurnOnPistol()
{
	return;
}
