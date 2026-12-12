Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowDialogClientWindow.CreateControl'
function CreateControl()
{
	local Class ControlClass;

	C = UWindowDialogControl(CreateWindow(ControlClass, X, Y, W, H, OwnerWindow));
	C.Register(self);
	C.Notify(C.0);
	// End:0x9A
	if(__NFUN_114__(TabLast, none))
	{
		TabLast = C;
		C.TabNext = C;
		C.TabPrev = C;		
	}
	else
	{
		C.TabNext = TabLast.TabNext;
		C.TabPrev = TabLast;
		TabLast.TabNext.TabPrev = C;
		TabLast.TabNext = C;
		TabLast = C;
	}
	return C;
	return;
}
