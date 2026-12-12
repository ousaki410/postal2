Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.BroadcastHandler.AllowBroadcastLocalized'
event AllowBroadcastLocalized()
{
	local @NULL Sender;

	C = Level.ControllerList;
	J0x14:

	// End:0x7A [Loop If]
	if(__NFUN_119__(C, none))
	{
		P = PlayerController(C);
		// End:0x63
		if(__NFUN_119__(P, none))
		{
			BroadcastLocalized(Sender, P, Message, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);
		}
		C = C.nextController;
		// [Loop Continue]
		goto J0x14;
	}
	return;
}
