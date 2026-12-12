Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.NotifyRangedAttack'
function NotifyRangedAttack()
{
	local @NULL projStart;

	// End:0x11C
	if(__NFUN_119__(UrineProjectileClass, none))
	{
		projStart = __NFUN_215__(Pawn.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, UrineFireOffset));
		ProjRot = Class'Postal2Extras.P2EMath'.static.GetProjectileTrajectory(projStart, Enemy.Location, UrineProjectileSpeed, Enemy.Velocity, UrineProjectileSpread, Pawn.PhysicsVolume.Gravity.Z, bLeadTarget);
		UrineProj = __NFUN_278__(UrineProjectileClass,,, projStart, ProjRot);
		// End:0x11C
		if(__NFUN_119__(UrineProj, none))
		{
			// End:0xFF
			if(__NFUN_119__(VomitProjectile(UrineProj), none))
			{
				VomitProjectile(UrineProj).PrepVelocity(__NFUN_212__(Vector(ProjRot), UrineProjectileSpeed));				
			}
			else
			{
				UrineProj.Velocity = __NFUN_212__(Vector(ProjRot), UrineProjectileSpeed);
			}
		}
	}
	return;
}
