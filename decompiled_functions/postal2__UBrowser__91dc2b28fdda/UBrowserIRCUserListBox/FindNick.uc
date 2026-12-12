Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCUserListBox.FindNick'
function FindNick()
{
	local string NickName;

	User = UBrowserIRCUserList(Items.Next);
	J0x19:

	// End:0x5E [Loop If]
	if(__NFUN_119__(User, none))
	{
		// End:0x42
		if(__NFUN_122__(User.NickName, NickName))
		{
			return User;
		}
		User = UBrowserIRCUserList(User.Next);
		// [Loop Continue]
		goto J0x19;
	}
	return none;
	return;
}
