Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.DisplayManager.Trigger'
function Trigger()
{
	local @NULL Other;

	i = 0;
	J0x07:

	// End:0x253 [Loop If]
	if(__NFUN_150__(i, ActorInfo.Length))
	{
		TargetActor = none;
		// End:0x248
		foreach __NFUN_304__(Class'Engine.Actor', TargetActor, ActorInfo[i].ActorTag)
		{
			// End:0x78
			if(__NFUN_155__(int(ActorInfo[i].NewDrawType), int(0)))
			{
				TargetActor.SetDrawType(ActorInfo[i].NewDrawType);
			}
			// End:0xAD
			if(__NFUN_119__(ActorInfo[i].NewStaticMesh, none))
			{
				TargetActor.SetStaticMesh(ActorInfo[i].NewStaticMesh);
			}
			// End:0xE2
			if(__NFUN_119__(ActorInfo[i].NewTexture, none))
			{
				TargetActor.Texture = ActorInfo[i].NewTexture;
			}
			TargetActor.bHidden = ActorInfo[i].bActorHidden;
			TargetActor.__NFUN_262__(ActorInfo[i].bNewCollideActors, ActorInfo[i].bNewBlockActors, ActorInfo[i].bNewBlockPlayers);
			TargetActor.KSetBlockKarma(ActorInfo[i].bNewBlockKarma);
			// End:0x1C0
			if(__NFUN_130__(__NFUN_177__(ActorInfo[i].NewCollisionHeight, float(0)), __NFUN_177__(ActorInfo[i].NewCollisionRadius, float(0))))
			{
				TargetActor.__NFUN_283__(ActorInfo[i].NewCollisionRadius, ActorInfo[i].NewCollisionHeight);
			}
			// End:0x247
			if(__NFUN_151__(ActorInfo[i].NewSkins.Length, 0))
			{
				j = 0;
				J0x1DE:

				// End:0x247 [Loop If]
				if(__NFUN_150__(j, ActorInfo[i].NewSkins.Length))
				{
					// End:0x23D
					if(__NFUN_150__(j, TargetActor.Skins.Length))
					{
						TargetActor.Skins[j] = ActorInfo[i].NewSkins[j];
					}
					__NFUN_165__(j);
					// [Loop Continue]
					goto J0x1DE;
				}
			}			
		}		
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
