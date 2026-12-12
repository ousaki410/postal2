Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.P2Emitter.NotDedOnServer'
simulated function NotDedOnServer()
{
	local bool ReturnValue;

	checkpawn = Pawn(Owner);
	return __NFUN_132__(__NFUN_132__(__NFUN_154__(int(Level.NetMode), int(NM_Client)), __NFUN_154__(int(Level.NetMode), int(NM_Standalone))), __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(Level.NetMode), int(NM_ListenServer)), __NFUN_154__(int(Role), int(ROLE_Authority))), __NFUN_119__(checkpawn, none)), __NFUN_119__(Viewport(PlayerController(checkpawn.Controller).Player), none)));
	return;
}
