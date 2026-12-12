Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.IsDudeBehindACake'
function IsDudeBehindACake()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		return true;
	}
	StartTrace = Pawn.Location;
	EndTrace = PostalDude.Location;
	Other = Pawn.__NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	return __NFUN_119__(SlimBitchCake(Other), none);
	return;
}
