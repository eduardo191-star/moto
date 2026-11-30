.class public Landroid/security/keystore2/AndroidKeyStoreSecretKeyFactorySpi;
.super Ljavax/crypto/SecretKeyFactorySpi;
.source "AndroidKeyStoreSecretKeyFactorySpi.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljavax/crypto/SecretKeyFactorySpi;-><init>()V

    return-void
.end method

.method private static blacklist getGateKeeperSecureUserId()Ljava/math/BigInteger;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/ProviderException;
        }
    .end annotation

    .line 271
    :try_start_0
    invoke-static {}, Landroid/security/GateKeeper;->getSecureUserId()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_8} :catch_9

    return-object v0

    .line 272
    :catch_9
    move-exception v0

    .line 273
    .local v0, "e":Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/security/ProviderException;

    const-string v2, "Failed to get GateKeeper secure user ID"

    invoke-direct {v1, v2, v0}, Ljava/security/ProviderException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method static blacklist getKeyInfo(Landroid/security/keystore2/AndroidKeyStoreKey;)Landroid/security/keystore/KeyInfo;
    .registers 58
    .param p0, "key"    # Landroid/security/keystore2/AndroidKeyStoreKey;

    .line 72
    const/4 v1, 0x0

    .line 74
    .local v1, "securityLevel":I
    const/4 v2, 0x0

    .line 75
    .local v2, "insideSecureHardware":Z
    const/4 v3, -0x1

    .line 76
    .local v3, "origin":I
    const/4 v4, -0x1

    .line 77
    .local v4, "keySize":I
    const/4 v5, 0x0

    .line 80
    .local v5, "purposes":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v6, v0

    .line 81
    .local v6, "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v7, v0

    .line 82
    .local v7, "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v8, 0x0

    .line 83
    .local v8, "keymasterSwEnforcedUserAuthenticators":I
    const/4 v9, 0x0

    .line 84
    .local v9, "keymasterHwEnforcedUserAuthenticators":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v10, v0

    .line 85
    .local v10, "keymasterSecureUserIds":Ljava/util/List;, "Ljava/util/List<Ljava/math/BigInteger;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v11, v0

    .line 86
    .local v11, "encryptionPaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v12, v0

    .line 87
    .local v12, "signaturePaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v13, 0x0

    .line 88
    .local v13, "keyValidityStart":Ljava/util/Date;
    const/4 v14, 0x0

    .line 89
    .local v14, "keyValidityForOriginationEnd":Ljava/util/Date;
    const/4 v15, 0x0

    .line 90
    .local v15, "keyValidityForConsumptionEnd":Ljava/util/Date;
    const-wide/16 v16, 0x0

    .line 91
    .local v16, "userAuthenticationValidityDurationSeconds":J
    const/16 v18, 0x1

    .line 92
    .local v18, "userAuthenticationRequired":Z
    const/16 v19, 0x0

    .line 93
    .local v19, "userAuthenticationValidWhileOnBody":Z
    const/16 v20, 0x0

    .line 94
    .local v20, "unlockedDeviceRequired":Z
    const/16 v21, 0x0

    .line 95
    .local v21, "trustedUserPresenceRequired":Z
    const/16 v22, 0x0

    .line 96
    .local v22, "trustedUserConfirmationRequired":Z
    const/16 v23, -0x1

    .line 98
    .local v23, "remainingUsageCount":I
    :try_start_36
    invoke-virtual/range {p0 .. p0}, Landroid/security/keystore2/AndroidKeyStoreKey;->getAuthorizations()[Landroid/system/keystore2/Authorization;

    move-result-object v0
    :try_end_3a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_36 .. :try_end_3a} :catch_379

    move/from16 v24, v1

    .end local v1    # "securityLevel":I
    .local v24, "securityLevel":I
    :try_start_3c
    array-length v1, v0
    :try_end_3d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3c .. :try_end_3d} :catch_36f

    move/from16 v25, v2

    .end local v2    # "insideSecureHardware":Z
    .local v25, "insideSecureHardware":Z
    move-wide/from16 v50, v16

    const/4 v2, 0x0

    .end local v16    # "userAuthenticationValidityDurationSeconds":J
    .local v50, "userAuthenticationValidityDurationSeconds":J
    :goto_42
    if-ge v2, v1, :cond_2bf

    :try_start_44
    aget-object v16, v0, v2

    move-object/from16 v17, v16

    .line 99
    .local v17, "a":Landroid/system/keystore2/Authorization;
    move-object/from16 v28, v0

    move/from16 v27, v1

    move-object/from16 v1, v17

    .end local v17    # "a":Landroid/system/keystore2/Authorization;
    .local v1, "a":Landroid/system/keystore2/Authorization;
    iget-object v0, v1, Landroid/system/keystore2/Authorization;->keyParameter:Landroid/hardware/security/keymint/KeyParameter;

    iget v0, v0, Landroid/hardware/security/keymint/KeyParameter;->tag:I
    :try_end_52
    .catch Ljava/lang/IllegalArgumentException; {:try_start_44 .. :try_end_52} :catch_2ac

    const-wide/32 v16, 0x7fffffff

    sparse-switch v0, :sswitch_data_38a

    move-object/from16 v54, v13

    move-object/from16 v53, v14

    move-object/from16 v52, v15

    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .end local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .local v52, "keyValidityForConsumptionEnd":Ljava/util/Date;
    .local v53, "keyValidityForOriginationEnd":Ljava/util/Date;
    .local v54, "keyValidityStart":Ljava/util/Date;
    goto/16 :goto_29e

    .line 186
    .end local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .restart local v13    # "keyValidityStart":Ljava/util/Date;
    .restart local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    :sswitch_60
    const/4 v0, 0x1

    .line 187
    .end local v20    # "unlockedDeviceRequired":Z
    .local v0, "unlockedDeviceRequired":Z
    move/from16 v20, v0

    goto/16 :goto_2a4

    .line 197
    .end local v0    # "unlockedDeviceRequired":Z
    .restart local v20    # "unlockedDeviceRequired":Z
    :sswitch_65
    :try_start_65
    iget v0, v1, Landroid/system/keystore2/Authorization;->securityLevel:I

    .line 198
    invoke-static {v0}, Landroid/security/keystore2/KeyStore2ParameterUtils;->isSecureHardware(I)Z

    move-result v0

    .line 199
    .end local v22    # "trustedUserConfirmationRequired":Z
    .local v0, "trustedUserConfirmationRequired":Z
    move/from16 v22, v0

    goto/16 :goto_2a4

    .line 193
    .end local v0    # "trustedUserConfirmationRequired":Z
    .restart local v22    # "trustedUserConfirmationRequired":Z
    :sswitch_6f
    iget v0, v1, Landroid/system/keystore2/Authorization;->securityLevel:I

    .line 194
    invoke-static {v0}, Landroid/security/keystore2/KeyStore2ParameterUtils;->isSecureHardware(I)Z

    move-result v0

    .line 195
    .end local v21    # "trustedUserPresenceRequired":Z
    .local v0, "trustedUserPresenceRequired":Z
    move/from16 v21, v0

    goto/16 :goto_2a4

    .line 189
    .end local v0    # "trustedUserPresenceRequired":Z
    .restart local v21    # "trustedUserPresenceRequired":Z
    :sswitch_79
    iget v0, v1, Landroid/system/keystore2/Authorization;->securityLevel:I

    .line 190
    invoke-static {v0}, Landroid/security/keystore2/KeyStore2ParameterUtils;->isSecureHardware(I)Z

    move-result v0

    .line 191
    .end local v19    # "userAuthenticationValidWhileOnBody":Z
    .local v0, "userAuthenticationValidWhileOnBody":Z
    move/from16 v19, v0

    goto/16 :goto_2a4

    .line 174
    .end local v0    # "userAuthenticationValidWhileOnBody":Z
    .restart local v19    # "userAuthenticationValidWhileOnBody":Z
    :sswitch_83
    const/4 v0, 0x0

    .line 175
    .end local v18    # "userAuthenticationRequired":Z
    .local v0, "userAuthenticationRequired":Z
    move/from16 v18, v0

    goto/16 :goto_2a4

    .line 170
    .end local v0    # "userAuthenticationRequired":Z
    .restart local v18    # "userAuthenticationRequired":Z
    :sswitch_88
    nop

    .line 171
    invoke-static {v1}, Landroid/security/keystore2/KeyStore2ParameterUtils;->getDate(Landroid/system/keystore2/Authorization;)Ljava/util/Date;

    move-result-object v0

    .line 172
    .end local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .local v0, "keyValidityForConsumptionEnd":Ljava/util/Date;
    move-object v15, v0

    goto/16 :goto_2a4

    .line 166
    .end local v0    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    :sswitch_90
    nop

    .line 167
    invoke-static {v1}, Landroid/security/keystore2/KeyStore2ParameterUtils;->getDate(Landroid/system/keystore2/Authorization;)Ljava/util/Date;

    move-result-object v0

    .line 168
    .end local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .local v0, "keyValidityForOriginationEnd":Ljava/util/Date;
    move-object v14, v0

    goto/16 :goto_2a4

    .line 163
    .end local v0    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    :sswitch_98
    invoke-static {v1}, Landroid/security/keystore2/KeyStore2ParameterUtils;->getDate(Landroid/system/keystore2/Authorization;)Ljava/util/Date;

    move-result-object v0
    :try_end_9c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_65 .. :try_end_9c} :catch_9f

    .line 164
    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .local v0, "keyValidityStart":Ljava/util/Date;
    move-object v13, v0

    goto/16 :goto_2a4

    .line 212
    .end local v0    # "keyValidityStart":Ljava/util/Date;
    .end local v1    # "a":Landroid/system/keystore2/Authorization;
    .restart local v13    # "keyValidityStart":Ljava/util/Date;
    :catch_9f
    move-exception v0

    move-object/from16 v55, v6

    move-object/from16 v56, v7

    move/from16 v1, v24

    move/from16 v2, v25

    move-wide/from16 v16, v50

    goto/16 :goto_382

    .line 177
    .restart local v1    # "a":Landroid/system/keystore2/Authorization;
    :sswitch_ac
    nop

    .line 178
    :try_start_ad
    invoke-static {v1}, Landroid/security/keystore2/KeyStore2ParameterUtils;->getUnsignedInt(Landroid/system/keystore2/Authorization;)J

    move-result-wide v29
    :try_end_b1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_ad .. :try_end_b1} :catch_2ac

    move-wide/from16 v31, v29

    .line 179
    .end local v50    # "userAuthenticationValidityDurationSeconds":J
    .local v31, "userAuthenticationValidityDurationSeconds":J
    move-object/from16 v53, v14

    move-object/from16 v52, v15

    move-wide/from16 v14, v31

    .end local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v31    # "userAuthenticationValidityDurationSeconds":J
    .local v14, "userAuthenticationValidityDurationSeconds":J
    .restart local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    cmp-long v0, v14, v16

    if-gtz v0, :cond_c5

    move-wide/from16 v50, v14

    move-object/from16 v15, v52

    move-object/from16 v14, v53

    goto/16 :goto_2a4

    .line 180
    :cond_c5
    :try_start_c5
    new-instance v0, Ljava/security/ProviderException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_cc
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c5 .. :try_end_cc} :catch_f9

    move-object/from16 v54, v13

    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .restart local v54    # "keyValidityStart":Ljava/util/Date;
    :try_start_ce
    const-string v13, "User authentication timeout validity too long: "

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v13, " seconds"

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/security/ProviderException;-><init>(Ljava/lang/String;)V

    .end local v3    # "origin":I
    .end local v4    # "keySize":I
    .end local v5    # "purposes":I
    .end local v6    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v8    # "keymasterSwEnforcedUserAuthenticators":I
    .end local v9    # "keymasterHwEnforcedUserAuthenticators":I
    .end local v10    # "keymasterSecureUserIds":Ljava/util/List;, "Ljava/util/List<Ljava/math/BigInteger;>;"
    .end local v11    # "encryptionPaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v12    # "signaturePaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v14    # "userAuthenticationValidityDurationSeconds":J
    .end local v18    # "userAuthenticationRequired":Z
    .end local v19    # "userAuthenticationValidWhileOnBody":Z
    .end local v20    # "unlockedDeviceRequired":Z
    .end local v21    # "trustedUserPresenceRequired":Z
    .end local v22    # "trustedUserConfirmationRequired":Z
    .end local v23    # "remainingUsageCount":I
    .end local v24    # "securityLevel":I
    .end local v25    # "insideSecureHardware":Z
    .end local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .end local p0    # "key":Landroid/security/keystore2/AndroidKeyStoreKey;
    throw v0
    :try_end_e6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_ce .. :try_end_e6} :catch_e6

    .line 212
    .end local v1    # "a":Landroid/system/keystore2/Authorization;
    .restart local v3    # "origin":I
    .restart local v4    # "keySize":I
    .restart local v5    # "purposes":I
    .restart local v6    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v7    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v8    # "keymasterSwEnforcedUserAuthenticators":I
    .restart local v9    # "keymasterHwEnforcedUserAuthenticators":I
    .restart local v10    # "keymasterSecureUserIds":Ljava/util/List;, "Ljava/util/List<Ljava/math/BigInteger;>;"
    .restart local v11    # "encryptionPaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v12    # "signaturePaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v14    # "userAuthenticationValidityDurationSeconds":J
    .restart local v18    # "userAuthenticationRequired":Z
    .restart local v19    # "userAuthenticationValidWhileOnBody":Z
    .restart local v20    # "unlockedDeviceRequired":Z
    .restart local v21    # "trustedUserPresenceRequired":Z
    .restart local v22    # "trustedUserConfirmationRequired":Z
    .restart local v23    # "remainingUsageCount":I
    .restart local v24    # "securityLevel":I
    .restart local v25    # "insideSecureHardware":Z
    .restart local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v54    # "keyValidityStart":Ljava/util/Date;
    .restart local p0    # "key":Landroid/security/keystore2/AndroidKeyStoreKey;
    :catch_e6
    move-exception v0

    move-object/from16 v55, v6

    move-object/from16 v56, v7

    move-wide/from16 v16, v14

    move/from16 v1, v24

    move/from16 v2, v25

    move-object/from16 v15, v52

    move-object/from16 v14, v53

    move-object/from16 v13, v54

    goto/16 :goto_382

    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .restart local v13    # "keyValidityStart":Ljava/util/Date;
    :catch_f9
    move-exception v0

    move-object/from16 v54, v13

    move-object/from16 v55, v6

    move-object/from16 v56, v7

    move-wide/from16 v16, v14

    move/from16 v1, v24

    move/from16 v2, v25

    move-object/from16 v15, v52

    move-object/from16 v14, v53

    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .restart local v54    # "keyValidityStart":Ljava/util/Date;
    goto/16 :goto_382

    .line 201
    .end local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .restart local v1    # "a":Landroid/system/keystore2/Authorization;
    .restart local v13    # "keyValidityStart":Ljava/util/Date;
    .local v14, "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v50    # "userAuthenticationValidityDurationSeconds":J
    :sswitch_10c
    move-object/from16 v54, v13

    move-object/from16 v53, v14

    move-object/from16 v52, v15

    .line 202
    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .end local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v54    # "keyValidityStart":Ljava/util/Date;
    :try_start_112
    invoke-static {v1}, Landroid/security/keystore2/KeyStore2ParameterUtils;->getUnsignedInt(Landroid/system/keystore2/Authorization;)J

    move-result-wide v13

    .line 203
    .local v13, "remainingUsageCountUnsigned":J
    cmp-long v0, v13, v16

    if-gtz v0, :cond_125

    .line 208
    long-to-int v0, v13

    move/from16 v23, v0

    move-object/from16 v15, v52

    move-object/from16 v14, v53

    move-object/from16 v13, v54

    .end local v23    # "remainingUsageCount":I
    .local v0, "remainingUsageCount":I
    goto/16 :goto_2a4

    .line 204
    .end local v0    # "remainingUsageCount":I
    .restart local v23    # "remainingUsageCount":I
    :cond_125
    new-instance v0, Ljava/security/ProviderException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Usage count of limited use key too long: "

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/security/ProviderException;-><init>(Ljava/lang/String;)V

    .end local v3    # "origin":I
    .end local v4    # "keySize":I
    .end local v5    # "purposes":I
    .end local v6    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v8    # "keymasterSwEnforcedUserAuthenticators":I
    .end local v9    # "keymasterHwEnforcedUserAuthenticators":I
    .end local v10    # "keymasterSecureUserIds":Ljava/util/List;, "Ljava/util/List<Ljava/math/BigInteger;>;"
    .end local v11    # "encryptionPaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v12    # "signaturePaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v18    # "userAuthenticationRequired":Z
    .end local v19    # "userAuthenticationValidWhileOnBody":Z
    .end local v20    # "unlockedDeviceRequired":Z
    .end local v21    # "trustedUserPresenceRequired":Z
    .end local v22    # "trustedUserConfirmationRequired":Z
    .end local v23    # "remainingUsageCount":I
    .end local v24    # "securityLevel":I
    .end local v25    # "insideSecureHardware":Z
    .end local v50    # "userAuthenticationValidityDurationSeconds":J
    .end local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .end local p0    # "key":Landroid/security/keystore2/AndroidKeyStoreKey;
    throw v0

    .line 108
    .restart local v3    # "origin":I
    .restart local v4    # "keySize":I
    .restart local v5    # "purposes":I
    .restart local v6    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v7    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v8    # "keymasterSwEnforcedUserAuthenticators":I
    .restart local v9    # "keymasterHwEnforcedUserAuthenticators":I
    .restart local v10    # "keymasterSecureUserIds":Ljava/util/List;, "Ljava/util/List<Ljava/math/BigInteger;>;"
    .restart local v11    # "encryptionPaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v12    # "signaturePaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v13, "keyValidityStart":Ljava/util/Date;
    .restart local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v18    # "userAuthenticationRequired":Z
    .restart local v19    # "userAuthenticationValidWhileOnBody":Z
    .restart local v20    # "unlockedDeviceRequired":Z
    .restart local v21    # "trustedUserPresenceRequired":Z
    .restart local v22    # "trustedUserConfirmationRequired":Z
    .restart local v23    # "remainingUsageCount":I
    .restart local v24    # "securityLevel":I
    .restart local v25    # "insideSecureHardware":Z
    .restart local v50    # "userAuthenticationValidityDurationSeconds":J
    .restart local p0    # "key":Landroid/security/keystore2/AndroidKeyStoreKey;
    :sswitch_13e
    move-object/from16 v54, v13

    move-object/from16 v53, v14

    move-object/from16 v52, v15

    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .end local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v54    # "keyValidityStart":Ljava/util/Date;
    invoke-static {v1}, Landroid/security/keystore2/KeyStore2ParameterUtils;->getUnsignedInt(Landroid/system/keystore2/Authorization;)J

    move-result-wide v13

    .line 109
    .local v13, "keySizeUnsigned":J
    cmp-long v0, v13, v16

    if-gtz v0, :cond_156

    .line 113
    long-to-int v0, v13

    .line 114
    .end local v4    # "keySize":I
    .local v0, "keySize":I
    move v4, v0

    move-object/from16 v15, v52

    move-object/from16 v14, v53

    move-object/from16 v13, v54

    goto/16 :goto_2a4

    .line 110
    .end local v0    # "keySize":I
    .restart local v4    # "keySize":I
    :cond_156
    new-instance v0, Ljava/security/ProviderException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Key too large: "

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v15, " bits"

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/security/ProviderException;-><init>(Ljava/lang/String;)V

    .end local v3    # "origin":I
    .end local v4    # "keySize":I
    .end local v5    # "purposes":I
    .end local v6    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v8    # "keymasterSwEnforcedUserAuthenticators":I
    .end local v9    # "keymasterHwEnforcedUserAuthenticators":I
    .end local v10    # "keymasterSecureUserIds":Ljava/util/List;, "Ljava/util/List<Ljava/math/BigInteger;>;"
    .end local v11    # "encryptionPaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v12    # "signaturePaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v18    # "userAuthenticationRequired":Z
    .end local v19    # "userAuthenticationValidWhileOnBody":Z
    .end local v20    # "unlockedDeviceRequired":Z
    .end local v21    # "trustedUserPresenceRequired":Z
    .end local v22    # "trustedUserConfirmationRequired":Z
    .end local v23    # "remainingUsageCount":I
    .end local v24    # "securityLevel":I
    .end local v25    # "insideSecureHardware":Z
    .end local v50    # "userAuthenticationValidityDurationSeconds":J
    .end local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .end local p0    # "key":Landroid/security/keystore2/AndroidKeyStoreKey;
    throw v0

    .line 120
    .restart local v3    # "origin":I
    .restart local v4    # "keySize":I
    .restart local v5    # "purposes":I
    .restart local v6    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v7    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v8    # "keymasterSwEnforcedUserAuthenticators":I
    .restart local v9    # "keymasterHwEnforcedUserAuthenticators":I
    .restart local v10    # "keymasterSecureUserIds":Ljava/util/List;, "Ljava/util/List<Ljava/math/BigInteger;>;"
    .restart local v11    # "encryptionPaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v12    # "signaturePaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v13, "keyValidityStart":Ljava/util/Date;
    .restart local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v18    # "userAuthenticationRequired":Z
    .restart local v19    # "userAuthenticationValidWhileOnBody":Z
    .restart local v20    # "unlockedDeviceRequired":Z
    .restart local v21    # "trustedUserPresenceRequired":Z
    .restart local v22    # "trustedUserConfirmationRequired":Z
    .restart local v23    # "remainingUsageCount":I
    .restart local v24    # "securityLevel":I
    .restart local v25    # "insideSecureHardware":Z
    .restart local v50    # "userAuthenticationValidityDurationSeconds":J
    .restart local p0    # "key":Landroid/security/keystore2/AndroidKeyStoreKey;
    :sswitch_175
    move-object/from16 v54, v13

    move-object/from16 v53, v14

    move-object/from16 v52, v15

    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .end local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v54    # "keyValidityStart":Ljava/util/Date;
    iget-object v0, v1, Landroid/system/keystore2/Authorization;->keyParameter:Landroid/hardware/security/keymint/KeyParameter;

    iget-object v0, v0, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v0}, Landroid/hardware/security/keymint/KeyParameterValue;->getPaddingMode()I

    move-result v0
    :try_end_183
    .catch Ljava/lang/IllegalArgumentException; {:try_start_112 .. :try_end_183} :catch_28b

    move v13, v0

    .line 122
    .local v13, "paddingMode":I
    const/4 v0, 0x5

    if-eq v13, v0, :cond_194

    const/4 v0, 0x3

    if-ne v13, v0, :cond_18b

    goto :goto_194

    .line 129
    :cond_18b
    nop

    .line 130
    :try_start_18c
    invoke-static {v13}, Landroid/security/keystore/KeyProperties$EncryptionPadding;->fromKeymaster(I)Ljava/lang/String;

    move-result-object v0

    .line 132
    .local v0, "jcaPadding":Ljava/lang/String;
    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_19d

    .line 124
    .end local v0    # "jcaPadding":Ljava/lang/String;
    :cond_194
    :goto_194
    nop

    .line 125
    invoke-static {v13}, Landroid/security/keystore/KeyProperties$SignaturePadding;->fromKeymaster(I)Ljava/lang/String;

    move-result-object v0

    .line 127
    .local v0, "padding":Ljava/lang/String;
    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_19c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_18c .. :try_end_19c} :catch_19f

    .line 128
    nop

    .line 137
    .end local v0    # "padding":Ljava/lang/String;
    :goto_19d
    goto/16 :goto_29e

    .line 134
    :catch_19f
    move-exception v0

    .line 135
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    :try_start_1a0
    new-instance v2, Ljava/security/ProviderException;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Unsupported padding: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v2, v14}, Ljava/security/ProviderException;-><init>(Ljava/lang/String;)V

    .end local v3    # "origin":I
    .end local v4    # "keySize":I
    .end local v5    # "purposes":I
    .end local v6    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v8    # "keymasterSwEnforcedUserAuthenticators":I
    .end local v9    # "keymasterHwEnforcedUserAuthenticators":I
    .end local v10    # "keymasterSecureUserIds":Ljava/util/List;, "Ljava/util/List<Ljava/math/BigInteger;>;"
    .end local v11    # "encryptionPaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v12    # "signaturePaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v18    # "userAuthenticationRequired":Z
    .end local v19    # "userAuthenticationValidWhileOnBody":Z
    .end local v20    # "unlockedDeviceRequired":Z
    .end local v21    # "trustedUserPresenceRequired":Z
    .end local v22    # "trustedUserConfirmationRequired":Z
    .end local v23    # "remainingUsageCount":I
    .end local v24    # "securityLevel":I
    .end local v25    # "insideSecureHardware":Z
    .end local v50    # "userAuthenticationValidityDurationSeconds":J
    .end local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .end local p0    # "key":Landroid/security/keystore2/AndroidKeyStoreKey;
    throw v2

    .line 140
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    .restart local v3    # "origin":I
    .restart local v4    # "keySize":I
    .restart local v5    # "purposes":I
    .restart local v6    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v7    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v8    # "keymasterSwEnforcedUserAuthenticators":I
    .restart local v9    # "keymasterHwEnforcedUserAuthenticators":I
    .restart local v10    # "keymasterSecureUserIds":Ljava/util/List;, "Ljava/util/List<Ljava/math/BigInteger;>;"
    .restart local v11    # "encryptionPaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v12    # "signaturePaddingsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v13, "keyValidityStart":Ljava/util/Date;
    .restart local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v18    # "userAuthenticationRequired":Z
    .restart local v19    # "userAuthenticationValidWhileOnBody":Z
    .restart local v20    # "unlockedDeviceRequired":Z
    .restart local v21    # "trustedUserPresenceRequired":Z
    .restart local v22    # "trustedUserConfirmationRequired":Z
    .restart local v23    # "remainingUsageCount":I
    .restart local v24    # "securityLevel":I
    .restart local v25    # "insideSecureHardware":Z
    .restart local v50    # "userAuthenticationValidityDurationSeconds":J
    .restart local p0    # "key":Landroid/security/keystore2/AndroidKeyStoreKey;
    :sswitch_1b9
    move-object/from16 v54, v13

    move-object/from16 v53, v14

    move-object/from16 v52, v15

    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .end local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v54    # "keyValidityStart":Ljava/util/Date;
    iget-object v0, v1, Landroid/system/keystore2/Authorization;->keyParameter:Landroid/hardware/security/keymint/KeyParameter;

    iget-object v0, v0, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    .line 141
    invoke-virtual {v0}, Landroid/hardware/security/keymint/KeyParameterValue;->getDigest()I

    move-result v0

    .line 140
    invoke-static {v0}, Landroid/security/keystore/KeyProperties$Digest;->fromKeymaster(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    goto/16 :goto_29e

    .line 144
    .end local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .restart local v13    # "keyValidityStart":Ljava/util/Date;
    .restart local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    :sswitch_1d0
    move-object/from16 v54, v13

    move-object/from16 v53, v14

    move-object/from16 v52, v15

    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .end local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v54    # "keyValidityStart":Ljava/util/Date;
    iget-object v0, v1, Landroid/system/keystore2/Authorization;->keyParameter:Landroid/hardware/security/keymint/KeyParameter;

    iget-object v0, v0, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    .line 146
    invoke-virtual {v0}, Landroid/hardware/security/keymint/KeyParameterValue;->getBlockMode()I

    move-result v0

    .line 145
    invoke-static {v0}, Landroid/security/keystore/KeyProperties$BlockMode;->fromKeymaster(I)Ljava/lang/String;

    move-result-object v0

    .line 144
    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 148
    goto/16 :goto_29e

    .line 116
    .end local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .restart local v13    # "keyValidityStart":Ljava/util/Date;
    .restart local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    :sswitch_1e7
    move-object/from16 v54, v13

    move-object/from16 v53, v14

    move-object/from16 v52, v15

    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .end local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v54    # "keyValidityStart":Ljava/util/Date;
    iget-object v0, v1, Landroid/system/keystore2/Authorization;->keyParameter:Landroid/hardware/security/keymint/KeyParameter;

    iget-object v0, v0, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    .line 117
    invoke-virtual {v0}, Landroid/hardware/security/keymint/KeyParameterValue;->getKeyPurpose()I

    move-result v0

    .line 116
    invoke-static {v0}, Landroid/security/keystore/KeyProperties$Purpose;->fromKeymaster(I)I

    move-result v0

    or-int/2addr v0, v5

    .line 118
    .end local v5    # "purposes":I
    .local v0, "purposes":I
    move v5, v0

    move-object/from16 v15, v52

    move-object/from16 v14, v53

    move-object/from16 v13, v54

    goto/16 :goto_2a4

    .line 101
    .end local v0    # "purposes":I
    .end local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .restart local v5    # "purposes":I
    .restart local v13    # "keyValidityStart":Ljava/util/Date;
    .restart local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    :sswitch_203
    move-object/from16 v54, v13

    move-object/from16 v53, v14

    move-object/from16 v52, v15

    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .end local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v54    # "keyValidityStart":Ljava/util/Date;
    iget v0, v1, Landroid/system/keystore2/Authorization;->securityLevel:I

    .line 102
    invoke-static {v0}, Landroid/security/keystore2/KeyStore2ParameterUtils;->isSecureHardware(I)Z

    move-result v0
    :try_end_20f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1a0 .. :try_end_20f} :catch_28b

    move v13, v0

    .line 103
    .end local v25    # "insideSecureHardware":Z
    .local v13, "insideSecureHardware":Z
    :try_start_210
    iget v0, v1, Landroid/system/keystore2/Authorization;->securityLevel:I
    :try_end_212
    .catch Ljava/lang/IllegalArgumentException; {:try_start_210 .. :try_end_212} :catch_23d

    move v14, v0

    .line 104
    .end local v24    # "securityLevel":I
    .local v14, "securityLevel":I
    :try_start_213
    iget-object v0, v1, Landroid/system/keystore2/Authorization;->keyParameter:Landroid/hardware/security/keymint/KeyParameter;

    iget-object v0, v0, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    .line 105
    invoke-virtual {v0}, Landroid/hardware/security/keymint/KeyParameterValue;->getOrigin()I

    move-result v0

    .line 104
    invoke-static {v0}, Landroid/security/keystore/KeyProperties$Origin;->fromKeymaster(I)I

    move-result v0
    :try_end_21f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_213 .. :try_end_21f} :catch_22c

    .line 106
    .end local v3    # "origin":I
    .local v0, "origin":I
    move v3, v0

    move/from16 v25, v13

    move/from16 v24, v14

    move-object/from16 v15, v52

    move-object/from16 v14, v53

    move-object/from16 v13, v54

    goto/16 :goto_2a4

    .line 212
    .end local v0    # "origin":I
    .end local v1    # "a":Landroid/system/keystore2/Authorization;
    .restart local v3    # "origin":I
    :catch_22c
    move-exception v0

    move-object/from16 v55, v6

    move-object/from16 v56, v7

    move v2, v13

    move v1, v14

    move-wide/from16 v16, v50

    move-object/from16 v15, v52

    move-object/from16 v14, v53

    move-object/from16 v13, v54

    goto/16 :goto_382

    .end local v14    # "securityLevel":I
    .restart local v24    # "securityLevel":I
    :catch_23d
    move-exception v0

    move-object/from16 v55, v6

    move-object/from16 v56, v7

    move v2, v13

    move/from16 v1, v24

    move-wide/from16 v16, v50

    move-object/from16 v15, v52

    move-object/from16 v14, v53

    move-object/from16 v13, v54

    goto/16 :goto_382

    .line 150
    .end local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .restart local v1    # "a":Landroid/system/keystore2/Authorization;
    .local v13, "keyValidityStart":Ljava/util/Date;
    .local v14, "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v25    # "insideSecureHardware":Z
    :sswitch_24f
    move-object/from16 v54, v13

    move-object/from16 v53, v14

    move-object/from16 v52, v15

    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .end local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v54    # "keyValidityStart":Ljava/util/Date;
    :try_start_255
    iget-object v0, v1, Landroid/system/keystore2/Authorization;->keyParameter:Landroid/hardware/security/keymint/KeyParameter;

    iget-object v0, v0, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v0}, Landroid/hardware/security/keymint/KeyParameterValue;->getHardwareAuthenticatorType()I

    move-result v0

    .line 151
    .local v0, "authenticatorType":I
    iget v13, v1, Landroid/system/keystore2/Authorization;->securityLevel:I

    invoke-static {v13}, Landroid/security/keystore2/KeyStore2ParameterUtils;->isSecureHardware(I)Z

    move-result v13

    if-eqz v13, :cond_26d

    .line 152
    move v9, v0

    move-object/from16 v15, v52

    move-object/from16 v14, v53

    move-object/from16 v13, v54

    goto :goto_2a4

    .line 154
    :cond_26d
    move v8, v0

    .line 156
    move-object/from16 v15, v52

    move-object/from16 v14, v53

    move-object/from16 v13, v54

    goto :goto_2a4

    .line 158
    .end local v0    # "authenticatorType":I
    .end local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .restart local v13    # "keyValidityStart":Ljava/util/Date;
    .restart local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    :sswitch_275
    move-object/from16 v54, v13

    move-object/from16 v53, v14

    move-object/from16 v52, v15

    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .end local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v54    # "keyValidityStart":Ljava/util/Date;
    iget-object v0, v1, Landroid/system/keystore2/Authorization;->keyParameter:Landroid/hardware/security/keymint/KeyParameter;

    iget-object v0, v0, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    .line 160
    invoke-virtual {v0}, Landroid/hardware/security/keymint/KeyParameterValue;->getLongInteger()J

    move-result-wide v13

    .line 159
    invoke-static {v13, v14}, Landroid/security/keymaster/KeymasterArguments;->toUint64(J)Ljava/math/BigInteger;

    move-result-object v0

    .line 158
    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_28a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_255 .. :try_end_28a} :catch_28b

    .line 161
    goto :goto_29e

    .line 212
    .end local v1    # "a":Landroid/system/keystore2/Authorization;
    :catch_28b
    move-exception v0

    move-object/from16 v55, v6

    move-object/from16 v56, v7

    move/from16 v1, v24

    move/from16 v2, v25

    move-wide/from16 v16, v50

    move-object/from16 v15, v52

    move-object/from16 v14, v53

    move-object/from16 v13, v54

    goto/16 :goto_382

    .line 98
    :goto_29e
    move-object/from16 v15, v52

    move-object/from16 v14, v53

    move-object/from16 v13, v54

    .end local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .restart local v13    # "keyValidityStart":Ljava/util/Date;
    .restart local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    :goto_2a4
    add-int/lit8 v2, v2, 0x1

    move/from16 v1, v27

    move-object/from16 v0, v28

    goto/16 :goto_42

    .line 212
    :catch_2ac
    move-exception v0

    move-object/from16 v54, v13

    move-object/from16 v53, v14

    move-object/from16 v52, v15

    move-object/from16 v55, v6

    move-object/from16 v56, v7

    move/from16 v1, v24

    move/from16 v2, v25

    move-wide/from16 v16, v50

    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .end local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v54    # "keyValidityStart":Ljava/util/Date;
    goto/16 :goto_382

    .line 214
    .end local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .restart local v13    # "keyValidityStart":Ljava/util/Date;
    .restart local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    :cond_2bf
    move-object/from16 v54, v13

    move-object/from16 v53, v14

    move-object/from16 v52, v15

    .line 215
    .end local v13    # "keyValidityStart":Ljava/util/Date;
    .end local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v15    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .restart local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .restart local v54    # "keyValidityStart":Ljava/util/Date;
    const/4 v0, -0x1

    if-eq v4, v0, :cond_367

    .line 218
    if-eq v3, v0, :cond_35f

    .line 222
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    .line 223
    invoke-interface {v11, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 224
    .local v1, "encryptionPaddings":[Ljava/lang/String;
    new-array v2, v0, [Ljava/lang/String;

    .line 225
    invoke-interface {v12, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 227
    .local v0, "signaturePaddings":[Ljava/lang/String;
    if-eqz v18, :cond_2e3

    if-eqz v9, :cond_2e3

    if-nez v8, :cond_2e3

    const/4 v13, 0x1

    goto :goto_2e4

    :cond_2e3
    const/4 v13, 0x0

    .line 231
    .local v13, "userAuthenticationRequirementEnforcedBySecureHardware":Z
    :goto_2e4
    const/4 v14, 0x0

    new-array v15, v14, [Ljava/lang/String;

    invoke-interface {v6, v15}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [Ljava/lang/String;

    .line 232
    .local v15, "digests":[Ljava/lang/String;
    new-array v2, v14, [Ljava/lang/String;

    invoke-interface {v7, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 234
    .local v2, "blockModes":[Ljava/lang/String;
    const/16 v17, 0x0

    .line 235
    .local v17, "invalidatedByBiometricEnrollment":Z
    const/4 v14, 0x2

    if-eq v8, v14, :cond_2fc

    if-ne v9, v14, :cond_313

    .line 238
    :cond_2fc
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_30f

    .line 239
    invoke-static {}, Landroid/security/keystore2/AndroidKeyStoreSecretKeyFactorySpi;->getGateKeeperSecureUserId()Ljava/math/BigInteger;

    move-result-object v14

    invoke-interface {v10, v14}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_30f

    const/16 v16, 0x1

    goto :goto_311

    :cond_30f
    const/16 v16, 0x0

    :goto_311
    move/from16 v17, v16

    .line 242
    :cond_313
    new-instance v14, Landroid/security/keystore/KeyInfo;

    move-object/from16 v55, v6

    .end local v6    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v55, "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual/range {p0 .. p0}, Landroid/security/keystore2/AndroidKeyStoreKey;->getUserKeyDescriptor()Landroid/system/keystore2/KeyDescriptor;

    move-result-object v6

    iget-object v6, v6, Landroid/system/keystore2/KeyDescriptor;->alias:Ljava/lang/String;

    move-object/from16 v56, v7

    move/from16 v16, v8

    move-wide/from16 v7, v50

    move/from16 v50, v9

    .end local v8    # "keymasterSwEnforcedUserAuthenticators":I
    .end local v9    # "keymasterHwEnforcedUserAuthenticators":I
    .local v7, "userAuthenticationValidityDurationSeconds":J
    .local v16, "keymasterSwEnforcedUserAuthenticators":I
    .local v50, "keymasterHwEnforcedUserAuthenticators":I
    .local v56, "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    long-to-int v9, v7

    .line 256
    if-eqz v13, :cond_32b

    .line 257
    move/from16 v41, v50

    goto :goto_32d

    .line 258
    :cond_32b
    move/from16 v41, v16

    :goto_32d
    move-object/from16 v26, v14

    move-object/from16 v27, v6

    move/from16 v28, v25

    move/from16 v29, v3

    move/from16 v30, v4

    move-object/from16 v31, v54

    move-object/from16 v32, v53

    move-object/from16 v33, v52

    move/from16 v34, v5

    move-object/from16 v35, v1

    move-object/from16 v36, v0

    move-object/from16 v37, v15

    move-object/from16 v38, v2

    move/from16 v39, v18

    move/from16 v40, v9

    move/from16 v42, v13

    move/from16 v43, v19

    move/from16 v44, v20

    move/from16 v45, v21

    move/from16 v46, v17

    move/from16 v47, v22

    move/from16 v48, v24

    move/from16 v49, v23

    invoke-direct/range {v26 .. v49}, Landroid/security/keystore/KeyInfo;-><init>(Ljava/lang/String;ZIILjava/util/Date;Ljava/util/Date;Ljava/util/Date;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ZIIZZZZZZII)V

    .line 242
    return-object v14

    .line 219
    .end local v0    # "signaturePaddings":[Ljava/lang/String;
    .end local v1    # "encryptionPaddings":[Ljava/lang/String;
    .end local v2    # "blockModes":[Ljava/lang/String;
    .end local v13    # "userAuthenticationRequirementEnforcedBySecureHardware":Z
    .end local v15    # "digests":[Ljava/lang/String;
    .end local v16    # "keymasterSwEnforcedUserAuthenticators":I
    .end local v17    # "invalidatedByBiometricEnrollment":Z
    .end local v55    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v56    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v6    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v7, "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v8    # "keymasterSwEnforcedUserAuthenticators":I
    .restart local v9    # "keymasterHwEnforcedUserAuthenticators":I
    .local v50, "userAuthenticationValidityDurationSeconds":J
    :cond_35f
    new-instance v0, Ljava/security/ProviderException;

    const-string v1, "Key origin not available"

    invoke-direct {v0, v1}, Ljava/security/ProviderException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 216
    :cond_367
    new-instance v0, Ljava/security/ProviderException;

    const-string v1, "Key size not available"

    invoke-direct {v0, v1}, Ljava/security/ProviderException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 212
    .end local v25    # "insideSecureHardware":Z
    .end local v50    # "userAuthenticationValidityDurationSeconds":J
    .end local v52    # "keyValidityForConsumptionEnd":Ljava/util/Date;
    .end local v53    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .end local v54    # "keyValidityStart":Ljava/util/Date;
    .local v2, "insideSecureHardware":Z
    .local v13, "keyValidityStart":Ljava/util/Date;
    .restart local v14    # "keyValidityForOriginationEnd":Ljava/util/Date;
    .local v15, "keyValidityForConsumptionEnd":Ljava/util/Date;
    .local v16, "userAuthenticationValidityDurationSeconds":J
    :catch_36f
    move-exception v0

    move/from16 v25, v2

    move-object/from16 v55, v6

    move-object/from16 v56, v7

    move/from16 v1, v24

    .end local v2    # "insideSecureHardware":Z
    .end local v6    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v25    # "insideSecureHardware":Z
    .restart local v55    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v56    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto :goto_382

    .end local v24    # "securityLevel":I
    .end local v25    # "insideSecureHardware":Z
    .end local v55    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v56    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v1, "securityLevel":I
    .restart local v2    # "insideSecureHardware":Z
    .restart local v6    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v7    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catch_379
    move-exception v0

    move/from16 v24, v1

    move/from16 v25, v2

    move-object/from16 v55, v6

    move-object/from16 v56, v7

    .line 213
    .end local v6    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    .restart local v55    # "digestsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v56    # "blockModesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_382
    new-instance v6, Ljava/security/ProviderException;

    const-string v7, "Unsupported key characteristic"

    invoke-direct {v6, v7, v0}, Ljava/security/ProviderException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v6

    :sswitch_data_38a
    .sparse-switch
        -0x5ffffe0a -> :sswitch_275
        0x100001f8 -> :sswitch_24f
        0x100002be -> :sswitch_203
        0x20000001 -> :sswitch_1e7
        0x20000004 -> :sswitch_1d0
        0x20000005 -> :sswitch_1b9
        0x20000006 -> :sswitch_175
        0x30000003 -> :sswitch_13e
        0x30000195 -> :sswitch_10c
        0x300001f9 -> :sswitch_ac
        0x60000190 -> :sswitch_98
        0x60000191 -> :sswitch_90
        0x60000192 -> :sswitch_88
        0x700001f7 -> :sswitch_83
        0x700001fa -> :sswitch_79
        0x700001fb -> :sswitch_6f
        0x700001fc -> :sswitch_65
        0x700001fd -> :sswitch_60
    .end sparse-switch
.end method


# virtual methods
.method protected whitelist test-api engineGenerateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;
    .registers 5
    .param p1, "keySpec"    # Ljava/security/spec/KeySpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 279
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "To generate secret key in Android Keystore, use KeyGenerator initialized with "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-class v2, Landroid/security/keystore/KeyGenParameterSpec;

    .line 281
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected whitelist test-api engineGetKeySpec(Ljavax/crypto/SecretKey;Ljava/lang/Class;)Ljava/security/spec/KeySpec;
    .registers 6
    .param p1, "key"    # Ljavax/crypto/SecretKey;
    .param p2, "keySpecClass"    # Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 51
    if-eqz p2, :cond_6a

    .line 54
    instance-of v0, p1, Landroid/security/keystore2/AndroidKeyStoreSecretKey;

    if-nez v0, :cond_2d

    .line 55
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Only Android KeyStore secret keys supported: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 56
    if-eqz p1, :cond_1e

    invoke-interface {p1}, Ljavax/crypto/SecretKey;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    goto :goto_21

    :cond_1e
    const-string/jumbo v2, "null"

    :goto_21
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 58
    :cond_2d
    const-class v0, Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {v0, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_62

    .line 62
    const-class v0, Landroid/security/keystore/KeyInfo;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 65
    move-object v0, p1

    check-cast v0, Landroid/security/keystore2/AndroidKeyStoreKey;

    .line 67
    .local v0, "keystoreKey":Landroid/security/keystore2/AndroidKeyStoreKey;
    invoke-static {v0}, Landroid/security/keystore2/AndroidKeyStoreSecretKeyFactorySpi;->getKeyInfo(Landroid/security/keystore2/AndroidKeyStoreKey;)Landroid/security/keystore/KeyInfo;

    move-result-object v1

    return-object v1

    .line 63
    .end local v0    # "keystoreKey":Landroid/security/keystore2/AndroidKeyStoreKey;
    :cond_45
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported key spec: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 59
    :cond_62
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    const-string v1, "Key material export of Android KeyStore keys is not supported"

    invoke-direct {v0, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 52
    :cond_6a
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    const-string/jumbo v1, "keySpecClass == null"

    invoke-direct {v0, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected whitelist test-api engineTranslateKey(Ljavax/crypto/SecretKey;)Ljavax/crypto/SecretKey;
    .registers 4
    .param p1, "key"    # Ljavax/crypto/SecretKey;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 286
    if-eqz p1, :cond_f

    .line 288
    instance-of v0, p1, Landroid/security/keystore2/AndroidKeyStoreSecretKey;

    if-eqz v0, :cond_7

    .line 293
    return-object p1

    .line 289
    :cond_7
    new-instance v0, Ljava/security/InvalidKeyException;

    const-string v1, "To import a secret key into Android Keystore, use KeyStore.setEntry"

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 287
    :cond_f
    new-instance v0, Ljava/security/InvalidKeyException;

    const-string/jumbo v1, "key == null"

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
