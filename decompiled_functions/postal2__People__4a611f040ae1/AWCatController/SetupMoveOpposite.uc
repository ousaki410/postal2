Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.SetupMoveOpposite'
function SetupMoveOpposite()
{
	local @NULL Other;

	// End:0x34
	if(__NFUN_119__(Other, none))
	{
		Dir = __NFUN_226__(__NFUN_216__(MyPawn.Location, Other.Location));		
	}
	else
	{
		Dir = __NFUN_252__();
	}
	Dir.Z = 0.0000000;
	Dir = __NFUN_213__(float(700), Dir);
	newloc = __NFUN_215__(MyPawn.Location, Dir);
	SetEndPoint(newloc, DervishEndRadius);
	return;
}
