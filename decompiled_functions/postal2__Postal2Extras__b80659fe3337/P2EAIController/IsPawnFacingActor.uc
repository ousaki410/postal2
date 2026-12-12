Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EAIController.IsPawnFacingActor'
function IsPawnFacingActor()
{
	local @NULL Other;

	TargetDir = __NFUN_226__(__NFUN_216__(TestActor.Location, Other.Location));
	MinFOV = __NFUN_175__(1.0000000, __NFUN_172__(angle, 180.0000000));
	return __NFUN_179__(__NFUN_219__(TargetDir, Vector(Other.Rotation)), MinFOV);
	return;
}
