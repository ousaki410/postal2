Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitch.SetupCollisionBoltons'
function SetupCollisionBoltons()
{
	local int i;

	// End:0x35
	if(__NFUN_114__(CollisionBoltonClass, none))
	{
		__NFUN_231__("ERROR: No CollisionBoltonClass found");
		return;
	}
	i = 0;
	J0x3C:

	// End:0x19B [Loop If]
	if(__NFUN_150__(i, CollisionBoltons.Length))
	{
		// End:0x85
		if(__NFUN_132__(__NFUN_254__(CollisionBoltons[i].BoneName, 'None'), __NFUN_254__(CollisionBoltons[i].BoneName, 'None')))
		{
			// [Explicit Continue]
			goto J0x191;
		}
		NewCollisionBolton = __NFUN_278__(CollisionBoltonClass);
		// End:0x191
		if(__NFUN_119__(NewCollisionBolton, none))
		{
			// End:0xE7
			if(__NFUN_119__(ObeseBitchCollision(NewCollisionBolton), none))
			{
				ObeseBitchCollision(NewCollisionBolton).ObeseBitch = self;
				ObeseBitchCollision(NewCollisionBolton).DamageMult = CollisionBoltons[i].DamageMult;
			}
			AttachToBone(NewCollisionBolton, CollisionBoltons[i].BoneName);
			NewCollisionBolton.SetDrawScale3D(__NFUN_212__(CollisionBoltons[i].Scale3D, __NFUN_172__(DrawScale, default.DrawScale)));
			NewCollisionBolton.SetRelativeLocation(__NFUN_212__(CollisionBoltons[i].RelLoc, __NFUN_172__(DrawScale, default.DrawScale)));
			NewCollisionBolton.SetRelativeRotation(CollisionBoltons[i].RelRot);
			CollisionBoltons[i].Bolton = NewCollisionBolton;
		}
		J0x191:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x3C;
	}
	return;
}
