Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.NotifyFireball'
function NotifyFireball()
{
	local @NULL MouthLocation;

	MouthRotation = __NFUN_316__(GetMouthRotation(), FireballRotationOffset);
	MouthLocation = __NFUN_215__(GetMouthLocation(), Class'Postal2Extras.P2EMath'.static.GetOffset(MouthRotation, FireballOffset));
	// End:0xE2
	if(__NFUN_119__(FireballProjectileClass, none))
	{
		FireballProj = GaryHeadHomingProjectile(__NFUN_278__(FireballProjectileClass, self,, MouthLocation, MouthRotation));
		// End:0xB3
		if(__NFUN_119__(FireballProj, none))
		{
			FireballProj.PrepVelocity(__NFUN_213__(FireballProj.default.speed, Vector(MouthRotation)));
			// End:0xB3
			if(IsPostalDudeValid())
			{
				FireballProj.SetTarget(PostalDude);
			}
		}
		Pawn.__NFUN_264__(FireballSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	}
	return;
}
