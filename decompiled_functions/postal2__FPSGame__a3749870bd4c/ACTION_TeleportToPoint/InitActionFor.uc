Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_TeleportToPoint.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	Dest = C.SequenceScript.GetMoveTarget();
	// End:0x61
	if(__NFUN_130__(__NFUN_255__(DestinationTag, 'None'), __NFUN_255__(DestinationTag, 'None')))
	{
		// End:0x60
		foreach C.__NFUN_304__(Class'Engine.Actor', Dest, DestinationTag)
		{
			// End:0x60
			break;			
		}		
	}
	P = C.GetInstigator();
	P.__NFUN_267__(Dest.Location);
	P.__NFUN_299__(Dest.Rotation);
	P.OldRotYaw = float(P.Rotation.Yaw);
	return false;
	return;
}
