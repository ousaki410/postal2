Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.SayThisNumber'
function SayThisNumber()
{
	local int NumberToSay;

	// End:0x73
	if(__NFUN_132__(__NFUN_176__(__NFUN_174__(SayLengthTime, LevelSayTime), Level.TimeSeconds), bAlwaysPlay))
	{
		// End:0x47
		if(bDontOverwrite)
		{
			LevelSayTime = Level.TimeSeconds;
		}
		SayLengthTime = ZPawn.SayThisNumber(NumberToSay, bPureNumbers, bImportant);
		return SayLengthTime;
	}
	return;
}
