// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.MotherboardInv.Activated.UseOnArcadeCabinet

function UseOnArcadeCabinet()
{
	local @NULL InstallPoint;

	// End:0x84
	foreach Owner.__NFUN_307__(Class'PLInventory.MotherboardInstallPoint', InstallPoint)
	{
		// End:0x83
		if(__NFUN_130__(__NFUN_129__(InstallPoint.bInstalled), InstallPoint.InstallMotherboard(Pawn(Owner))))
		{
			__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "successfully installed to"), string(InstallPoint)));
			ReduceAmount(1);
			TurnOffHints();
		}		
	}	
	return;
}
