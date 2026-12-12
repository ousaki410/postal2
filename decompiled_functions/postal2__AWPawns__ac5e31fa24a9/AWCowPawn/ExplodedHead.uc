Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowPawn.ExplodedHead'
function ExplodedHead()
{
	local @NULL instigatedBy;

	usec = GetBoneCoords('Bip01 Head');
	// End:0xEC
	if(__NFUN_130__(bHasHead, Class'Postal2Game.P2Player'.static.BloodMode()))
	{
		bHasHead = false;
		ShrinkHeadAddStump(usec, true);
		DoHeadExplosionEffects(usec);
		checkpoint = usec.Origin;
		__NFUN_185__(checkpoint.Z, float(200));
		HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, usec.Origin);
		// End:0xC4
		if(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic))
		{
			__NFUN_278__(Class'Postal2Game.BloodMachinegunSplatMaker', self,, HitLocation, Rotator(HitNormal));
		}
		// End:0xE9
		if(__NFUN_119__(AWDude(instigatedBy), none))
		{
			AWDude(instigatedBy).CrushedHead(self);
		}		
	}
	else
	{
		__NFUN_278__(Class'FX.DustHitPuff',,, usec.Origin);
	}
	return;
}
