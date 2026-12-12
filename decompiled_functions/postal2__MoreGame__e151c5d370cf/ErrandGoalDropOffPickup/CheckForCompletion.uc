Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ErrandGoalDropOffPickup.CheckForCompletion'
function CheckForCompletion()
{
	local @NULL Other;

	pcheck = Pickup(Other);
	// End:0x14A
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(pcheck, none), __NFUN_119__(ActionPawn, none)), __NFUN_119__(P2Player(ActionPawn.Controller), none)), __NFUN_119__(Another, none)), __NFUN_254__(Another.Tag, DropIntoHereTriggerTag)))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " pickup tag "), string(PickupTag)), " pickup class "), string(PickupClassName)), " thing "), string(Other)), " thing class name "), string(pcheck.Class.Name)), " thing tag "), string(pcheck.Tag)));
		// End:0x123
		if(__NFUN_254__(pcheck.Tag, PickupTag))
		{
			return true;
		}
		// End:0x14A
		if(__NFUN_130__(__NFUN_255__(PickupClassName, 'None'), pcheck.__NFUN_303__(PickupClassName)))
		{
			return true;
		}
	}
	return false;
	return;
}
