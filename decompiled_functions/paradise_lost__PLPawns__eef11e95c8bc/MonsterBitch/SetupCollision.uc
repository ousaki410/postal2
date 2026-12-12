Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitch.SetupCollision'
function SetupCollision()
{
	local int i;

	// End:0x06
	if(false)
	{
		return;
	}
	i = 0;
	J0x0D:

	// End:0x21E [Loop If]
	if(__NFUN_150__(i, CollisionParts.Length))
	{
		NewPart = __NFUN_278__(CollisionClass, self);
		// End:0x1E0
		if(__NFUN_119__(NewPart, none))
		{
			NewPart.MyPawn = self;
			NewPart.PartIndex = i;
			NewPart.SetStaticMesh(CollisionParts[i].StaticMesh);
			NewPart.AmbientGlow = AmbientGlow;
			// End:0xC5
			if(__NFUN_181__(CollisionParts[i].DrawScale, float(0)))
			{
				NewPart.SetDrawScale(CollisionParts[i].DrawScale);
			}
			// End:0x106
			if(__NFUN_218__(CollisionParts[i].DrawScale3D, vect(0.0000000, 0.0000000, 0.0000000)))
			{
				NewPart.SetDrawScale3D(CollisionParts[i].DrawScale3D);
			}
			// End:0x13D
			if(__NFUN_181__(CollisionParts[i].DamageMult, float(0)))
			{
				NewPart.DamageMult = CollisionParts[i].DamageMult;
			}
			AttachToBone(NewPart, CollisionParts[i].Bone);
			NewPart.SetRelativeLocation(CollisionParts[i].RelativeLocation);
			NewPart.SetRelativeRotation(CollisionParts[i].RelativeRotation);
			NewPart.__NFUN_262__(true, false, false);
			NewPart.bBlockZeroExtentTraces = true;
			NewPart.bBlockNonZeroExtentTraces = true;
			CollisionParts[i].part = NewPart;
			// [Explicit Continue]
			goto J0x214;
		}
		__NFUN_232__(__NFUN_112__(__NFUN_168__(string(self), "failed to spawn collision bolton #"), string(i)));
		J0x214:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0D;
	}
	return;
}
