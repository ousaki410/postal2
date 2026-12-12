Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PoliceCashierController.ShootAtAttacker.BodyJuiceSquirtedOnMe'
function BodyJuiceSquirtedOnMe()
{
	local @NULL Other;

	// End:0x3A
	if(__NFUN_129__(MyPawn.IsTalking()))
	{
		MyPawn.DisgustedSpitting(MyPawn.myDialog.lGettingPissedOn);
	}
	// End:0x4B
	if(bPuke)
	{
		CheckToPuke(, true);
	}
	// End:0x5D
	if(__NFUN_176__(__NFUN_195__(), 0.0500000))
	{
		CheckWipeFace();
	}
	return;
}
