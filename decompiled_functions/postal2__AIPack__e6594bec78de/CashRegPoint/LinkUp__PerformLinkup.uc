Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashRegPoint.LinkUp.PerformLinkup'
function PerformLinkup()
{
	local @NULL Other;

	UseTagToNearestActor(InputTag, MyInput, 1.0000000);
	MyQPoint = QStartPoint(MyInput);
	// End:0x52
	if(__NFUN_114__(MyQPoint, none))
	{
		__NFUN_232__(__NFUN_112__(string(self), " ERROR, my qpoint is none"));
	}
	UseTagToNearestActor(CustomerStandTag, Other, 1.0000000);
	CustomerStand = Keypoint(Other);
	// End:0x8D
	if(__NFUN_114__(CustomerStand, none))
	{
		CustomerStand = MyQPoint;
	}
	// End:0xD2
	if(__NFUN_114__(CustomerStand, none))
	{
		__NFUN_232__(__NFUN_112__(string(self), " ERROR: customer stand invalid, no q point either"));
	}
	UseTagToNearestActor(NextOperatorStandTag, Other, 1.0000000);
	NextOperatorStand = Keypoint(Other);
	// End:0x109
	if(__NFUN_114__(NextOperatorStand, none))
	{
		NextOperatorStand = self;
	}
	LinkOperator(OperatorIndex);
	CallHimIntoWork(OperatorIndex);
	return;
}
