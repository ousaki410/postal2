Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.Dead.BeginState'
simulated function BeginState()
{
	// End:0x16
	if(__NFUN_132__(bPendingDelete, bDeleteMe))
	{
		return;
	}
	PlayAnimDead();
	// End:0x4E
	if(__NFUN_130__(bTearOff, __NFUN_154__(int(Level.NetMode), int(NM_DedicatedServer))))
	{
		LifeSpan = 1.0000000;		
	}
	else
	{
		// End:0x8B
		if(__NFUN_132__(__NFUN_154__(int(Level.NetMode), int(NM_Client)), __NFUN_154__(int(Level.NetMode), int(NM_ListenServer))))
		{
			__NFUN_280__(12.0000000, false);
		}
	}
	// End:0xF3
	if(__NFUN_130__(__NFUN_176__(P2GameInfo(Level.Game).LimbsLifetimeMax, float(60)), __NFUN_132__(__NFUN_114__(MyBody, none), __NFUN_129__(MyBody.bHasHead))))
	{
		__NFUN_280__(P2GameInfo(Level.Game).LimbsLifetimeMax, false);
	}
	return;
}
