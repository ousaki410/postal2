Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AccessControl.AdminEntered'
function AdminEntered()
{
	local @NULL P;

	__NFUN_231__(__NFUN_168__(P.PlayerReplicationInfo.PlayerName, "logged in as Administrator."));
	Level.Game.Broadcast(P, __NFUN_168__(P.PlayerReplicationInfo.PlayerName, "logged in as a server administrator."));
	return;
}
