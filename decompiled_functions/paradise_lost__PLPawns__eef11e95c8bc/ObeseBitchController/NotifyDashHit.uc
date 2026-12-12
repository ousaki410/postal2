Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.NotifyDashHit'
function NotifyDashHit()
{
	// End:0xBF
	if(__NFUN_130__(IsCloseEnoughToHit(), IsInFacingAngle(PostalDude, DashHitAngle)))
	{
		PostalDude.TakeDamage(int(DashDamage), Pawn, PostalDude.Location, __NFUN_212__(__NFUN_226__(__NFUN_216__(PostalDude.Location, Pawn.Location)), DashMomentum), DashDamageType);
		SendPawnFlying(PostalDude, DashHitFlyVel, __NFUN_171__(DashHitRadius, GetAttackScale()));
		Pawn.__NFUN_264__(DashHitSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	}
	return;
}
