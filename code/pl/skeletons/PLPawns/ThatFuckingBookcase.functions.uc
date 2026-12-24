// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.ThatFuckingBookcase.SetupBoltons

function SetupBoltons()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x11A [Loop If]
	if(__NFUN_150__(i, BookcaseBoltons.Length))
	{
		// End:0x110
		if(__NFUN_130__(__NFUN_130__(__NFUN_255__(BookcaseBoltons[i].BoneName, 'None'), __NFUN_255__(BookcaseBoltons[i].BoneName, 'None')), __NFUN_119__(BookcaseStaticMesh, none)))
		{
			bp = __NFUN_278__(Class'Postal2Game.BoltonPart');
			// End:0x110
			if(__NFUN_119__(bp, none))
			{
				AttachToBone(bp, BookcaseBoltons[i].BoneName);
				bp.SetDrawType(8);
				bp.SetStaticMesh(BookcaseStaticMesh);
				bp.SetDrawScale3D(BookcaseBoltons[i].Scale3D);
				bp.SetRelativeLocation(BookcaseBoltons[i].RelLoc);
				bp.SetRelativeRotation(BookcaseBoltons[i].RelRot);
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	super(AWPerson).SetupBoltons();
	return;
}
