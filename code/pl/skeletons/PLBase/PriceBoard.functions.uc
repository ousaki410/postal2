// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLBase.u

// obj decompile PLBase.PriceBoard.GetPrice

function GetPrice()
{
	local int ReturnValue;

	return GetValue();
	return;
}

// obj decompile PLBase.PriceBoard.PostBeginPlay

event PostBeginPlay()
{
	CurrentValue = DefaultPrice;
	super.PostBeginPlay();
	return;
}

// obj decompile PLBase.PriceBoard.SetPrice

function SetPrice()
{
	local int NewPrice;

	SetValue(NewPrice);
	return;
}
