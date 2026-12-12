Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PlayTellOffAnim'
simulated function PlayTellOffAnim()
{
	local name useanim;

	// End:0x0B
	if(bNoExtendedAnims)
	{
		return;
	}
	// End:0x26
	if(__NFUN_176__(__NFUN_195__(), 0.5000000))
	{
		useanim = GetAnimTellThemOff();		
	}
	else
	{
		useanim = GetAnimFlipThemOff();
	}
	__NFUN_259__(useanim, 1.0000000, 0.1500000);
	return;
}
