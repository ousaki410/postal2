Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CheckToLeaveQueue'
function CheckToLeaveQueue()
{
	local bool ReturnValue;

	CheckQ = QPoint(CurrentInterestPoint);
	// End:0x60
	if(__NFUN_119__(CheckQ, none))
	{
		Cashier = CheckQ.PickRandomOperator();
		// End:0x60
		if(__NFUN_130__(__NFUN_114__(Cashier, none), __NFUN_178__(__NFUN_195__(), 0.2500000)))
		{
			Focus = none;
			CurrentInterestPoint = none;
			__NFUN_113__('Thinking');
			return true;
		}
	}
	return false;
	return;
}
