Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_NavigationPoint.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0xA7
	foreach C.__NFUN_304__(Class'Engine.NavigationPoint', N, UseTag)
	{
		switch(Action)
		{
			// End:0x2D
			case 0:
				// End:0xA6
				break;
			// End:0x5A
			case 1:
				N.bBlocked = GetBooleanValueFor(N.bBlocked);
				// End:0xA6
				break;
			// End:0x87
			case 2:
				N.bOneWayPath = GetBooleanValueFor(N.bOneWayPath);
				// End:0xA6
				break;
			// End:0xA3
			case 3:
				SetIntValueFor(N.ExtraCost);
				// End:0xA6
				break;
			// End:0xFFFF
			default:
				break;
		}		
	}	
	return false;
	return;
}
