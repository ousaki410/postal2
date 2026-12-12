Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.NotifySmokeBombTeleport'
function NotifySmokeBombTeleport()
{
	local @NULL TeleportLocation;

	// End:0x17
	if(__NFUN_119__(SmokeBombBoltOn, none))
	{
		SmokeBombBoltOn.__NFUN_279__();
	}
	TeleportNode = GetSmokeBombTeleport();
	// End:0x69
	if(__NFUN_119__(SmokeBombEmitter, none))
	{
		__NFUN_278__(SmokeBombEmitter,,, Pawn.Location);
		// End:0x69
		if(__NFUN_119__(TeleportNode, none))
		{
			__NFUN_278__(SmokeBombEmitter,,, TeleportNode.Location);
		}
	}
	// End:0xC0
	if(__NFUN_119__(TeleportNode, none))
	{
		StartTrace = TeleportNode.Location;
		EndTrace = __NFUN_215__(StartTrace, vect(0.0000000, 0.0000000, -1024.0000000));
		Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, false);
	}
	// End:0xFE
	if(__NFUN_119__(Other, none))
	{
		TeleportLocation = __NFUN_215__(HitLocation, __NFUN_213__(Pawn.CollisionHeight, HitNormal));
		Pawn.__NFUN_267__(TeleportLocation);
	}
	return;
}
