Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.AssaultPath.AddTo'
function AddTo()
{
	local @NULL o;

	NextPath = none;
	AssociatedObjective = o;
	// End:0x38
	if(__NFUN_114__(o.AlternatePaths, none))
	{
		o.AlternatePaths = self;
		return;
	}
	// End:0x7F
	if(__NFUN_151__(o.AlternatePaths.Position, Position))
	{
		NextPath = o.AlternatePaths;
		o.AlternatePaths = self;
		return;
	}
	A = o.AlternatePaths;
	J0x93:

	// End:0x122 [Loop If]
	if(__NFUN_119__(A, none))
	{
		// End:0xC4
		if(__NFUN_114__(A.NextPath, none))
		{
			A.NextPath = self;
			return;
		}
		// End:0x10B
		if(__NFUN_151__(A.NextPath.Position, Position))
		{
			NextPath = A.NextPath;
			A.NextPath = self;
			return;
		}
		A = A.NextPath;
		// [Loop Continue]
		goto J0x93;
	}
	return;
}
