Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.ListKarma'
exec function ListKarma()
{
	local @NULL CheckA;

	// End:0x1B
	if(__NFUN_129__(FPSPlayer(Outer).DebugEnabled()))
	{
		return;
	}
	__NFUN_231__("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%");
	__NFUN_231__("CountKarma: Counting all actors Karma memory.");
	i = 0;
	// End:0x131
	foreach Outer.__NFUN_304__(Class'Engine.Actor', CheckA)
	{
		// End:0x117
		if(__NFUN_132__(__NFUN_154__(int(CheckA.Physics), int(13)), __NFUN_154__(int(CheckA.Physics), int(14))))
		{
			__NFUN_165__(i);
			__NFUN_165__(j);
			// End:0x130
			continue;
		}
		// End:0x130
		if(CheckA.bBlockKarma)
		{
			__NFUN_165__(j);
		}		
	}	
	Max = __NFUN_144__(17, 10);
	__NFUN_231__(__NFUN_112__("CountKarma: Dynamic ragdoll allocation is body and model ", string(Max)));
	__NFUN_161__(i, Max);
	__NFUN_161__(j, Max);
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("CountKarma: Karma 'Body' pool used:	", string(i)), " current max "), string(400)));
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("CountKarma: Karma 'Model' pool used:	", string(j)), " curret max  "), string(800)));
	__NFUN_231__("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%");
	return;
}
