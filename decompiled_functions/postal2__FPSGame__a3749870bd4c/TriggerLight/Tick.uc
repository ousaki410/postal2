Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.TriggerLight.Tick'
function Tick()
{
	local float DeltaTime;

	__NFUN_184__(Alpha, __NFUN_172__(__NFUN_171__(direction, DeltaTime), ChangeTime));
	// End:0x58
	if(__NFUN_177__(Alpha, 1.0000000))
	{
		Alpha = 1.0000000;
		__NFUN_118__('Tick');
		// End:0x55
		if(__NFUN_119__(SavedTrigger, none))
		{
			SavedTrigger.EndEvent();
		}		
	}
	else
	{
		// End:0x93
		if(__NFUN_176__(Alpha, 0.0000000))
		{
			Alpha = 0.0000000;
			__NFUN_118__('Tick');
			// End:0x93
			if(__NFUN_119__(SavedTrigger, none))
			{
				SavedTrigger.EndEvent();
			}
		}
	}
	// End:0xB3
	if(__NFUN_129__(bDelayFullOn))
	{
		LightBrightness = __NFUN_171__(Alpha, InitialBrightness);		
	}
	else
	{
		// End:0xEC
		if(__NFUN_132__(__NFUN_130__(__NFUN_177__(direction, float(0)), __NFUN_181__(Alpha, float(1))), __NFUN_180__(Alpha, float(0))))
		{
			LightBrightness = 0.0000000;			
		}
		else
		{
			LightBrightness = InitialBrightness;
		}
	}
	return;
}
