Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.CanGrabLadder'
function CanGrabLadder()
{
	local bool ReturnValue;

	return __NFUN_130__(__NFUN_130__(__NFUN_130__(bCanClimbLadders, __NFUN_119__(Controller, none)), __NFUN_155__(int(Physics), int(11))), __NFUN_132__(__NFUN_155__(int(Physics), int(2)), __NFUN_178__(__NFUN_186__(Velocity.Z), JumpZ)));
	return;
}
