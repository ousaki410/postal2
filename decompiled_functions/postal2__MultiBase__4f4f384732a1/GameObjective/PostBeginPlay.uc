Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.GameObjective.PostBeginPlay'
function PostBeginPlay()
{
	local @NULL o;

	super(Actor).PostBeginPlay();
	StartTeam = DefenderTeamIndex;
	// End:0x4C
	if(__NFUN_255__(DefenseScriptTags, 'None'))
	{
		// End:0x4B
		foreach __NFUN_304__(Class'MultiBase.MpScriptedSequence', DefenseScripts, DefenseScriptTags)
		{
			// End:0x4A
			if(DefenseScripts.bFirstScript)
			{
				// End:0x4B
				break;
			}			
		}		
	}
	W = DefenseScripts;
	J0x57:

	// End:0x8A [Loop If]
	if(__NFUN_119__(W, none))
	{
		W.bFreelance = false;
		W = W.NextScript;
		// [Loop Continue]
		goto J0x57;
	}
	// End:0xEB
	if(bFirstObjective)
	{
		CurrentObjective = self;
		// End:0xEA
		foreach __NFUN_304__(Class'MultiBase.GameObjective', o)
		{
			// End:0xE9
			if(__NFUN_119__(o, CurrentObjective))
			{
				CurrentObjective.NextObjective = o;
				o.bFirstObjective = false;
				CurrentObjective = o;
			}			
		}		
	}
	// End:0x124
	foreach __NFUN_304__(Class'MultiBase.AssaultPath', A)
	{
		// End:0x123
		if(__NFUN_254__(A.ObjectiveTag, Tag))
		{
			A.AddTo(self);
		}		
	}	
	// End:0x13E
	foreach __NFUN_304__(Class'Engine.Volume', MyBaseVolume, AreaVolumeTag)
	{
		// End:0x13E
		break;		
	}	
	// End:0x18F
	if(__NFUN_130__(__NFUN_119__(MyBaseVolume, none), __NFUN_124__(MyBaseVolume.LocationName, "unspecified")))
	{
		MyBaseVolume.LocationName = __NFUN_168__(__NFUN_168__(LocationPrefix, GetHumanReadableName()), LocationPostfix);
	}
	// End:0x1BC
	if(__NFUN_130__(bAccruePoints, __NFUN_119__(TeamGame(Level.Game), none)))
	{
		__NFUN_280__(1.0000000, true);
	}
	return;
}
