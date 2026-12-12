Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCLink.SendCommandText'
function SendCommandText()
{
	local string Text;

	// End:0x2F
	if(__NFUN_124__(__NFUN_128__(Text, 4), "MSG "))
	{
		Text = __NFUN_112__("PRIVMSG ", __NFUN_127__(Text, 4));
	}
	// End:0x5D
	if(__NFUN_124__(__NFUN_128__(Text, 6), "LEAVE "))
	{
		Text = __NFUN_112__("PART ", __NFUN_127__(Text, 6));
	}
	i = __NFUN_126__(Text, " ");
	// End:0x2CC
	if(__NFUN_155__(i, -1))
	{
		Cmd = __NFUN_235__(__NFUN_128__(Text, i));
		Text = __NFUN_112__(Cmd, __NFUN_127__(Text, i));
		switch(Cmd)
		{
			// End:0xBC
			case "PRIVMSG":
			// End:0xC7
			case "NOTICE":
			// End:0x143
			case "KILL":
				temp = ChopLeft(__NFUN_127__(Text, __NFUN_146__(i, 1)));
				i = __NFUN_126__(temp, " ");
				// End:0x140
				if(__NFUN_155__(i, -1))
				{
					Text = __NFUN_112__(__NFUN_112__(__NFUN_168__(Cmd, __NFUN_128__(temp, i)), " :"), ChopLeft(__NFUN_127__(temp, __NFUN_146__(i, 1))));
				}
				// End:0x2C9
				break;
			// End:0x1CE
			case "CTCP":
				temp = ChopLeft(__NFUN_127__(Text, __NFUN_146__(i, 1)));
				i = __NFUN_126__(temp, " ");
				// End:0x1CB
				if(__NFUN_155__(i, -1))
				{
					Text = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("PRIVMSG ", __NFUN_128__(temp, i)), " :"), __NFUN_236__(1)), ChopLeft(__NFUN_127__(temp, __NFUN_146__(i, 1)))), __NFUN_236__(1));
				}
				// End:0x2C9
				break;
			// End:0x292
			case "KICK":
				temp = ChopLeft(__NFUN_127__(Text, __NFUN_146__(i, 1)));
				i = __NFUN_126__(temp, " ");
				// End:0x28F
				if(__NFUN_155__(i, -1))
				{
					temp2 = ChopLeft(__NFUN_127__(temp, __NFUN_146__(i, 1)));
					j = __NFUN_126__(temp2, " ");
					// End:0x28F
					if(__NFUN_155__(j, -1))
					{
						Text = __NFUN_112__(__NFUN_112__(__NFUN_168__(__NFUN_168__(Cmd, __NFUN_128__(temp, i)), __NFUN_128__(temp2, j)), " :"), ChopLeft(__NFUN_127__(temp2, __NFUN_146__(j, 1))));
					}
				}
				// End:0x2C9
				break;
			// End:0x2C6
			case "QUIT":
				Text = __NFUN_112__(__NFUN_112__(Cmd, " :"), ChopLeft(__NFUN_127__(Text, __NFUN_146__(i, 1))));
				// End:0x2C9
				break;
			// End:0xFFFF
			default:
				break;
		}		
	}
	else
	{
		Text = __NFUN_235__(Text);
	}
	SendBufferedData(__NFUN_112__(Text, CRLF));
	return;
}
