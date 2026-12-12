Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.CanUseGaryHeads'
function CanUseGaryHeads()
{
	local bool ReturnValue;

	return false;
	// End:0x1D
	if(__NFUN_153__(MyPawn.orbitheads.Length, Spit_GaryHead_Max))
	{
		return false;
	}
	// End:0x3E
	if(__NFUN_176__(__NFUN_175__(Level.TimeSeconds, Spit_GaryHead_Last), Spit_GaryHead_Cooldown))
	{
		return false;
	}
	return true;
	return;
}
