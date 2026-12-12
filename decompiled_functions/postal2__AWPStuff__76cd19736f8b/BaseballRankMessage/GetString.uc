Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.BaseballRankMessage.GetString'
static function GetString()
{
	local @NULL P;

	// End:0x14
	if(__NFUN_152__(Switch, 45))
	{
		return default.HitMessage[0];
	}
	// End:0x28
	if(__NFUN_152__(Switch, 100))
	{
		return default.HitMessage[1];
	}
	// End:0x3D
	if(__NFUN_152__(Switch, 150))
	{
		return default.HitMessage[2];
	}
	// End:0x55
	if(__NFUN_152__(Switch, 300))
	{
		return default.HitMessage[3];
	}
	return default.HitMessage[4];
	return;
}
