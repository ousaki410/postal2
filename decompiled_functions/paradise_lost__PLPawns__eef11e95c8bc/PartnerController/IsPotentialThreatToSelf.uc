Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.IsPotentialThreatToSelf'
function IsPotentialThreatToSelf()
{
	local @NULL Other;

	return __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(FPSPawn(Other), none), __NFUN_123__(FPSPawn(Other).Gang, "RWSStaff")), __NFUN_119__(LambController(Other.Controller), none)), __NFUN_114__(HandsWeapon(Other.Weapon), none)), __NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(LambController(Other.Controller).InterestPawn, Pawn), __NFUN_114__(LambController(Other.Controller).Attacker, Pawn)), __NFUN_114__(LambController(Other.Controller).Focus, Pawn)), __NFUN_114__(LambController(Other.Controller).Enemy, Pawn)));
	return;
}
