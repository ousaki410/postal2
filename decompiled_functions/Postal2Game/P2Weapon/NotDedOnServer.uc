Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.NotDedOnServer'
simulated function NotDedOnServer()
{
	local bool ReturnValue;

	return __NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_154__(int(Level.NetMode), int(NM_Client)), __NFUN_154__(int(Level.NetMode), int(NM_Standalone))), __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(Level.NetMode), int(NM_DedicatedServer)), __NFUN_119__(Instigator, none)), __NFUN_129__(Instigator.bDeleteMe)), __NFUN_119__(PersonController(Instigator.Controller), none))), __NFUN_130__(__NFUN_130__(__NFUN_154__(int(Level.NetMode), int(NM_ListenServer)), __NFUN_154__(int(Role), int(ROLE_Authority))), __NFUN_130__(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_129__(Instigator.bDeleteMe)), __NFUN_132__(__NFUN_119__(PersonController(Instigator.Controller), none), __NFUN_119__(Viewport(PlayerController(Instigator.Controller).Player), none)))));
	return;
}
