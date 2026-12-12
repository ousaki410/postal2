Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.ShouldUseDashAttack'
function ShouldUseDashAttack()
{
	local bool ReturnValue;

	// End:0x1A
	if(__NFUN_132__(__NFUN_129__(IsPostalDudeValid()), __NFUN_129__(bCanUseDash)))
	{
		return false;
	}
	// End:0x40
	if(__NFUN_129__(__NFUN_548__(PostalDude.Location, Pawn.Location)))
	{
		return false;
	}
	return true;
	return;
}
