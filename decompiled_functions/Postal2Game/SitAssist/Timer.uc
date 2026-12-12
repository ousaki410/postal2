Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.SitAssist.Timer'
event Timer()
{
	local bool bClear;

	bClear = true;
	i = 0;
	J0x0F:

	// End:0x6D [Loop If]
	if(__NFUN_150__(i, DisabledMeshes.Length))
	{
		// End:0x54
		foreach __NFUN_310__(Class'Engine.Pawn', CheckP, CheckRadius, DisabledMeshes[i].Location)
		{
			bClear = false;
			// End:0x54
			break;			
		}		
		// End:0x63
		if(__NFUN_129__(bClear))
		{
			// [Explicit Break]
			goto J0x6D;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0F;
	}
	J0x6D:

	// End:0xED
	if(bClear)
	{
		i = 0;
		J0x7D:

		// End:0xE8 [Loop If]
		if(__NFUN_150__(i, DisabledMeshes.Length))
		{
			DisabledMeshes[i].__NFUN_262__(DisabledMeshes[i].default.bCollideActors, DisabledMeshes[i].default.bBlockActors, DisabledMeshes[i].default.bBlockPlayers);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x7D;
		}
		__NFUN_279__();
		return;
	}
	__NFUN_280__(1.0000000, false);
	return;
}
