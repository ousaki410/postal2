Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.PipeSmokeFPS.TintIt'
function TintIt()
{
	local @NULL Tinting;

	i = 0;
	J0x07:

	// End:0xFB [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		Emitters[i].UseColorScale = true;
		j = 0;
		J0x35:

		// End:0xF1 [Loop If]
		if(__NFUN_150__(j, Emitters[i].ColorScale.Length))
		{
			Emitters[i].ColorScale[j].Color.R = byte(Tinting.X);
			Emitters[i].ColorScale[j].Color.G = byte(Tinting.Y);
			Emitters[i].ColorScale[j].Color.B = byte(Tinting.Z);
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x35;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
