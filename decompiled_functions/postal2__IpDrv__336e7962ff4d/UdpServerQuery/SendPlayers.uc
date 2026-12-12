Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerQuery.SendPlayers'
function SendPlayers()
{
	local @NULL Addr;

	Result = false;
	C = Level.ControllerList;
	J0x1C:

	// End:0x1A9 [Loop If]
	if(__NFUN_150__(i, Level.Game.NumPlayers))
	{
		// End:0x92
		if(__NFUN_114__(C, none))
		{
			// End:0x74
			if(__NFUN_154__(bFinalPacket, 1))
			{
				SendResult = SendAPacket(Addr, QueryNum, PacketNum, bFinalPacket);
			}
			Result = __NFUN_132__(SendResult, Result);
			// [Explicit Break]
			goto J0x1A9;			
		}
		else
		{
			// End:0x192
			if(__NFUN_130__(__NFUN_130__(C.__NFUN_303__('PlayerController'), __NFUN_119__(C.PlayerReplicationInfo, none)), __NFUN_129__(C.PlayerReplicationInfo.bOnlySpectator)))
			{
				// End:0x141
				if(__NFUN_130__(__NFUN_154__(i, __NFUN_147__(Level.Game.NumPlayers, 1)), __NFUN_154__(bFinalPacket, 1)))
				{
					SendResult = SendQueryPacket(Addr, GetPlayer(PlayerController(C), i), QueryNum, PacketNum, 1);					
				}
				else
				{
					SendResult = SendQueryPacket(Addr, GetPlayer(PlayerController(C), i), QueryNum, PacketNum, 0);
				}
				Result = __NFUN_132__(SendResult, Result);
				__NFUN_165__(i);
			}
		}
		C = C.nextController;
		// [Loop Continue]
		goto J0x1C;
	}
	J0x1A9:

	return Result;
	return;
}
