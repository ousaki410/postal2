Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamScoreBoard.IsReady'
function IsReady()
{
	local bool ReturnValue;

	return __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(PlayerController(Owner), none), __NFUN_119__(PlayerController(Owner).GameReplicationInfo, none)), __NFUN_119__(MpTeamInfo(PlayerController(Owner).GameReplicationInfo.Teams[0]), none)), __NFUN_119__(MpTeamInfo(PlayerController(Owner).GameReplicationInfo.Teams[1]), none)), __NFUN_119__(MpTeamInfo(PlayerController(Owner).GameReplicationInfo.Teams[0]).TeamTextureNoMips, none));
	return;
}
