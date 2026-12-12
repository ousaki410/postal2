Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpScriptedSequence.BeginPlay'
function BeginPlay()
{
	local @NULL S;

	super(Actor).BeginPlay();
	// End:0x40
	if(__NFUN_130__(__NFUN_255__(EnemyAcquisitionScriptTag, 'None'), __NFUN_255__(EnemyAcquisitionScriptTag, 'None')))
	{
		// End:0x3F
		foreach __NFUN_304__(Class'MultiBase.MpScriptedSequence', EnemyAcquisitionScript, EnemyAcquisitionScriptTag)
		{
			// End:0x3F
			break;			
		}		
	}
	// End:0x8A
	if(bFirstScript)
	{
		// End:0x89
		foreach __NFUN_304__(Class'MultiBase.MpScriptedSequence', S, Tag)
		{
			// End:0x88
			if(__NFUN_119__(S, self))
			{
				NextScript = S;
				NextScript.bFirstScript = false;
				// End:0x89
				break;
			}			
		}		
	}
	// End:0xC0
	if(__NFUN_255__(SnipingVolumeTag, 'None'))
	{
		// End:0xBF
		foreach __NFUN_304__(Class'MultiBase.SnipingVolume', V, SnipingVolumeTag)
		{
			V.AddDefensePoint(self);			
		}		
	}
	return;
}
