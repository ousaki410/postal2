Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserLocalFact.Query'
function Query()
{
	local bool bBySuperset;

	super.Query(bBySuperset, bInitial);
	Owner = PingedList;
	Owner.Owner.PingFinished();
	Link = GetPlayerOwner().GetEntryLevel().__NFUN_278__(Class'UBrowser.UBrowserLocalLink');
	Link.BeaconProduct = BeaconProduct;
	Link.ServerBeaconPort = ServerBeaconPort;
	Link.OwnerFactory = self;
	Link.Start();
	return;
}
