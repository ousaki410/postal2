Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.StorePoint.Init.BeginState'
function BeginState()
{
	__NFUN_231__(__NFUN_112__("store point instance-------------: ", string(self)));
	// End:0x70
	if(__NFUN_151__(WaitTimeMin, WaitTimeMax))
	{
		__NFUN_231__(__NFUN_112__(string(self), "ERROR: wait time min is greater than the max"));
	}
	BuildActorList(InterestActorList, MyInterest, InterestTag, MaxInterestActors);
	BuildActorList(LinkActorList, LinkToActor, LinkToTag, MaxLinkActors);
	__NFUN_231__(__NFUN_112__("my tag ", string(Tag)));
	__NFUN_231__(__NFUN_112__("concerned classes name ", string(ConcernedClasses.Name)));
	__NFUN_231__(__NFUN_112__("interest tag ", string(InterestTag)));
	__NFUN_231__(__NFUN_112__("interest actor ", string(MyInterest)));
	__NFUN_231__(__NFUN_112__("walk tag ", string(LinkToTag)));
	__NFUN_231__(__NFUN_112__("link actor ", string(LinkToActor)));
	return;
}
