Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.InterestPoint.CheckToAllow'
function CheckToAllow()
{
	local @NULL Other;

	// End:0x11
	if(__NFUN_153__(CurrentUserNum, MaxAllowed))
	{
		return false;
	}
	// End:0x3C
	if(__NFUN_130__(__NFUN_119__(P2MoCapPawn(thispawn), none), P2MoCapPawn(thispawn).bNoExtendedAnims))
	{
		return false;
	}
	// End:0x64
	if(__NFUN_130__(__NFUN_119__(personc, none), __NFUN_119__(QPoint(personc.CurrentInterestPoint), none)))
	{
		return false;
	}
	// End:0xA2
	if(__NFUN_130__(__NFUN_129__(bAllowConsecutiveReturns), __NFUN_119__(personc, none)))
	{
		// End:0x92
		if(__NFUN_114__(personc.LastInterestPoint, self))
		{
			return false;
		}
		// End:0xA2
		if(VisitedThisPoint(personc))
		{
			return false;
		}
	}
	// End:0xC8
	if(__NFUN_129__(Other.__NFUN_258__(Other.Class, ConcernedBaseClass)))
	{
		return false;
	}
	// End:0xFC
	if(__NFUN_129__(bExcludes))
	{
		// End:0xF9
		if(__NFUN_129__(Other.__NFUN_258__(Other.Class, ConcernedClasses)))
		{
			return false;
		}		
	}
	else
	{
		// End:0x120
		if(Other.__NFUN_258__(Other.Class, ConcernedClasses))
		{
			return false;
		}
	}
	// End:0x152
	if(__NFUN_130__(__NFUN_154__(int(ActionType), int(12)), __NFUN_154__(int(P2MoCapPawn(thispawn).MyGender), int(2))))
	{
		return false;
	}
	// End:0x17F
	if(__NFUN_130__(__NFUN_154__(int(ActionType), int(4)), __NFUN_154__(P2MoCapPawn(thispawn).HoldingCigarette, 1)))
	{
		return false;
	}
	return true;
	return;
}
