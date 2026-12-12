Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.GetAnimDeathFallForward'
simulated function GetAnimDeathFallForward()
{
	local name ReturnValue;

	// End:0x44
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).GetClassicAnimations()))
	{
		return 's_fall_fore_inplace';		
	}
	else
	{
		return 'pl_s_fall_fore_inplace';
	}
	return;
}
