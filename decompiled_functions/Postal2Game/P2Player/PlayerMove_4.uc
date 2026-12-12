Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerWatchRocket.PlayerMove'
function PlayerMove()
{
	local float DeltaTime;

	super.PlayerMove(DeltaTime);
	// End:0x27
	if(__NFUN_177__(aForward, float(0)))
	{
		__NFUN_185__(PlayerMoveY, DeltaTime);		
	}
	else
	{
		// End:0x40
		if(__NFUN_176__(aForward, float(0)))
		{
			__NFUN_184__(PlayerMoveY, DeltaTime);
		}
	}
	// End:0x5C
	if(__NFUN_177__(aStrafe, float(0)))
	{
		__NFUN_184__(PlayerMoveX, DeltaTime);		
	}
	else
	{
		// End:0x75
		if(__NFUN_176__(aStrafe, float(0)))
		{
			__NFUN_185__(PlayerMoveX, DeltaTime);
		}
	}
	return;
}
