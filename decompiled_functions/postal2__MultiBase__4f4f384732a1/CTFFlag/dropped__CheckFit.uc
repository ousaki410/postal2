Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFFlag.dropped.CheckFit'
function CheckFit()
{
	local @NULL X;

	__NFUN_229__(OldHolder.Rotation, X, Y, Z);
	__NFUN_299__(Rotator(__NFUN_213__(float(-1), X)));
	// End:0x14B
	if(__NFUN_130__(__NFUN_129__(__NFUN_267__(__NFUN_215__(__NFUN_216__(OldHolder.Location, __NFUN_213__(__NFUN_171__(float(2), OldHolder.CollisionRadius), X)), __NFUN_213__(OldHolder.CollisionHeight, vect(0.0000000, 0.0000000, 0.5000000))))), __NFUN_129__(__NFUN_267__(OldHolder.Location))))
	{
		__NFUN_283__(__NFUN_171__(0.8000000, OldHolder.CollisionRadius), __NFUN_244__(CollisionHeight, __NFUN_171__(0.8000000, OldHolder.CollisionHeight)));
		// End:0x14B
		if(__NFUN_129__(__NFUN_267__(OldHolder.Location)))
		{
			MPGameInfo(Level.Game).GameEvent("flag_returned_timeout", __NFUN_112__("", string(Team.TeamIndex)), none);
			BroadcastLocalizedMessage(MessageClass, 3, none, none, Team);
			SendHome();
			return;
		}
	}
	return;
}
