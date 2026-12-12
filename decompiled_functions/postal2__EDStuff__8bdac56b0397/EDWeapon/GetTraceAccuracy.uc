Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.GetTraceAccuracy'
simulated function GetTraceAccuracy()
{
	local float ReturnValue;

	switch(FireMode)
	{
		// End:0x12
		case 0:
			return TraceAccuracySemi;
		// End:0x1D
		case 1:
			return TraceAccuracyBurst;
		// End:0x28
		case 2:
			return TraceAccuracyAuto;
		// End:0xFFFF
		default:
			return TraceAccuracy;
			break;
	}
	return;
}
