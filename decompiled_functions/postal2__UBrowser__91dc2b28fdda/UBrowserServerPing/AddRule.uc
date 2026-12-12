Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerPing.AddRule'
function AddRule()
{
	local string Rule;

	ValidateServer();
	RulesList = UBrowserRulesList(Server.RulesList.Next);
	J0x28:

	// End:0x69 [Loop If]
	if(__NFUN_119__(RulesList, none))
	{
		// End:0x4D
		if(__NFUN_122__(RulesList.Rule, Rule))
		{
			return;
		}
		RulesList = UBrowserRulesList(RulesList.Next);
		// [Loop Continue]
		goto J0x28;
	}
	RulesList = UBrowserRulesList(Server.RulesList.Append(Class'UBrowser.UBrowserRulesList'));
	RulesList.Rule = Rule;
	RulesList.Value = Value;
	return;
}
