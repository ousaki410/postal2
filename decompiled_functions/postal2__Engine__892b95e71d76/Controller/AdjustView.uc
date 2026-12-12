Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Controller.AdjustView'
function AdjustView()
{
	local float DeltaTime;

	C = Level.ControllerList;
	J0x14:

	// End:0x6B [Loop If]
	if(__NFUN_119__(C, none))
	{
		// End:0x54
		if(__NFUN_130__(C.__NFUN_303__('PlayerController'), __NFUN_114__(PlayerController(C).ViewTarget, Pawn)))
		{
			return;
		}
		C = C.nextController;
		// [Loop Continue]
		goto J0x14;
	}
	Pawn.bUpdateEyeheight = false;
	Pawn.EyeHeight = Pawn.BaseEyeHeight;
	return;
}
