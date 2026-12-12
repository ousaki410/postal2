Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.DashWallHit.BeginState'
function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	__NFUN_182__(Pawn.GroundSpeed, DashWallHitVelPct);
	Pawn.TakeDamage(int(__NFUN_171__(ObeseBitch.HealthMax, DashWallHitSelfDamagePct)), Pawn, Location, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.P2Damage');
	Pawn.__NFUN_264__(DashHitWallSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	InterpolateSpeed(DashWallHitTime, 0.0000000, 1);
	PlayAnimByDuration(DashWallHitAnim, DashWallHitTime, AnimBlendTime);
	__NFUN_280__(DashWallHitTime, false);
	return;
}
