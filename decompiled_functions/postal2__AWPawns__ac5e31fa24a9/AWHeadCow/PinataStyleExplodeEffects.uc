Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWHeadCow.PinataStyleExplodeEffects'
function PinataStyleExplodeEffects()
{
	local @NULL HitLocation;

	// End:0x46
	if(__NFUN_119__(HeadExplodeClass, none))
	{
		headeffects = __NFUN_278__(HeadExplodeClass,,, Location);
		headeffects.__NFUN_264__(ExplodeHeadSound,,,, 100.0000000, __NFUN_175__(GetRandPitch(), 0.3000000));
	}
	__NFUN_113__('Exploding');
	return;
}
