Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowPawn.SeverHead'
function SeverHead()
{
	local @NULL usec;

	usec = GetBoneCoords('Bip01 Head');
	// End:0x185
	if(__NFUN_130__(bHasHead, Class'Postal2Game.P2Player'.static.BloodMode()))
	{
		bHasHead = false;
		ShrinkHeadAddStump(usec);
		checkpoint = usec.Origin;
		__NFUN_185__(checkpoint.Z, float(200));
		HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, usec.Origin);
		__NFUN_278__(Class'FX.PoppedHeadEffects',,, usec.Origin);
		// End:0xCC
		if(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic))
		{
			__NFUN_278__(Class'Postal2Game.BloodMachinegunSplatMaker', self,, HitLocation, Rotator(HitNormal));
		}
		myHead = __NFUN_278__(HeadClass,,, usec.Origin, Rotator(__NFUN_211__(usec.ZAxis)), Skins[0]);
		// End:0x177
		if(__NFUN_119__(myHead, none))
		{
			// End:0x12B
			if(__NFUN_119__(AWHeadMadCow(myHead), none))
			{
				AWHeadMadCow(myHead).MyZombie = self;
			}
			myHead.__NFUN_113__('Dead');
			UseMom = __NFUN_212__(__NFUN_215__(__NFUN_212__(__NFUN_252__(), float(200)), Velocity), myHead.Mass);
			myHead.GiveMomentum(UseMom);			
		}
		else
		{
			DoHeadExplosionEffects(usec);
		}		
	}
	else
	{
		__NFUN_278__(Class'FX.DustHitPuff',,, usec.Origin);
	}
	return;
}
