Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SurvivalistController.CheckToPuke'
function CheckToPuke()
{
	local float Modifier;

	// End:0x24
	if(__NFUN_180__(Modifier, float(99)))
	{
		super(PoliceController).CheckToPuke(Modifier, bForce, StateChange);
	}
	return;
}
