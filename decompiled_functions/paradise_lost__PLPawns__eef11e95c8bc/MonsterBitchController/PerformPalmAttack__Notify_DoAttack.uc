Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.PerformPalmAttack.Notify_DoAttack'
function Notify_DoAttack()
{
	local @NULL Effect;

	global.Notify_DoAttack();
	MyPawn.DoRadiusAttack(SlapRadius);
	// End:0x9B
	if(__NFUN_119__(SlapEffect, none))
	{
		Effect = __NFUN_278__(SlapEffect,,, MyPawn.CollisionParts[17].part.Location);
		// End:0x9B
		if(__NFUN_130__(__NFUN_119__(SlapSound, none), __NFUN_119__(Effect, none)))
		{
			Effect.__NFUN_264__(SlapSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
		}
	}
	ShakeCamera(SlapShake);
	return;
}
