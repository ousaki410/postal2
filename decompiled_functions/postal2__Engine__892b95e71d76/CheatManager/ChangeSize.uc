Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.CheatManager.ChangeSize'
exec function ChangeSize()
{
	local float f;

	// End:0x9D
	if(Outer.Pawn.__NFUN_283__(__NFUN_171__(Outer.Pawn.default.CollisionRadius, f), __NFUN_171__(Outer.Pawn.default.CollisionHeight, f)))
	{
		Outer.Pawn.SetDrawScale(f);
		Outer.Pawn.__NFUN_267__(Outer.Pawn.Location);
	}
	return;
}
