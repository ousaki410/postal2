Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkey.PlayFireEffects'
function PlayFireEffects()
{
	local @NULL MuzzleFlashLoc;

	// End:0x89
	if(__NFUN_119__(PistolMuzzleFlash, none))
	{
		MuzzleFlashLoc = __NFUN_215__(PistolBolton.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(PistolBolton.Rotation, PistolFireOffset));
		PistolMuzzleFlash.__NFUN_267__(MuzzleFlashLoc);
		PistolMuzzleFlash.SetDirection(Vector(PistolBolton.Rotation), 0.0000000);
		PistolMuzzleFlash.SpawnParticle(0, 1);
	}
	return;
}
