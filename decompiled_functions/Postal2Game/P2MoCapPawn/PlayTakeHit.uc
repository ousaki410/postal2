Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PlayTakeHit'
function PlayTakeHit()
{
	local @NULL HitLoc;

	// End:0x660
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(DamageType, Class'BaseFX.OnFireDamage'), __NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))), __NFUN_119__(DamageType, Class'BaseFX.ElectricalDamage')))
	{
		// End:0x4D
		if(bIsKnockedOut)
		{
			__NFUN_259__('ko_loop2', 5.0000000);			
		}
		else
		{
			// End:0x97
			if(bIsDeathCrawling)
			{
				BlendAlpha = __NFUN_174__(__NFUN_171__(__NFUN_195__(), 0.4000000), 0.1000000);
				BlendTime = 0.2000000;
				AnimBlendParams(12, BlendAlpha);
				__NFUN_294__(GetAnimDeathCrawlDeath(), BlendTime, 12);				
			}
			else
			{
				// End:0xE1
				if(bIsCowering)
				{
					BlendAlpha = __NFUN_174__(__NFUN_171__(__NFUN_195__(), 0.5000000), 0.1000000);
					BlendTime = 0.2000000;
					AnimBlendParams(12, BlendAlpha);
					__NFUN_294__(GetAnimCowerInBall(), BlendTime, 12);					
				}
				else
				{
					__NFUN_229__(Rotation, X, Y, Z);
					Dir = __NFUN_226__(__NFUN_216__(HitLoc, Location));
					// End:0x12D
					if(bIsCrouched)
					{
						BlendAlpha = 0.2000000;
						BlendTime = 0.5000000;						
					}
					else
					{
						BlendAlpha = 1.0000000;
						BlendTime = __NFUN_174__(0.2500000, __NFUN_171__(__NFUN_195__(), 0.1000000));
					}
					wstyle = GetWeaponHoldStyle();
					// End:0x264
					if(__NFUN_114__(DamageType, Class'BaseFX.ShovelDamage'))
					{
						PercentUpBody = __NFUN_172__(__NFUN_175__(HitLoc.Z, Location.Z), CollisionHeight);
						// End:0x264
						if(__NFUN_130__(__NFUN_177__(PercentUpBody, HEAD_RATIO_OF_FULL_HEIGHT), bHeadCanComeOff))
						{
							// End:0x1CE
							if(__NFUN_119__(DamageInstigator, none))
							{
								Dir = __NFUN_226__(__NFUN_216__(DamageInstigator.Location, Location));
							}
							BlendTime = 0.2000000;
							BlendAlpha = __NFUN_174__(0.5000000, __NFUN_171__(__NFUN_195__(), 0.5000000));
							// End:0x231
							if(__NFUN_176__(__NFUN_219__(Dir, X), float(0)))
							{
								AnimBlendParams(12, BlendAlpha, 0.0000000, 0.0000000, 'MALE01 neck');
								__NFUN_294__('s_neckr', BlendTime, 12);								
							}
							else
							{
								AnimBlendParams(12, BlendAlpha, 0.0000000, 0.0000000, 'MALE01 neck');
								__NFUN_294__('s_neckl', BlendTime, 12);
							}
							bDidHit = true;
						}
					}
					// End:0x349
					if(__NFUN_130__(__NFUN_119__(Class<P2Damage>(DamageType), none), Class<P2Damage>(DamageType).default.bNonLethal))
					{
						// End:0x341
						if(__NFUN_177__(NonLethalHealth, float(0)))
						{
							BlendTime = 1.0000000;
							BlendAlpha = __NFUN_174__(0.5000000, __NFUN_171__(__NFUN_195__(), 0.5000000));
							// End:0x2F0
							if(__NFUN_177__(__NFUN_219__(Dir, Y), 0.2500000))
							{
								AnimBlendParams(12, BlendAlpha);
								__NFUN_294__('ko_hit3', BlendTime, 12);								
							}
							else
							{
								// End:0x325
								if(__NFUN_176__(__NFUN_219__(Dir, Y), 0.2500000))
								{
									AnimBlendParams(12, BlendAlpha);
									__NFUN_294__('ko_hit2', BlendTime, 12);									
								}
								else
								{
									AnimBlendParams(12, BlendAlpha);
									__NFUN_294__('ko_hit1', BlendTime, 12);
								}
							}
						}
						bDidHit = true;
					}
					// End:0x660
					if(__NFUN_129__(bDidHit))
					{
						// End:0x3CA
						if(__NFUN_154__(int(wstyle), int(1)))
						{
							BlendAlpha = __NFUN_174__(__NFUN_171__(__NFUN_195__(), 0.5000000), 0.5000000);
							BlendTime = 0.2000000;
							AnimBlendParams(12, BlendAlpha);
							// End:0x3B8
							if(__NFUN_177__(__NFUN_219__(Dir, Y), float(0)))
							{
								__NFUN_294__('ss_base_hitr', BlendTime, 12);								
							}
							else
							{
								__NFUN_294__('ss_base_hitl', BlendTime, 12);
							}							
						}
						else
						{
							// End:0x440
							if(__NFUN_154__(int(wstyle), int(2)))
							{
								BlendAlpha = __NFUN_174__(__NFUN_171__(__NFUN_195__(), 0.5000000), 0.5000000);
								BlendTime = 0.2000000;
								AnimBlendParams(12, BlendAlpha);
								// End:0x42E
								if(__NFUN_177__(__NFUN_219__(Dir, Y), float(0)))
								{
									__NFUN_294__('sb2_base_hitr', BlendTime, 12);									
								}
								else
								{
									__NFUN_294__('sb2_base_hitl', BlendTime, 12);
								}								
							}
							else
							{
								// End:0x4B6
								if(__NFUN_154__(int(wstyle), int(3)))
								{
									BlendAlpha = __NFUN_174__(__NFUN_171__(__NFUN_195__(), 0.5000000), 0.5000000);
									BlendTime = 0.2000000;
									AnimBlendParams(12, BlendAlpha);
									// End:0x4A4
									if(__NFUN_177__(__NFUN_219__(Dir, Y), float(0)))
									{
										__NFUN_294__('sb2_base_hitr', BlendTime, 12);										
									}
									else
									{
										__NFUN_294__('sb2_base_hitl', BlendTime, 12);
									}									
								}
								else
								{
									// End:0x53E
									if(__NFUN_132__(__NFUN_154__(int(wstyle), int(5)), __NFUN_154__(int(wstyle), int(4))))
									{
										BlendAlpha = __NFUN_174__(__NFUN_171__(__NFUN_195__(), 0.5000000), 0.5000000);
										BlendTime = 0.2000000;
										AnimBlendParams(12, BlendAlpha);
										// End:0x52C
										if(__NFUN_177__(__NFUN_219__(Dir, Y), float(0)))
										{
											__NFUN_294__('sd2_base_hitr', BlendTime, 12);											
										}
										else
										{
											__NFUN_294__('sd2_base_hitl', BlendTime, 12);
										}										
									}
									else
									{
										// End:0x585
										if(__NFUN_176__(__NFUN_219__(Dir, X), float(0)))
										{
											AnimBlendParams(12, BlendAlpha, 0.0000000, 0.0000000, 'MALE01 spine2');
											__NFUN_259__('s_shotSPINE', 0.1000000, BlendTime, 12);											
										}
										else
										{
											// End:0x5E9
											if(__NFUN_132__(__NFUN_177__(__NFUN_219__(Dir, X), 0.9000000), __NFUN_178__(HitLoc.Z, Location.Z)))
											{
												AnimBlendParams(12, BlendAlpha, 0.0000000, 0.0000000, 'MALE01 spine2');
												__NFUN_259__('s_shotstomach', 0.1000000, BlendTime, 12);												
											}
											else
											{
												// End:0x630
												if(__NFUN_177__(__NFUN_219__(Dir, Y), float(0)))
												{
													AnimBlendParams(12, BlendAlpha, 0.0000000, 0.0000000, 'MALE01 spine2');
													__NFUN_259__('s_shotRTfrontshoulder', 0.1000000, BlendTime, 12);													
												}
												else
												{
													AnimBlendParams(12, BlendAlpha, 0.0000000, 0.0000000, 'MALE01 spine2');
													__NFUN_259__('s_shotRTbackshoulder', 0.1000000, BlendTime, 12);
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
	super(Pawn).PlayTakeHit(HitLoc, Damage, DamageType);
	return;
}
