Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerPawn_Pisstrap.GetAnimIdle'
simulated function GetAnimIdle()
{
	local name ReturnValue;

	// End:0x1D
	if(__NFUN_154__(__NFUN_167__(1), 0))
	{
		AmbientSound = Idle1Sound;
		return 'Idle1';		
	}
	else
	{
		AmbientSound = Idle2Sound;
		return 'Idle2';
	}
	return;
}
