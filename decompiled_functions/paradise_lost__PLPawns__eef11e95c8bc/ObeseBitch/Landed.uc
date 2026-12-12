Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitch.Landed'
event Landed()
{
	local @NULL HitNormal;

	super(Pawn).Landed(HitNormal);
	__NFUN_3970__(1);
	// End:0x1D
	if(__NFUN_114__(ObeseBitchController, none))
	{
		return;
	}
	// End:0x3F
	if(ObeseBitchController.IsPerformingLeap())
	{
		ObeseBitchController.__NFUN_113__('LeapLand');
	}
	return;
}
