Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitch.Landed'
event Landed()
{
	local @NULL HitNormal;

	super(Pawn).Landed(HitNormal);
	__NFUN_3970__(1);
	// End:0x1D
	if(__NFUN_114__(SlimBitchController, none))
	{
		return;
	}
	// End:0x42
	if(SlimBitchController.IsPerformingLeap())
	{
		SlimBitchController.__NFUN_113__('LeapLand');		
	}
	else
	{
		// End:0x64
		if(SlimBitchController.IsFinisherFalling())
		{
			SlimBitchController.__NFUN_113__('FinisherLand');
		}
	}
	return;
}
