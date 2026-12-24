// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLBase.u

// obj decompile PLBase.NumericSign.GetValue

function GetValue()
{
	local int ReturnValue;

	return CurrentValue;
	return;
}

// obj decompile PLBase.NumericSign.PostBeginPlay

event PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	// End:0x7E
	if(__NFUN_150__(DigitMaterials.Length, 10))
	{
		__NFUN_232__(__NFUN_168__(string(self), "NOT ALL DIGIT MATERIALS WERE DEFINED =========================================================="));		
	}
	else
	{
		// End:0xF2
		if(__NFUN_154__(DigitSkinIndex.Length, 0))
		{
			__NFUN_232__(__NFUN_168__(string(self), "NO DIGIT SKIN INDEXES DEFINED ================================================================="));
		}
	}
	UpdateBoard();
	return;
}

// obj decompile PLBase.NumericSign.SetValue

function SetValue()
{
	local int NewValue;

	CurrentValue = NewValue;
	UpdateBoard();
	return;
}

// obj decompile PLBase.NumericSign.UpdateBoard

function UpdateBoard()
{
	local string StrPrice;

	i = 0;
	J0x07:

	// End:0x3A [Loop If]
	if(__NFUN_150__(i, DigitSkinIndex.Length))
	{
		Skins[DigitSkinIndex[i]] = DigitMaterials[0];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	StrPrice = string(CurrentValue);
	__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "updating value to"), StrPrice));
	i = 0;
	J0x6F:

	// End:0xD6 [Loop If]
	if(__NFUN_150__(i, __NFUN_125__(StrPrice)))
	{
		// End:0xCC
		if(__NFUN_152__(__NFUN_147__(__NFUN_125__(StrPrice), i), DigitSkinIndex.Length))
		{
			Skins[DigitSkinIndex[__NFUN_147__(__NFUN_147__(__NFUN_125__(StrPrice), i), 1)]] = DigitMaterials[int(__NFUN_127__(StrPrice, i, 1))];
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x6F;
	}
	return;
}
