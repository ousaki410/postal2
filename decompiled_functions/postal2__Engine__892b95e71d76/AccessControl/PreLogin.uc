Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AccessControl.PreLogin'
event PreLogin()
{
	local string Options;

	Error = "";
	InPassword = Level.Game.ParseOption(Options, "Password");
	bAdmin = CheckOptionsAdmin(Options);
	// End:0xB9
	if(__NFUN_130__(__NFUN_130__(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)), __NFUN_129__(bAdmin)), Level.Game.AtCapacity(bSpectator)))
	{
		Error = Level.Game.GameMessageClass.default.MaxedOutMessage;		
	}
	else
	{
		// End:0x129
		if(__NFUN_130__(__NFUN_130__(__NFUN_123__(GamePassword, ""), __NFUN_123__(__NFUN_235__(InPassword), __NFUN_235__(GamePassword))), __NFUN_129__(bAdmin)))
		{
			// End:0x10F
			if(__NFUN_122__(InPassword, ""))
			{
				Error = NeedPassword;
				FailCode = "NEEDPW";				
			}
			else
			{
				Error = WrongPassword;
				FailCode = "WRONGPW";
			}
		}
	}
	// End:0x144
	if(__NFUN_129__(CheckIPPolicy(Address)))
	{
		Error = IPBanned;
	}
	return;
}
