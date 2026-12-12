Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFSquadAI.OrdersForFlagCarrier'
function OrdersForFlagCarrier()
{
	local @NULL B;

	// End:0x91
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(FriendlyFlag.bHome), __NFUN_114__(FriendlyFlag.Holder, none)), B.__NFUN_514__(FriendlyFlag.Position())), __NFUN_176__(__NFUN_225__(__NFUN_216__(B.Pawn.Location, FriendlyFlag.Location)), 1500.0000000)), GoPickupFlag(B)))
	{
		return true;
	}
	// End:0xF8
	if(__NFUN_130__(__NFUN_119__(B.Enemy, none), __NFUN_150__(B.Pawn.Health, 60)))
	{
		B.SendMessage(none, 'Other', B.GetMessageIndex('NEEDBACKUP'), 25.0000000, 'Team');
	}
	B.GoalString = "Return to Base with enemy flag!";
	// End:0x17E
	if(__NFUN_129__(FindPathToObjective(B, FriendlyFlag.HomeBase)))
	{
		B.GoalString = "No path to home base for flag carrier";
		return false;
	}
	// End:0x29C
	if(__NFUN_114__(B.MoveTarget, FriendlyFlag.HomeBase))
	{
		B.GoalString = "Near my Base with enemy flag!";
		// End:0x23A
		if(__NFUN_129__(FriendlyFlag.bHome))
		{
			B.SendMessage(none, 'Other', B.GetMessageIndex('NEEDOURFLAG'), 25.0000000, 'Team');
			B.GoalString = "NEED OUR FLAG BACK!";
			return false;
		}
		// End:0x29C
		if(__NFUN_176__(__NFUN_225__(__NFUN_216__(B.Pawn.Location, FriendlyFlag.Location)), FriendlyFlag.HomeBase.CollisionRadius))
		{
			FriendlyFlag.Touch(B.Pawn);
		}
	}
	return true;
	return;
}
