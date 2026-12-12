Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LawmenBase.SetupAppearance'
function SetupAppearance()
{
	local @NULL cham;

	super(P2MoCapPawn).SetupAppearance();
	// End:0x150
	if(__NFUN_130__(bChameleon, __NFUN_119__(P2GameInfo(Level.Game), none)))
	{
		cham = P2GameInfo(Level.Game).GetChameleon();
		// End:0x150
		if(__NFUN_119__(cham, none))
		{
			Skins[2] = Skins[0];
			i = 0;
			J0x6F:

			// End:0xA9 [Loop If]
			if(__NFUN_150__(i, ChamelJacketSkins.Length))
			{
				// End:0x9F
				if(__NFUN_254__(ChamelJacketSkins[i], 'End'))
				{
					UseMax = i;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x6F;
			}
			// End:0xC0
			if(__NFUN_154__(UseMax, 0))
			{
				UseMax = ChamelJacketSkins.Length;
			}
			i = int(__NFUN_171__(cham.MyRand(), float(UseMax)));
			JacketSkin = Material(DynamicLoadObject(string(ChamelJacketSkins[i]), Class'Engine.Material'));
			// End:0x143
			if(__NFUN_114__(JacketSkin, none))
			{
				__NFUN_232__(__NFUN_168__(__NFUN_168__(string(self), "could not load jacket skin"), string(ChamelJacketSkins[i])));				
			}
			else
			{
				Skins[1] = JacketSkin;
			}
		}
	}
	return;
}
