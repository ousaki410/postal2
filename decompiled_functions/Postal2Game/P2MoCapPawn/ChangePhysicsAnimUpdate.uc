Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.ChangePhysicsAnimUpdate'
function ChangePhysicsAnimUpdate()
{
	local bool bNewUpdate;

	// End:0x81
	if(__NFUN_243__(bPhysicsAnimUpdate, bNewUpdate))
	{
		bPhysicsAnimUpdate = bNewUpdate;
		// End:0x4E
		if(bPhysicsAnimUpdate)
		{
			AnimBlendToAlpha(2, 1.0000000, 0.1000000);
			AnimBlendToAlpha(3, 1.0000000, 0.1000000);			
		}
		else
		{
			AnimBlendToAlpha(2, 0.0000000, 0.1000000);
			AnimBlendToAlpha(3, 0.0000000, 0.1000000);
		}
		// End:0x81
		if(bPhysicsAnimUpdate)
		{
			ChangeAnimation();
		}
	}
	return;
}
