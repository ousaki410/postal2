Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.GameEnded.ServerMove'
function ServerMove()
{
	local float TimeStamp;

	global.ServerMove(TimeStamp, InAccel, ClientLoc, NewbRun, NewbDuck, NewbJumpStatus, DoubleClickMove, ClientRoll, __NFUN_146__(__NFUN_144__(__NFUN_156__(32767, __NFUN_145__(Rotation.Pitch, 2)), 32768), __NFUN_156__(32767, __NFUN_145__(Rotation.Yaw, 2))));
	return;
}
