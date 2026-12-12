Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedController.SetFireYaw'
function SetFireYaw()
{
	local int FireYaw;

	FireYaw = __NFUN_156__(FireYaw, 65535);
	// End:0xAD
	if(__NFUN_130__(__NFUN_177__(__NFUN_186__(float(__NFUN_147__(FireYaw, __NFUN_156__(Rotation.Yaw, 65535)))), float(8192)), __NFUN_176__(__NFUN_186__(float(__NFUN_147__(FireYaw, __NFUN_156__(Rotation.Yaw, 65535)))), float(57343))))
	{
		// End:0x96
		if(ClockwiseFrom_IntInt(FireYaw, Rotation.Yaw))
		{
			FireYaw = __NFUN_146__(Rotation.Yaw, 8192);			
		}
		else
		{
			FireYaw = __NFUN_147__(Rotation.Yaw, 8192);
		}
	}
	return FireYaw;
	return;
}
