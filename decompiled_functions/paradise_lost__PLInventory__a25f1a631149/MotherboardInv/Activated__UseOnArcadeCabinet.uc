Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.MotherboardInv.Activated.UseOnArcadeCabinet'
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
