// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.PL_DildoWeapon.Destroyed

simulated function Destroyed()
{
	super(Weapon).Destroyed();
	// End:0x2F
	if(__NFUN_119__(Wre, none))
	{
		DetachFromBone(Wre);
		Wre.__NFUN_279__();
		Wre = none;
	}
	return;
}

// obj decompile PLInventory.PL_DildoWeapon.DropFrom

function DropFrom()
{
	local @NULL StartLocation;

	super(P2Weapon).DropFrom(StartLocation);
	// End:0x34
	if(__NFUN_119__(Wre, none))
	{
		DetachFromBone(Wre);
		Wre.__NFUN_279__();
		Wre = none;
	}
	return;
}

// obj decompile PLInventory.PL_DildoWeapon.PostNetBeginPlay

simulated function PostNetBeginPlay()
{
	local @NULL PC;

	super(P2Weapon).PostNetBeginPlay();
	P = Pawn(Owner);
	PC = PlayerController(P.Controller);
	// End:0x82
	if(__NFUN_130__(__NFUN_130__(P.IsLocallyControlled(), __NFUN_119__(PC, none)), __NFUN_129__(PC.bBehindView)))
	{
		Wre = __NFUN_278__(Class'PLInventory.PL_Dildo');
		AttachToBone(Wre, 'Wre');
	}
	return;
}
