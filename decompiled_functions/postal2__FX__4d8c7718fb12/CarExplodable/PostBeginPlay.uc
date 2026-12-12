Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.CarExplodable.PostBeginPlay'
event PostBeginPlay()
{
	local int i;

	super(KActor).PostBeginPlay();
	// End:0x185
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).GetClassicCars()))
	{
		// End:0x185
		if(__NFUN_132__(__NFUN_114__(StaticMesh, PoliceStaticMesh), __NFUN_114__(StaticMesh, PoliceStaticMeshToo)))
		{
			// End:0x8E
			if(__NFUN_114__(Skins[2], none))
			{
				Skins[0] = ReplaceSkins[0].OldSkin;
				bSwapOK = true;				
			}
			else
			{
				i = 0;
				J0x95:

				// End:0xEC [Loop If]
				if(__NFUN_150__(i, ReplaceSkins.Length))
				{
					// End:0xE2
					if(__NFUN_114__(Skins[2], ReplaceSkins[i].NewSkin))
					{
						Skins[0] = ReplaceSkins[i].OldSkin;
						bSwapOK = true;
					}
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x95;
				}
			}
			// End:0xF9
			if(__NFUN_129__(bSwapOK))
			{
				return;
			}
			i = 0;
			J0x100:

			// End:0x14A [Loop If]
			if(__NFUN_150__(i, ReplaceSkins.Length))
			{
				// End:0x140
				if(__NFUN_114__(DamageSkin, ReplaceDamagedSkins[i].NewSkin))
				{
					DamageSkin = ReplaceDamagedSkins[i].OldSkin;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x100;
			}
			// End:0x167
			if(__NFUN_114__(DamageSkin, none))
			{
				DamageSkin = ReplaceDamagedSkins[0].OldSkin;
			}
			SetDrawType(8);
			SetStaticMesh(OldStaticMesh);
			BrokenStaticMesh = OldBrokenStaticMesh;
		}
	}
	return;
}
