Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamAI.SetBotOrders'
function SetBotOrders()
{
	local @NULL NewBot;

	// End:0x11
	if(__NFUN_114__(Objectives, none))
	{
		SetObjectiveLists();
	}
	// End:0x42
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(R, none), R.RecommendDefense()), PutOnDefense(NewBot)))
	{
		return;
	}
	// End:0x6E
	if(__NFUN_132__(__NFUN_114__(R, none), R.RecommendFreelance()))
	{
		PutOnFreelance(NewBot);
		return;
	}
	HumanSquad = AddHumanSquad();
	// End:0x9B
	if(__NFUN_119__(HumanSquad, none))
	{
		HumanSquad.AddBot(NewBot);
		return;
	}
	PutOnOffense(NewBot);
	return;
}
