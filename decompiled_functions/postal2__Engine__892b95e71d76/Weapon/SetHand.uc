Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.SetHand'
simulated function SetHand()
{
	local float hand;

	// End:0x30
	if(__NFUN_180__(hand, float(2)))
	{
		PlayerViewOffset.Y = 0.0000000;
		FireOffset.Y = 0.0000000;
		return;
	}
	SetRightHandedMesh();
	// End:0x9A
	if(__NFUN_180__(hand, float(0)))
	{
		PlayerViewOffset.X = __NFUN_171__(default.PlayerViewOffset.X, 0.8800000);
		PlayerViewOffset.Y = __NFUN_171__(-0.2000000, default.PlayerViewOffset.Y);
		PlayerViewOffset.Z = __NFUN_171__(default.PlayerViewOffset.Z, 1.1200000);		
	}
	else
	{
		PlayerViewOffset.X = default.PlayerViewOffset.X;
		PlayerViewOffset.Y = __NFUN_171__(default.PlayerViewOffset.Y, hand);
		PlayerViewOffset.Z = default.PlayerViewOffset.Z;
		// End:0x105
		if(__NFUN_130__(__NFUN_180__(hand, float(-1)), __NFUN_123__(LeftHandedMesh, "")))
		{
			setLeftHandedMesh();
		}
	}
	FireOffset.Y = __NFUN_171__(default.FireOffset.Y, hand);
	return;
}
