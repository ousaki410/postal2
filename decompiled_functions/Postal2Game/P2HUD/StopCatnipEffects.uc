Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.StopCatnipEffects'
function StopCatnipEffects()
{
	local float CatnipUseTime;

	// End:0x50
	if(__NFUN_178__(CatnipUseTime, float(0)))
	{
		i = 0;
		J0x14:

		// End:0x45 [Loop If]
		if(__NFUN_150__(i, catnipeffects.Length))
		{
			catnipeffects[i] = default.catnipeffects[i];
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x14;
		}
		CatnipActive = 0;		
	}
	else
	{
		// End:0x6B
		if(__NFUN_180__(CatnipUseTime, 2.0000000))
		{
			StopSwirlOnAlpha(catnipeffects, true);
		}
	}
	return;
}
