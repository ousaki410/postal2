Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchShockwave.Timer'
function Timer()
{
	local @NULL HitLocation;

	StartTrace = Location;
	EndTrace = __NFUN_215__(StartTrace, vect(0.0000000, 0.0000000, -1000.0000000));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	// End:0x79
	if(__NFUN_119__(Other, none))
	{
		ExplosionLocation = HitLocation;
		__NFUN_184__(ExplosionLocation.Z, ShockwaveExplosionZOffset);
		__NFUN_278__(ShockwaveExplosionClass,,, ExplosionLocation);
	}
	return;
}
