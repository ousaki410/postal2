Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedController.CheckIfNearPlayer'
function CheckIfNearPlayer()
{
	local float Distance;

	MyPlayer = GetMyPlayer();
	return __NFUN_130__(__NFUN_130__(__NFUN_119__(MyPlayer, none), __NFUN_176__(__NFUN_225__(__NFUN_216__(Pawn.Location, MyPlayer.Location)), __NFUN_174__(__NFUN_174__(Distance, CollisionRadius), MyPlayer.CollisionRadius))), Pawn.__NFUN_532__());
	return;
}
