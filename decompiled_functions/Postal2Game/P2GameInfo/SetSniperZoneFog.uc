Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfo.SetSniperZoneFog'
function SetSniperZoneFog()
{
	local @NULL Other;

	// End:0x68
	if(Other.Region.Zone.bUseGlobalFog)
	{
		Other.Region.Zone.DistanceFogStart = float(SniperFogStart);
		Other.Region.Zone.DistanceFogEnd = float(SniperFogEnd);
	}
	return;
}
