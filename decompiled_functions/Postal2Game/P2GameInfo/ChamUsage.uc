Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfo.ChamUsage'
exec function ChamUsage()
{
	// End:0x1D
	if(__NFUN_119__(myChameleon, none))
	{
		myChameleon.LogUsage();		
	}
	else
	{
		__NFUN_231__("It appers that Chameleon has not been used yet");
	}
	// End:0x6C
	if(__NFUN_119__(myChamelHead, none))
	{
		myChamelHead.LogUsage();		
	}
	else
	{
		__NFUN_231__("It appers that ChamelHead has not been used yet");
	}
	return;
}
