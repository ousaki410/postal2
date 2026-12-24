// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.ColdBreathInfo.PostBeginPlay

event PostBeginPlay()
{
	local @NULL P;

	// End:0xAF
	foreach __NFUN_313__(Class'Postal2Game.P2MoCapPawn', P)
	{
		// End:0x4F
		if(__NFUN_130__(__NFUN_119__(P.Controller, none), P.Controller.bIsPlayer))
		{
			UseClass = BreathClassDude;			
		}
		else
		{
			UseClass = BreathClass;
		}
		E = __NFUN_278__(UseClass, P,, P.Location, P.Rotation);
		// End:0xAE
		if(__NFUN_119__(E, none))
		{
			P.AttachToBone(E, 'MALE01 head');
		}		
	}	
	return;
}
