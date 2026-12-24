// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.PL_DildoAttachment.Destroyed

event Destroyed()
{
	// End:0x32
	if(__NFUN_119__(Jelly, none))
	{
		Instigator.DetachFromBone(Jelly);
		Jelly.__NFUN_279__();
		Jelly = none;
	}
	super.Destroyed();
	return;
}

// obj decompile PLInventory.PL_DildoAttachment.PostBeginPlay

function PostBeginPlay()
{
	Jelly = __NFUN_278__(Class'PLInventory.PL_Dildo_JellyAttachment');
	Instigator.AttachToBone(Jelly, 'MALE01 L Hand');
	super.PostBeginPlay();
	return;
}
