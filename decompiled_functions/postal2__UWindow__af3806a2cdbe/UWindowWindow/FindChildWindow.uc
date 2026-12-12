Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.FindChildWindow'
final function FindChildWindow()
{
	local Class ChildClass;

	Child = LastChildWindow;
	J0x0B:

	// End:0xA1 [Loop If]
	if(__NFUN_119__(Child, none))
	{
		// End:0x40
		if(bExactClass)
		{
			// End:0x3D
			if(__NFUN_114__(Child.Class, ChildClass))
			{
				return Child;
			}			
		}
		else
		{
			// End:0x5F
			if(__NFUN_258__(Child.Class, ChildClass))
			{
				return Child;
			}
		}
		Found = Child.super(UWindowWindow).FindChildWindow(ChildClass);
		// End:0x8A
		if(__NFUN_119__(Found, none))
		{
			return Found;
		}
		Child = Child.PrevSiblingWindow;
		// [Loop Continue]
		goto J0x0B;
	}
	return none;
	return;
}
