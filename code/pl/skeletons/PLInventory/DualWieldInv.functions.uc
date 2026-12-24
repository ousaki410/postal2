// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.DualWieldInv.Activated.Activate

function Activate()
{
	return;
}

// obj decompile PLInventory.DualWieldInv.Activated.ChugIt

function ChugIt()
{
	Owner.__NFUN_264__(DrinkSound);
	return;
}

// obj decompile PLInventory.DualWieldInv.Activated.CommentOnIt

function CommentOnIt()
{
	// End:0x40
	if(__NFUN_119__(P2Player(Pawn(Owner).Controller), none))
	{
		P2Player(Pawn(Owner).Controller).CommentOnDualWielding();
	}
	return;
}

// obj decompile PLInventory.DualWieldInv.Activated.SugarRush

function SugarRush()
{
	// End:0x4A
	if(__NFUN_119__(P2Player(Pawn(Owner).Controller), none))
	{
		P2Player(Pawn(Owner).Controller).BeginDualWielding();
		__NFUN_185__(Amount, float(1));
	}
	return;
}
