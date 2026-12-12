Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.SetupBoltons'
function SetupBoltons()
{
	local int i;

	// End:0x39
	if(__NFUN_114__(CollisionBoltonClass, none))
	{
		LogDebug("ERROR: No CollisionBoltonClass found");
		return;
	}
	// End:0x46
	if(__NFUN_114__(MutantChamp, none))
	{
		return;
	}
	i = 0;
	J0x4D:

	// End:0x19D [Loop If]
	if(__NFUN_150__(i, CollisionBoltons.Length))
	{
		// End:0x96
		if(__NFUN_132__(__NFUN_254__(CollisionBoltons[i].BoneName, 'None'), __NFUN_254__(CollisionBoltons[i].BoneName, 'None')))
		{
			// [Explicit Continue]
			goto J0x193;
		}
		NewCollisionBolton = __NFUN_278__(CollisionBoltonClass);
		// End:0x193
		if(__NFUN_119__(NewCollisionBolton, none))
		{
			// End:0xFC
			if(__NFUN_119__(MutantChampCollision(NewCollisionBolton), none))
			{
				MutantChampCollision(NewCollisionBolton).MutantChamp = MutantChamp;
				MutantChampCollision(NewCollisionBolton).DamageMult = CollisionBoltons[i].DamageMult;
			}
			Pawn.AttachToBone(NewCollisionBolton, CollisionBoltons[i].BoneName);
			NewCollisionBolton.SetDrawScale3D(CollisionBoltons[i].Scale3D);
			NewCollisionBolton.SetRelativeLocation(CollisionBoltons[i].RelLoc);
			NewCollisionBolton.SetRelativeRotation(CollisionBoltons[i].RelRot);
			CollisionBoltons[i].Bolton = NewCollisionBolton;
		}
		J0x193:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x4D;
	}
	return;
}
