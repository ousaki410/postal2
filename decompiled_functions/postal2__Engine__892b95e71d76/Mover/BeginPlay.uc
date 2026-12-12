Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mover.BeginPlay'
simulated function BeginPlay()
{
	// End:0x59
	if(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)))
	{
		// End:0x3E
		if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
		{
			__NFUN_280__(4.0000000, true);			
		}
		else
		{
			__NFUN_280__(1.0000000, true);
		}
		// End:0x59
		if(__NFUN_150__(int(Role), int(ROLE_Authority)))
		{
			return;
		}
	}
	// End:0x88
	if(__NFUN_155__(int(Level.NetMode), int(NM_Client)))
	{
		RealPosition = Location;
		RealRotation = Rotation;
	}
	super.BeginPlay();
	KeyNum = byte(__NFUN_251__(int(KeyNum), 0, __NFUN_147__(8, 1)));
	PhysAlpha = 0.0000000;
	__NFUN_266__(__NFUN_216__(__NFUN_215__(BasePos, KeyPos[int(KeyNum)]), Location));
	__NFUN_299__(__NFUN_316__(BaseRot, KeyRot[int(KeyNum)]));
	// End:0x100
	if(__NFUN_254__(ReturnGroup, 'None'))
	{
		ReturnGroup = Tag;
	}
	return;
}
