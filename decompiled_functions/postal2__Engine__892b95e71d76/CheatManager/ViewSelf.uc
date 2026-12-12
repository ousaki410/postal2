Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.CheatManager.ViewSelf'
exec function ViewSelf()
{
	local bool bQuiet;

	Outer.bBehindView = false;
	// End:0x45
	if(__NFUN_119__(Outer.Pawn, none))
	{
		Outer.SetViewTarget(Outer.Pawn);		
	}
	else
	{
		Outer.SetViewTarget(Outer);
	}
	// End:0x86
	if(__NFUN_129__(bQuiet))
	{
		Outer.ClientMessage(Outer.OwnCamera, 'Event');
	}
	Outer.FixFOV();
	return;
}
