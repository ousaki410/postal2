Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.DudeDoor.OperateLock'
function OperateLock()
{
	local float thedot;

	OtherUser = P2Pawn(Other);
	// End:0x7D
	if(__NFUN_119__(OtherUser, none))
	{
		p2p = P2Player(OtherUser.Controller);
		// End:0x60
		if(__NFUN_119__(p2p, none))
		{
			// End:0x5B
			if(bOnlyDudeAsCop)
			{
				return p2p.DudeIsCop();				
			}
			else
			{
				return true;
			}			
		}
		else
		{
			// End:0x7A
			if(bAllowNPCs)
			{
				return super.OperateLock(thedot, Other);
			}
		}		
	}
	else
	{
		// End:0x97
		if(bAllowNPCs)
		{
			return super.OperateLock(thedot, Other);
		}
	}
	return false;
	return;
}
