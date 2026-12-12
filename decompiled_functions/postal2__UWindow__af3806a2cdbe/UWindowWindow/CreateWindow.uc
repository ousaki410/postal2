Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.CreateWindow'
final function CreateWindow()
{
	local Class WndClass;

	// End:0x53
	if(bUnique)
	{
		Child = Root.FindChildWindow(WndClass, true);
		// End:0x53
		if(__NFUN_119__(Child, none))
		{
			Child.ShowWindow();
			Child.BringToFront();
			return Child;
		}
	}
	// End:0x7A
	if(__NFUN_255__(ObjectName, 'None'))
	{
		Child = new (none, string(ObjectName)) WndClass;		
	}
	else
	{
		Child = new (none) WndClass;
	}
	Child.BeginPlay();
	Child.WinTop = Y;
	Child.WinLeft = X;
	Child.WinWidth = W;
	Child.WinHeight = H;
	Child.Root = Root;
	Child.ParentWindow = self;
	Child.OwnerWindow = OwnerW;
	// End:0x144
	if(__NFUN_114__(Child.OwnerWindow, none))
	{
		Child.OwnerWindow = self;
	}
	Child.Cursor = Cursor;
	Child.bAlwaysBehind = false;
	Child.LookAndFeel = LookAndFeel;
	Child.BeforeCreate();
	Child.Created();
	ShowChildWindow(Child);
	Child.AfterCreate();
	return Child;
	return;
}
