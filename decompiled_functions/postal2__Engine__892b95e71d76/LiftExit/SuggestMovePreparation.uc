Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LiftExit.SuggestMovePreparation'
function SuggestMovePreparation()
{
	local @NULL Other;

	// End:0xB8
	if(__NFUN_130__(__NFUN_114__(Other.Base, MyLift), __NFUN_119__(MyLift, none)))
	{
		// End:0x73
		if(__NFUN_130__(__NFUN_176__(self.Location.Z, __NFUN_174__(Other.Location.Z, Other.CollisionHeight)), Other.LineOfSightTo(self)))
		{
			return false;
		}
		Other.DesiredRotation = Rotator(__NFUN_216__(Location, Other.Location));
		Other.Controller.WaitForMover(MyLift);
		return true;
	}
	return false;
	return;
}
