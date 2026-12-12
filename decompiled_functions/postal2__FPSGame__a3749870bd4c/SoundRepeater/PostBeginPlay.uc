Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SoundRepeater.PostBeginPlay'
event PostBeginPlay()
{
	local @NULL Source;

	// End:0xB0
	if(__NFUN_255__(SoundThingTag, 'None'))
	{
		// End:0x64
		foreach __NFUN_304__(Class'FPSGame.SoundThing', Source, SoundThingTag)
		{
			// End:0x63
			if(__NFUN_130__(__NFUN_119__(Source, self), __NFUN_114__(SoundRepeater(Source), none)))
			{
				Settings = Source.Settings;
				super.PostBeginPlay();
				bFound = true;
			}			
		}		
		// End:0xAD
		if(__NFUN_129__(bFound))
		{
			__NFUN_232__(__NFUN_112__(__NFUN_112__(string(self), " ERROR: could not find SoundThing with tag "), string(SoundThingTag)));
		}		
	}
	else
	{
		__NFUN_231__("SoundRepeater.PostBeginPlay(): WARNING: No source was specified!");
	}
	return;
}
