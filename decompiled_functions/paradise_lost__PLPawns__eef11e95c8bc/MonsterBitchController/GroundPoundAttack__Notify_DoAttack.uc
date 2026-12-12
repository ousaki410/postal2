Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.GroundPoundAttack.Notify_DoAttack'
function Notify_DoAttack()
{
	local @NULL Effect1;

	global.Notify_DoAttack();
	MyPawn.DoRadiusAttack(GroundPoundRadius);
	RainRocksFromCeiling();
	// End:0x108
	if(__NFUN_119__(GroundPoundEffect, none))
	{
		Effect1 = __NFUN_278__(GroundPoundEffect,,, MyPawn.CollisionParts[17].part.Location);
		Effect2 = __NFUN_278__(GroundPoundEffect,,, MyPawn.CollisionParts[9].part.Location);
		// End:0x108
		if(__NFUN_119__(GroundPoundSound, none))
		{
			// End:0xCE
			if(__NFUN_119__(Effect1, none))
			{
				Effect1.__NFUN_264__(GroundPoundSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
			}
			// End:0x108
			if(__NFUN_119__(Effect2, none))
			{
				Effect2.__NFUN_264__(GroundPoundSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
			}
		}
	}
	ShakeCamera(GroundPoundShake);
	// End:0x13A
	if(__NFUN_150__(SmashEventsTriggered, SmashEventsMax))
	{
		TriggerEvent('BitchSmash', self, Pawn);
		__NFUN_165__(SmashEventsTriggered);
	}
	return;
}
