Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FontInfo.ParseForKeys'
function ParseForKeys()
{
	local string S;

	// End:0x11
	if(__NFUN_114__(myHUD, none))
	{
		return S;
	}
	// End:0x4A
	if(__NFUN_132__(__NFUN_114__(myHUD.MyButtons, none), __NFUN_114__(Canvas.Viewport.Actor, none)))
	{
		return S;
	}
	OutStr = S;
	// End:0x137
	if(__NFUN_130__(__NFUN_119__(myHUD.PlayerOwner, none), __NFUN_119__(myHUD.PlayerOwner.Player, none)))
	{
		bJoyUser = __NFUN_132__(__NFUN_132__(PlatformIsSteamDeck(), FPSPlayer(myHUD.PlayerOwner).InputTracker.bUsingJoystick), __NFUN_130__(myHUD.PlayerOwner.Player.InteractionMaster.BaseMenu.__NFUN_281__('MenuShowing'), UWindowRootWindow(myHUD.PlayerOwner.Player.InteractionMaster.BaseMenu).bUsingJoystick));
	}
	J0x137:

	// End:0xA45 [Loop If]
	if(__NFUN_151__(__NFUN_126__(OutStr, "%KEY_"), -1))
	{
		pos = __NFUN_126__(OutStr, "%KEY_");
		LeftHalf = __NFUN_128__(OutStr, pos);
		Macro = __NFUN_234__(OutStr, __NFUN_147__(__NFUN_147__(__NFUN_125__(OutStr), pos), 5));
		pos2 = __NFUN_126__(Macro, "%");
		RightHalf = __NFUN_234__(Macro, __NFUN_147__(__NFUN_147__(__NFUN_125__(Macro), pos2), 1));
		Macro = __NFUN_128__(Macro, pos2);
		// End:0x45A
		if(__NFUN_124__(Macro, "SPECIAL_MOVEMENT"))
		{
			Key = "";
			iIter = 0;
			NumKeys = 0;
			TestKey = Canvas.Viewport.Actor.ConsoleCommand(__NFUN_168__("MOVEBIND", string(iIter)));
			J0x240:

			// End:0x457 [Loop If]
			if(__NFUN_123__(TestKey, ""))
			{
				// End:0x275
				if(__NFUN_130__(bJoyUser, __NFUN_123__(__NFUN_128__(TestKey, 3), "Joy")))
				{
					TestKey = "";					
				}
				else
				{
					// End:0x29D
					if(__NFUN_130__(__NFUN_129__(bJoyUser), __NFUN_122__(__NFUN_128__(TestKey, 3), "Joy")))
					{
						TestKey = "";
					}
				}
				// End:0x413
				if(__NFUN_123__(TestKey, ""))
				{
					UseTex = myHUD.MyButtons.GetIcon(int(Canvas.Viewport.Actor.ConsoleCommand(__NFUN_168__("KEYNO", TestKey))));
					i = 0;
					J0x2FF:

					// End:0x338 [Loop If]
					if(__NFUN_150__(i, ButtonTex.Length))
					{
						// End:0x32E
						if(__NFUN_114__(ButtonTex[i], UseTex))
						{
							UseTex = none;
							// [Explicit Break]
							goto J0x338;
						}
						__NFUN_165__(i);
						// [Loop Continue]
						goto J0x2FF;
					}
					J0x338:

					// End:0x413
					if(__NFUN_119__(UseTex, none))
					{
						// End:0x35E
						if(__NFUN_151__(NumKeys, 0))
						{
							Key = __NFUN_112__(Key, "/");
						}
						ButtonPos.Insert(0, 1);
						ButtonPos[0] = __NFUN_112__(LeftHalf, Key);
						ButtonTex.Insert(0, 1);
						ButtonTex[0] = UseTex;
						ButtonVec.Insert(0, 1);
						ButtonVec[0].X = Canvas.CurX;
						ButtonVec[0].Y = Canvas.CurY;
						// End:0x3F0
						if(__NFUN_119__(ButtonTex[0], none))
						{
							Key = __NFUN_112__(Key, "    ");							
						}
						else
						{
							Key = __NFUN_112__(__NFUN_112__(__NFUN_112__(Key, "["), TestKey), "]");
						}
						__NFUN_165__(NumKeys);
					}
				}
				__NFUN_165__(iIter);
				TestKey = Canvas.Viewport.Actor.ConsoleCommand(__NFUN_168__("MOVEBIND", string(iIter)));
				// [Loop Continue]
				goto J0x240;
			}			
		}
		else
		{
			// End:0x6DC
			if(__NFUN_124__(Macro, "SPECIAL_LOOK"))
			{
				Key = "";
				iIter = 0;
				NumKeys = 0;
				TestKey = Canvas.Viewport.Actor.ConsoleCommand(__NFUN_168__("LOOKBIND", string(iIter)));
				J0x4C2:

				// End:0x6D9 [Loop If]
				if(__NFUN_123__(TestKey, ""))
				{
					// End:0x4F7
					if(__NFUN_130__(bJoyUser, __NFUN_123__(__NFUN_128__(TestKey, 3), "Joy")))
					{
						TestKey = "";						
					}
					else
					{
						// End:0x51F
						if(__NFUN_130__(__NFUN_129__(bJoyUser), __NFUN_122__(__NFUN_128__(TestKey, 3), "Joy")))
						{
							TestKey = "";
						}
					}
					// End:0x695
					if(__NFUN_123__(TestKey, ""))
					{
						UseTex = myHUD.MyButtons.GetIcon(int(Canvas.Viewport.Actor.ConsoleCommand(__NFUN_168__("KEYNO", TestKey))));
						i = 0;
						J0x581:

						// End:0x5BA [Loop If]
						if(__NFUN_150__(i, ButtonTex.Length))
						{
							// End:0x5B0
							if(__NFUN_114__(ButtonTex[i], UseTex))
							{
								UseTex = none;
								// [Explicit Break]
								goto J0x5BA;
							}
							__NFUN_165__(i);
							// [Loop Continue]
							goto J0x581;
						}
						J0x5BA:

						// End:0x695
						if(__NFUN_119__(UseTex, none))
						{
							// End:0x5E0
							if(__NFUN_151__(NumKeys, 0))
							{
								Key = __NFUN_112__(Key, "/");
							}
							ButtonPos.Insert(0, 1);
							ButtonPos[0] = __NFUN_112__(LeftHalf, Key);
							ButtonTex.Insert(0, 1);
							ButtonTex[0] = UseTex;
							ButtonVec.Insert(0, 1);
							ButtonVec[0].X = Canvas.CurX;
							ButtonVec[0].Y = Canvas.CurY;
							// End:0x672
							if(__NFUN_119__(ButtonTex[0], none))
							{
								Key = __NFUN_112__(Key, "    ");								
							}
							else
							{
								Key = __NFUN_112__(__NFUN_112__(__NFUN_112__(Key, "["), TestKey), "]");
							}
							__NFUN_165__(NumKeys);
						}
					}
					__NFUN_165__(iIter);
					TestKey = Canvas.Viewport.Actor.ConsoleCommand(__NFUN_168__("LOOKBIND", string(iIter)));
					// [Loop Continue]
					goto J0x4C2;
				}				
			}
			else
			{
				// End:0x7BF
				if(__NFUN_151__(int(Macro), 0))
				{
					TestKey = Macro;
					ButtonPos.Insert(0, 1);
					ButtonPos[0] = __NFUN_112__(LeftHalf, Key);
					ButtonTex.Insert(0, 1);
					ButtonTex[0] = myHUD.MyButtons.GetIcon(int(TestKey));
					ButtonVec.Insert(0, 1);
					ButtonVec[0].X = Canvas.CurX;
					ButtonVec[0].Y = Canvas.CurY;
					// End:0x7A0
					if(__NFUN_119__(ButtonTex[0], none))
					{
						Key = __NFUN_112__(Key, "    ");						
					}
					else
					{
						Key = __NFUN_112__(__NFUN_112__(__NFUN_112__(Key, "["), TestKey), "]");
					}					
				}
				else
				{
					Key = "";
					iIter = 0;
					NumKeys = 0;
					TestKey = Canvas.Viewport.Actor.ConsoleCommand(__NFUN_168__(__NFUN_112__(__NFUN_112__("BINDING2KEYSTR \"", Macro), "\""), string(iIter)));
					J0x823:

					// End:0x9F8 [Loop If]
					if(__NFUN_123__(TestKey, ""))
					{
						// End:0x858
						if(__NFUN_130__(bJoyUser, __NFUN_123__(__NFUN_128__(TestKey, 3), "Joy")))
						{
							TestKey = "";							
						}
						else
						{
							// End:0x880
							if(__NFUN_130__(__NFUN_129__(bJoyUser), __NFUN_122__(__NFUN_128__(TestKey, 3), "Joy")))
							{
								TestKey = "";
							}
						}
						// End:0x9A0
						if(__NFUN_123__(TestKey, ""))
						{
							// End:0x8A7
							if(__NFUN_151__(NumKeys, 0))
							{
								Key = __NFUN_112__(Key, "/");
							}
							ButtonPos.Insert(0, 1);
							ButtonPos[0] = __NFUN_112__(LeftHalf, Key);
							ButtonTex.Insert(0, 1);
							ButtonTex[0] = myHUD.MyButtons.GetIcon(int(Canvas.Viewport.Actor.ConsoleCommand(__NFUN_168__("KEYNO", TestKey))));
							ButtonVec.Insert(0, 1);
							ButtonVec[0].X = Canvas.CurX;
							ButtonVec[0].Y = Canvas.CurY;
							// End:0x97D
							if(__NFUN_119__(ButtonTex[0], none))
							{
								Key = __NFUN_112__(Key, "    ");								
							}
							else
							{
								Key = __NFUN_112__(__NFUN_112__(__NFUN_112__(Key, "["), TestKey), "]");
							}
							__NFUN_165__(NumKeys);
						}
						__NFUN_165__(iIter);
						TestKey = Canvas.Viewport.Actor.ConsoleCommand(__NFUN_168__(__NFUN_112__(__NFUN_112__("BINDING2KEYSTR \"", Macro), "\""), string(iIter)));
						// [Loop Continue]
						goto J0x823;
					}
				}
			}
		}
		// End:0xA1A
		if(__NFUN_122__(Key, ""))
		{
			Key = "[UNDEFINED]";			
		}
		else
		{
			Key = __NFUN_112__(Key, "");
		}
		OutStr = __NFUN_112__(__NFUN_112__(LeftHalf, Key), RightHalf);
		// [Loop Continue]
		goto J0x137;
	}
	return OutStr;
	return;
}
