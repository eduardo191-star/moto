.class public Lcom/android/server/wifi/hotspot2/PasspointProvider;
.super Ljava/lang/Object;
.source "PasspointProvider.java"


# instance fields
.field private mAnonymousIdentity:Ljava/lang/String;

.field private final mAuthParam:Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;

.field private mBestGuessCarrierId:I

.field private mBlockedBssids:Ljava/util/List;

.field private mCaCertificateAliases:Ljava/util/List;

.field private mClientPrivateKeyAndCertificateAlias:Ljava/lang/String;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

.field private mConnectChoice:Ljava/lang/String;

.field private mConnectChoiceRssi:I

.field private final mCreatorUid:I

.field private final mCreatorUserId:I

.field private final mEAPMethodID:I

.field private mHasEverConnected:Z

.field private final mImsiParameter:Lcom/android/server/wifi/IMSIParameter;

.field private mIsFromSuggestion:Z

.field private mIsRestricted:Z

.field private mIsShared:Z

.field private mIsTrusted:Z

.field private final mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

.field private mMostRecentConnectionTime:J

.field private mMostRecentSsid:Ljava/lang/String;

.field private final mPackageName:Ljava/lang/String;

.field private final mProviderId:J

.field private final mRcoiMatchForNetwork:Ljava/util/Map;

.field private mReauthDelay:J

.field private mRemediationCaCertificateAlias:Ljava/lang/String;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;


# direct methods
.method public static synthetic $r8$lambda$HY3A4dIvO7lReSxMYKOY_nQyoJ4(Lcom/android/server/wifi/hotspot2/PasspointProvider;Ljava/util/Map$Entry;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->lambda$sweepMatchedRcoiMap$0(Ljava/util/Map$Entry;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/net/wifi/hotspot2/PasspointConfiguration;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiCarrierInfoManager;JILjava/lang/String;ZLcom/android/server/wifi/Clock;I)V
    .registers 27

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-wide/from16 v4, p4

    move/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move-object/from16 v14, p9

    move/from16 v15, p10

    .line 150
    invoke-direct/range {v0 .. v15}, Lcom/android/server/wifi/hotspot2/PasspointProvider;-><init>(Landroid/net/wifi/hotspot2/PasspointConfiguration;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiCarrierInfoManager;JILjava/lang/String;ZLjava/util/List;Ljava/lang/String;Ljava/lang/String;ZZLcom/android/server/wifi/Clock;I)V

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/hotspot2/PasspointConfiguration;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiCarrierInfoManager;JILjava/lang/String;ZLjava/util/List;Ljava/lang/String;Ljava/lang/String;ZZLcom/android/server/wifi/Clock;I)V
    .registers 19

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 115
    iput v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mBestGuessCarrierId:I

    const-wide/16 v0, 0x0

    .line 124
    iput-wide v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mReauthDelay:J

    .line 125
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mBlockedBssids:Ljava/util/List;

    const/4 v0, 0x0

    .line 126
    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mAnonymousIdentity:Ljava/lang/String;

    .line 127
    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConnectChoice:Ljava/lang/String;

    const/4 v1, 0x0

    .line 128
    iput v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConnectChoiceRssi:I

    .line 129
    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mMostRecentSsid:Ljava/lang/String;

    .line 134
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRcoiMatchForNetwork:Ljava/util/Map;

    .line 160
    new-instance v2, Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-direct {v2, p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;-><init>(Landroid/net/wifi/hotspot2/PasspointConfiguration;)V

    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 161
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    .line 162
    iput-wide p4, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mProviderId:J

    .line 163
    iput p6, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCreatorUid:I

    move/from16 p1, p15

    .line 164
    iput p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCreatorUserId:I

    .line 165
    iput-object p7, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mPackageName:Ljava/lang/String;

    .line 166
    iput-object p9, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCaCertificateAliases:Ljava/util/List;

    .line 167
    iput-object p10, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClientPrivateKeyAndCertificateAlias:Ljava/lang/String;

    .line 168
    iput-object p11, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRemediationCaCertificateAlias:Ljava/lang/String;

    .line 169
    iput-boolean p12, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mHasEverConnected:Z

    move/from16 p1, p13

    .line 170
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsShared:Z

    .line 171
    iput-boolean p8, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsFromSuggestion:Z

    .line 172
    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    const/4 p1, 0x1

    .line 173
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsTrusted:Z

    .line 174
    iput-boolean v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsRestricted:Z

    move-object/from16 p1, p14

    .line 175
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClock:Lcom/android/server/wifi/Clock;

    .line 178
    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential;->getUserCredential()Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;

    move-result-object p1

    if-eqz p1, :cond_76

    const/16 p1, 0x15

    .line 179
    iput p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mEAPMethodID:I

    .line 180
    new-instance p1, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;

    .line 181
    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/Credential;->getUserCredential()Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->getNonEapInnerMethod()Ljava/lang/String;

    move-result-object p2

    .line 180
    invoke-static {p2}, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;->getAuthTypeID(Ljava/lang/String;)I

    move-result p2

    invoke-direct {p1, p2}, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;-><init>(I)V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mAuthParam:Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;

    .line 182
    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mImsiParameter:Lcom/android/server/wifi/IMSIParameter;

    return-void

    .line 183
    :cond_76
    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential;->getCertCredential()Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;

    move-result-object p1

    if-eqz p1, :cond_89

    const/16 p1, 0xd

    .line 184
    iput p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mEAPMethodID:I

    .line 185
    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mAuthParam:Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;

    .line 186
    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mImsiParameter:Lcom/android/server/wifi/IMSIParameter;

    return-void

    .line 188
    :cond_89
    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential;->getSimCredential()Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->getEapType()I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mEAPMethodID:I

    .line 189
    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mAuthParam:Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;

    .line 191
    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential;->getSimCredential()Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->getImsi()Ljava/lang/String;

    move-result-object p1

    .line 190
    invoke-static {p1}, Lcom/android/server/wifi/IMSIParameter;->build(Ljava/lang/String;)Lcom/android/server/wifi/IMSIParameter;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mImsiParameter:Lcom/android/server/wifi/IMSIParameter;

    return-void
.end method

.method private addMatchedRcoi(Landroid/net/wifi/ScanResult;J)V
    .registers 8

    .line 1271
    invoke-virtual {p1}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object p1

    if-eqz p1, :cond_28

    .line 1272
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->getUtf8Text()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 1273
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1274
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRcoiMatchForNetwork:Ljava/util/Map;

    new-instance v1, Landroid/util/Pair;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClock:Lcom/android/server/wifi/Clock;

    .line 1275
    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-direct {v1, p2, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1274
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_28
    return-void
.end method

.method private buildEnterpriseConfigForCertCredential(Landroid/net/wifi/WifiEnterpriseConfig;)V
    .registers 3

    const/4 v0, 0x1

    .line 1025
    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiEnterpriseConfig;->setEapMethod(I)V

    .line 1026
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClientPrivateKeyAndCertificateAlias:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiEnterpriseConfig;->setClientCertificateAlias(Ljava/lang/String;)V

    .line 1027
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCaCertificateAliases:Ljava/util/List;

    invoke-static {v0}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_20

    .line 1028
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCaCertificateAliases:Ljava/util/List;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p0, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiEnterpriseConfig;->setCaCertificateAliases([Ljava/lang/String;)V

    return-void

    .line 1030
    :cond_20
    const-string p0, "/system/etc/security/cacerts"

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiEnterpriseConfig;->setCaPath(Ljava/lang/String;)V

    return-void
.end method

.method private buildEnterpriseConfigForSimCredential(Landroid/net/wifi/WifiEnterpriseConfig;Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;)V
    .registers 4

    .line 1043
    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->getEapType()I

    move-result p0

    const/16 v0, 0x12

    if-eq p0, v0, :cond_2d

    const/16 v0, 0x17

    if-eq p0, v0, :cond_2b

    const/16 v0, 0x32

    if-eq p0, v0, :cond_29

    .line 1056
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unsupported EAP Method: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->getEapType()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "PasspointProvider"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    goto :goto_2e

    :cond_29
    const/4 p0, 0x6

    goto :goto_2e

    :cond_2b
    const/4 p0, 0x5

    goto :goto_2e

    :cond_2d
    const/4 p0, 0x4

    .line 1059
    :goto_2e
    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiEnterpriseConfig;->setEapMethod(I)V

    .line 1060
    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->getImsi()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiEnterpriseConfig;->setPlmn(Ljava/lang/String;)V

    return-void
.end method

.method private buildEnterpriseConfigForUserCredential(Landroid/net/wifi/WifiEnterpriseConfig;Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;)V
    .registers 9

    .line 985
    const-string v0, "PasspointProvider"

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->getPassword()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    .line 986
    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_12
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_12} :catch_13

    goto :goto_1c

    .line 988
    :catch_13
    const-string v2, "Failed to decode password"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 989
    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->getPassword()Ljava/lang/String;

    move-result-object v3

    :goto_1c
    const/4 v2, 0x2

    .line 991
    invoke-virtual {p1, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->setEapMethod(I)V

    .line 992
    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->getUsername()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/net/wifi/WifiEnterpriseConfig;->setIdentity(Ljava/lang/String;)V

    .line 993
    invoke-virtual {p1, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->setPassword(Ljava/lang/String;)V

    .line 994
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCaCertificateAliases:Ljava/util/List;

    invoke-static {v3}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_40

    .line 995
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCaCertificateAliases:Ljava/util/List;

    new-array v3, v1, [Ljava/lang/String;

    invoke-interface {p0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiEnterpriseConfig;->setCaCertificateAliases([Ljava/lang/String;)V

    goto :goto_45

    .line 997
    :cond_40
    const-string p0, "/system/etc/security/cacerts"

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiEnterpriseConfig;->setCaPath(Ljava/lang/String;)V

    .line 1000
    :goto_45
    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->getNonEapInnerMethod()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, -0x1

    sparse-switch v3, :sswitch_data_98

    goto :goto_76

    :sswitch_56
    const-string v3, "MS-CHAP"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5f

    goto :goto_76

    :cond_5f
    move v5, v2

    goto :goto_76

    :sswitch_61
    const-string v3, "MS-CHAP-V2"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6a

    goto :goto_76

    :cond_6a
    move v5, v4

    goto :goto_76

    :sswitch_6c
    const-string v3, "PAP"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_75

    goto :goto_76

    :cond_75
    move v5, v1

    :goto_76
    packed-switch v5, :pswitch_data_a6

    .line 1013
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported Auth: "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->getNonEapInnerMethod()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_94

    :pswitch_8f
    move v1, v2

    goto :goto_94

    :pswitch_91
    const/4 v1, 0x3

    goto :goto_94

    :pswitch_93
    move v1, v4

    .line 1016
    :goto_94
    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setPhase2Method(I)V

    return-void

    :sswitch_data_98
    .sparse-switch
        0x1347f -> :sswitch_6c
        0x25b35e8e -> :sswitch_61
        0x797bbb1b -> :sswitch_56
    .end sparse-switch

    :pswitch_data_a6
    .packed-switch 0x0
        :pswitch_93
        :pswitch_91
        :pswitch_8f
    .end packed-switch
.end method

.method private static buildSimCredentialFromEnterpriseConfig(ILandroid/net/wifi/WifiEnterpriseConfig;)Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;
    .registers 4

    .line 1139
    new-instance v0, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    invoke-direct {v0}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;-><init>()V

    .line 1140
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getPlmn()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 1141
    const-string p0, "PasspointProvider"

    const-string p1, "Missing IMSI for SIM credential"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 1144
    :cond_18
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getPlmn()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->setImsi(Ljava/lang/String;)V

    .line 1145
    invoke-virtual {v0, p0}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->setEapType(I)V

    return-object v0
.end method

.method private static buildUserCredentialFromEnterpriseConfig(Landroid/net/wifi/WifiEnterpriseConfig;)Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;
    .registers 8

    .line 1093
    new-instance v0, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;

    invoke-direct {v0}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;-><init>()V

    const/16 v1, 0x15

    .line 1094
    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->setEapType(I)V

    .line 1096
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getIdentity()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "PasspointProvider"

    if-eqz v1, :cond_1d

    .line 1097
    const-string p0, "Missing username for user credential"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 1100
    :cond_1d
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getIdentity()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->setUsername(Ljava/lang/String;)V

    .line 1102
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getPassword()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 1103
    const-string p0, "Missing password for user credential"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 1106
    :cond_34
    new-instance v1, Ljava/lang/String;

    .line 1107
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getPassword()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    const/4 v6, 0x0

    invoke-static {v4, v6}, Landroid/util/Base64;->encode([BI)[B

    move-result-object v4

    invoke-direct {v1, v4, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 1109
    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->setPassword(Ljava/lang/String;)V

    .line 1111
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getPhase2Method()I

    move-result v1

    const/4 v4, 0x1

    if-eq v1, v4, :cond_7a

    const/4 v4, 0x2

    if-eq v1, v4, :cond_74

    const/4 v4, 0x3

    if-eq v1, v4, :cond_6e

    .line 1122
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported phase2 method for TTLS: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getPhase2Method()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 1119
    :cond_6e
    const-string p0, "MS-CHAP-V2"

    invoke-virtual {v0, p0}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->setNonEapInnerMethod(Ljava/lang/String;)V

    return-object v0

    .line 1116
    :cond_74
    const-string p0, "MS-CHAP"

    invoke-virtual {v0, p0}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->setNonEapInnerMethod(Ljava/lang/String;)V

    return-object v0

    .line 1113
    :cond_7a
    const-string p0, "PAP"

    invoke-virtual {v0, p0}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->setNonEapInnerMethod(Ljava/lang/String;)V

    return-object v0
.end method

.method public static convertFromWifiConfig(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/hotspot2/PasspointConfiguration;
    .registers 7

    .line 667
    new-instance v0, Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;-><init>()V

    .line 670
    new-instance v1, Landroid/net/wifi/hotspot2/pps/HomeSp;

    invoke-direct {v1}, Landroid/net/wifi/hotspot2/pps/HomeSp;-><init>()V

    .line 671
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    const-string v4, "PasspointProvider"

    if-eqz v2, :cond_1b

    .line 672
    const-string p0, "Missing FQDN"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 675
    :cond_1b
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/net/wifi/hotspot2/pps/HomeSp;->setFqdn(Ljava/lang/String;)V

    .line 676
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/net/wifi/hotspot2/pps/HomeSp;->setFriendlyName(Ljava/lang/String;)V

    .line 677
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->roamingConsortiumIds:[J

    if-eqz v2, :cond_31

    .line 678
    array-length v5, v2

    invoke-static {v2, v5}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/hotspot2/pps/HomeSp;->setRoamingConsortiumOis([J)V

    .line 681
    :cond_31
    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setHomeSp(Landroid/net/wifi/hotspot2/pps/HomeSp;)V

    .line 682
    iget v1, p0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setCarrierId(I)V

    .line 685
    new-instance v1, Landroid/net/wifi/hotspot2/pps/Credential;

    invoke-direct {v1}, Landroid/net/wifi/hotspot2/pps/Credential;-><init>()V

    .line 686
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getRealm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/hotspot2/pps/Credential;->setRealm(Ljava/lang/String;)V

    .line 687
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v2

    const/4 v5, 0x1

    if-eq v2, v5, :cond_a0

    const/4 v5, 0x2

    if-eq v2, v5, :cond_96

    const/4 v5, 0x4

    if-eq v2, v5, :cond_8a

    const/4 v5, 0x5

    if-eq v2, v5, :cond_7e

    .line 706
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const/4 v5, 0x6

    if-eq v2, v5, :cond_74

    .line 710
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported EAP method: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 711
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 710
    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    :cond_74
    const/16 v2, 0x32

    .line 706
    invoke-static {v2, p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->buildSimCredentialFromEnterpriseConfig(ILandroid/net/wifi/WifiEnterpriseConfig;)Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/net/wifi/hotspot2/pps/Credential;->setSimCredential(Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;)V

    goto :goto_ad

    :cond_7e
    const/16 v2, 0x17

    .line 702
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-static {v2, p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->buildSimCredentialFromEnterpriseConfig(ILandroid/net/wifi/WifiEnterpriseConfig;)Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/net/wifi/hotspot2/pps/Credential;->setSimCredential(Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;)V

    goto :goto_ad

    :cond_8a
    const/16 v2, 0x12

    .line 698
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-static {v2, p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->buildSimCredentialFromEnterpriseConfig(ILandroid/net/wifi/WifiEnterpriseConfig;)Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/net/wifi/hotspot2/pps/Credential;->setSimCredential(Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;)V

    goto :goto_ad

    .line 689
    :cond_96
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->buildUserCredentialFromEnterpriseConfig(Landroid/net/wifi/WifiEnterpriseConfig;)Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/net/wifi/hotspot2/pps/Credential;->setUserCredential(Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;)V

    goto :goto_ad

    .line 693
    :cond_a0
    new-instance p0, Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;

    invoke-direct {p0}, Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;-><init>()V

    .line 694
    const-string v2, "x509v3"

    invoke-virtual {p0, v2}, Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;->setCertType(Ljava/lang/String;)V

    .line 695
    invoke-virtual {v1, p0}, Landroid/net/wifi/hotspot2/pps/Credential;->setCertCredential(Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;)V

    .line 714
    :goto_ad
    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/Credential;->getUserCredential()Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;

    move-result-object p0

    if-nez p0, :cond_c5

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/Credential;->getCertCredential()Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;

    move-result-object p0

    if-nez p0, :cond_c5

    .line 715
    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/Credential;->getSimCredential()Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object p0

    if-nez p0, :cond_c5

    .line 716
    const-string p0, "Missing credential"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 719
    :cond_c5
    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setCredential(Landroid/net/wifi/hotspot2/pps/Credential;)V

    return-object v0
.end method

.method private static getClientCertificate([Ljava/security/cert/X509Certificate;[B)Ljava/security/cert/X509Certificate;
    .registers 8

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 803
    :cond_4
    :try_start_4
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 804
    array-length v2, p0

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_25

    aget-object v4, p0, v3

    .line 805
    invoke-virtual {v1}, Ljava/security/MessageDigest;->reset()V

    .line 806
    invoke-virtual {v4}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v5

    .line 807
    invoke-static {p1, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5
    :try_end_1f
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_4 .. :try_end_1f} :catch_25
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_4 .. :try_end_1f} :catch_25

    if-eqz v5, :cond_22

    return-object v4

    :cond_22
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :catch_25
    :cond_25
    return-object v0
.end method

.method private getMatchingSimImsi()Ljava/lang/String;
    .registers 4

    .line 440
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionId()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_16

    .line 441
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 442
    invoke-virtual {p0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getMatchingImsiBySubId(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 443
    :cond_16
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCarrierId()I

    move-result v0

    .line 449
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    if-eq v0, v1, :cond_2f

    .line 444
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 445
    invoke-virtual {p0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCarrierId()I

    move-result p0

    invoke-virtual {v2, p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getMatchingSubId(I)I

    move-result p0

    .line 444
    invoke-virtual {v2, p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getMatchingImsiBySubId(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 449
    :cond_2f
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 450
    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential;->getSimCredential()Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->getImsi()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getMatchingImsiCarrierId(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v0

    if-eqz v0, :cond_52

    .line 452
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 453
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mBestGuessCarrierId:I

    return-object v1

    :cond_52
    const/4 p0, 0x0

    return-object p0
.end method

.method private isMeteredNetwork(Landroid/net/wifi/hotspot2/PasspointConfiguration;)Z
    .registers 6

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 833
    :cond_4
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUsageLimitDataLimit()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_18

    .line 834
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUsageLimitTimeLimitInMinutes()J

    move-result-wide v0

    cmp-long p1, v0, v2

    if-lez p1, :cond_17

    goto :goto_18

    :cond_17
    return p0

    :cond_18
    :goto_18
    const/4 p0, 0x1

    return p0
.end method

.method private isProviderBlocked(Landroid/net/wifi/ScanResult;)Z
    .registers 10

    .line 1204
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mReauthDelay:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 1208
    :cond_a
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mReauthDelay:J

    cmp-long v0, v4, v6

    if-ltz v0, :cond_1e

    .line 1210
    iput-wide v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mReauthDelay:J

    .line 1211
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mBlockedBssids:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return v1

    .line 1216
    :cond_1e
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mBlockedBssids:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_32

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mBlockedBssids:Ljava/util/List;

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_31

    goto :goto_32

    :cond_31
    return v1

    :cond_32
    :goto_32
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$sweepMatchedRcoiMap$0(Ljava/util/Map$Entry;)Z
    .registers 6

    .line 1300
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Pair;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/32 v2, 0x927c0

    add-long/2addr v0, v2

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClock:Lcom/android/server/wifi/Clock;

    .line 1301
    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p0

    cmp-long p0, v0, p0

    if-gez p0, :cond_1e

    const/4 p0, 0x1

    return p0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method private matchFqdnAndRcoi(Ljava/util/Map;Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;Ljava/lang/String;Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/hotspot2/PasspointMatch;
    .registers 13

    .line 904
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPDomName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    .line 905
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 906
    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mImsiParameter:Lcom/android/server/wifi/IMSIParameter;

    .line 904
    invoke-static {v0, v1, v2, p3}, Lcom/android/server/wifi/hotspot2/ANQPMatcher;->matchDomainName(Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;Ljava/lang/String;Lcom/android/server/wifi/IMSIParameter;Ljava/lang/String;)Z

    move-result p3

    const-string v0, " match: HomeProvider"

    const-string v1, "PasspointProvider"

    if-eqz p3, :cond_43

    .line 907
    iget-boolean p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_40

    .line 908
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Domain name "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 911
    :cond_40
    sget-object p0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->HomeProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    return-object p0

    .line 915
    :cond_43
    iget-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getOtherHomePartners()[Ljava/lang/String;

    move-result-object p3

    const/4 v2, 0x0

    if-eqz p3, :cond_8d

    .line 916
    iget-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getOtherHomePartners()[Ljava/lang/String;

    move-result-object p3

    array-length v3, p3

    move v4, v2

    :goto_5c
    if-ge v4, v3, :cond_8d

    aget-object v5, p3, v4

    .line 917
    sget-object v6, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPDomName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    .line 918
    invoke-interface {p1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;

    const/4 v7, 0x0

    .line 917
    invoke-static {v6, v5, v7, v7}, Lcom/android/server/wifi/hotspot2/ANQPMatcher;->matchDomainName(Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;Ljava/lang/String;Lcom/android/server/wifi/IMSIParameter;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8a

    .line 920
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_87

    .line 921
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Other Home Partner "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 924
    :cond_87
    sget-object p0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->HomeProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    return-object p0

    :cond_8a
    add-int/lit8 v4, v4, 0x1

    goto :goto_5c

    .line 930
    :cond_8d
    iget-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getMatchAllOis()[J

    move-result-object p3

    .line 942
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    const-wide/16 v3, 0x0

    if-eqz p3, :cond_c2

    .line 933
    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getMatchAllOis()[J

    move-result-object p3

    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPRoamingConsortium:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    .line 934
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;

    const/4 v5, 0x1

    .line 933
    invoke-direct {p0, p3, v0, p2, v5}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->matchOis([JLcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;Z)J

    move-result-wide v5

    cmp-long p3, v5, v3

    if-eqz p3, :cond_f2

    .line 937
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_bf

    .line 938
    const-string p0, "All HomeOI RCOI match: HomeProvider"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 940
    :cond_bf
    sget-object p0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->HomeProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    return-object p0

    .line 942
    :cond_c2
    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getMatchAnyOis()[J

    move-result-object p3

    if-eqz p3, :cond_f2

    .line 945
    iget-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getMatchAnyOis()[J

    move-result-object p3

    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPRoamingConsortium:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    .line 946
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;

    .line 945
    invoke-direct {p0, p3, v0, p2, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->matchOis([JLcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;Z)J

    move-result-wide v5

    cmp-long p3, v5, v3

    if-eqz p3, :cond_f2

    .line 949
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_ef

    .line 950
    const-string p0, "Any HomeOI RCOI match: HomeProvider"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 952
    :cond_ef
    sget-object p0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->HomeProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    return-object p0

    .line 957
    :cond_f2
    iget-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getRoamingConsortiumOis()[J

    move-result-object p3

    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPRoamingConsortium:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    .line 958
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;

    .line 957
    invoke-direct {p0, p3, p1, p2, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->matchOis([JLcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;Z)J

    move-result-wide p1

    cmp-long p3, p1, v3

    .line 969
    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mVerboseLoggingEnabled:Z

    if-eqz p3, :cond_127

    if-eqz v0, :cond_121

    .line 963
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    .line 962
    const-string v0, "RCOI match: RoamingProvider, selected RCOI = 0x%x"

    invoke-static {v0, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 965
    :cond_121
    invoke-direct {p0, p4, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->addMatchedRcoi(Landroid/net/wifi/ScanResult;J)V

    .line 966
    sget-object p0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->RoamingProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    return-object p0

    :cond_127
    if-eqz v0, :cond_12e

    .line 970
    const-string p0, "No domain name or RCOI match"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 972
    :cond_12e
    sget-object p0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->None:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    return-object p0
.end method

.method private matchOis([JLcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;Z)J
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p4

    .line 852
    invoke-static {v2, v1, v3}, Lcom/android/server/wifi/hotspot2/ANQPMatcher;->matchRoamingConsortium(Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;[JZ)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    .line 854
    const-string v8, "PasspointProvider"

    if-eqz v2, :cond_2a

    .line 855
    iget-boolean v0, v0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_29

    .line 856
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "ANQP RCOI match: 0x%x"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_29
    return-wide v4

    .line 862
    :cond_2a
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->getRoamingConsortiums()[J

    move-result-object v2

    if-eqz v2, :cond_70

    if-nez v1, :cond_33

    goto :goto_70

    .line 867
    :cond_33
    array-length v9, v2

    const/4 v10, 0x0

    move v11, v10

    :goto_36
    if-ge v11, v9, :cond_6f

    aget-wide v12, v2, v11

    .line 869
    array-length v14, v1

    move v15, v10

    :goto_3c
    if-ge v15, v14, :cond_66

    aget-wide v16, v1, v15

    cmp-long v16, v12, v16

    if-nez v16, :cond_63

    .line 871
    iget-boolean v14, v0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mVerboseLoggingEnabled:Z

    if-eqz v14, :cond_59

    .line 872
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v14

    const-string v15, "AP RCOI match: 0x%x"

    invoke-static {v15, v14}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v8, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_59
    if-nez v3, :cond_5c

    return-wide v12

    :cond_5c
    cmp-long v14, v4, v6

    const/4 v15, 0x1

    if-nez v14, :cond_67

    move-wide v4, v12

    goto :goto_67

    :cond_63
    add-int/lit8 v15, v15, 0x1

    goto :goto_3c

    :cond_66
    move v15, v10

    :cond_67
    :goto_67
    if-eqz v3, :cond_6c

    if-nez v15, :cond_6c

    return-wide v6

    :cond_6c
    add-int/lit8 v11, v11, 0x1

    goto :goto_36

    :cond_6f
    return-wide v4

    :cond_70
    :goto_70
    return-wide v6
.end method

.method private static setAnonymousIdentityToNaiRealm(Landroid/net/wifi/WifiEnterpriseConfig;Ljava/lang/String;)V
    .registers 4

    .line 1080
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "anonymous@"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiEnterpriseConfig;->setAnonymousIdentity(Ljava/lang/String;)V

    return-void
.end method

.method private sweepMatchedRcoiMap()V
    .registers 3

    .line 1298
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRcoiMatchForNetwork:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 1299
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRcoiMatchForNetwork:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hotspot2/PasspointProvider$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hotspot2/PasspointProvider;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method


# virtual methods
.method public blockBssOrEss(JZI)V
    .registers 9

    if-ltz p4, :cond_2f

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_9

    goto :goto_2f

    .line 1170
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mReauthDelay:J

    if-nez p4, :cond_1a

    const-wide/32 v2, 0x493e0

    add-long/2addr v0, v2

    .line 1174
    iput-wide v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mReauthDelay:J

    goto :goto_20

    :cond_1a
    mul-int/lit16 p4, p4, 0x3e8

    int-to-long v2, p4

    add-long/2addr v0, v2

    .line 1176
    iput-wide v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mReauthDelay:J

    .line 1184
    :goto_20
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mBlockedBssids:Ljava/util/List;

    if-eqz p3, :cond_28

    .line 1181
    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void

    .line 1184
    :cond_28
    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2f
    :goto_2f
    return-void
.end method

.method public clearProviderBlock()V
    .registers 3

    const-wide/16 v0, 0x0

    .line 1193
    iput-wide v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mReauthDelay:J

    .line 1194
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mBlockedBssids:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 1155
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 729
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 732
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    .line 733
    iget-wide v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mProviderId:J

    iget-wide v5, p1, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mProviderId:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_47

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCaCertificateAliases:Ljava/util/List;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCaCertificateAliases:Ljava/util/List;

    if-nez v1, :cond_1d

    if-nez v3, :cond_47

    goto :goto_23

    .line 735
    :cond_1d
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_47

    :goto_23
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClientPrivateKeyAndCertificateAlias:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClientPrivateKeyAndCertificateAlias:Ljava/lang/String;

    .line 736
    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_47

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-nez v1, :cond_36

    if-nez v3, :cond_47

    goto :goto_3c

    .line 738
    :cond_36
    invoke-virtual {v1, v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_47

    :goto_3c
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRemediationCaCertificateAlias:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRemediationCaCertificateAlias:Ljava/lang/String;

    .line 739
    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_47

    return v0

    :cond_47
    return v2
.end method

.method public getAndRemoveMatchedRcoi(Ljava/lang/String;)J
    .registers 5

    const-wide/16 v0, 0x0

    if-nez p1, :cond_5

    return-wide v0

    .line 1287
    :cond_5
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRcoiMatchForNetwork:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_e

    return-wide v0

    .line 1288
    :cond_e
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRcoiMatchForNetwork:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    if-nez v2, :cond_19

    return-wide v0

    .line 1290
    :cond_19
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRcoiMatchForNetwork:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1291
    iget-object p0, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method public getAnonymousIdentity()Ljava/lang/String;
    .registers 1

    .line 241
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mAnonymousIdentity:Ljava/lang/String;

    return-object p0
.end method

.method public getCaCertificateAliases()Ljava/util/List;
    .registers 1

    .line 250
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCaCertificateAliases:Ljava/util/List;

    return-object p0
.end method

.method public getClientPrivateKeyAndCertificateAlias()Ljava/lang/String;
    .registers 1

    .line 254
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClientPrivateKeyAndCertificateAlias:Ljava/lang/String;

    return-object p0
.end method

.method public getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;
    .registers 2

    .line 246
    new-instance v0, Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-direct {v0, p0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;-><init>(Landroid/net/wifi/hotspot2/PasspointConfiguration;)V

    return-object v0
.end method

.method public getConnectChoice()Ljava/lang/String;
    .registers 1

    .line 1237
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConnectChoice:Ljava/lang/String;

    return-object p0
.end method

.method public getConnectChoiceRssi()I
    .registers 1

    .line 1241
    iget p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConnectChoiceRssi:I

    return p0
.end method

.method public getCreatorUid()I
    .registers 1

    .line 266
    iget p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCreatorUid:I

    return p0
.end method

.method public getHasEverConnected()Z
    .registers 1

    .line 275
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mHasEverConnected:Z

    return p0
.end method

.method public getMostRecentConnectionTime()J
    .registers 3

    .line 1262
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mMostRecentConnectionTime:J

    return-wide v0
.end method

.method public getMostRecentSsid()Ljava/lang/String;
    .registers 1

    .line 1253
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mMostRecentSsid:Ljava/lang/String;

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 1

    .line 271
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public getProviderId()J
    .registers 3

    .line 262
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mProviderId:J

    return-wide v0
.end method

.method public getRemediationCaCertificateAlias()Ljava/lang/String;
    .registers 1

    .line 258
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRemediationCaCertificateAlias:Ljava/lang/String;

    return-object p0
.end method

.method public getWifiConfig()Landroid/net/wifi/WifiConfiguration;
    .registers 9

    .line 548
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    const/4 v1, 0x2

    .line 550
    new-array v2, v1, [Landroid/net/wifi/SecurityParams;

    const/16 v3, 0xb

    .line 551
    invoke-static {v3}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/16 v3, 0xc

    .line 553
    invoke-static {v3}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    .line 550
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 555
    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(Ljava/util/List;)V

    .line 557
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    .line 558
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiConfiguration;->setPasspointUniqueId(Ljava/lang/String;)V

    .line 559
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getRoamingConsortiumOis()[J

    move-result-object v2

    if-eqz v2, :cond_5d

    .line 560
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 561
    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getRoamingConsortiumOis()[J

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 562
    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getRoamingConsortiumOis()[J

    move-result-object v3

    array-length v3, v3

    .line 560
    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v2

    iput-object v2, v0, Landroid/net/wifi/WifiConfiguration;->roamingConsortiumIds:[J

    .line 564
    :cond_5d
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUpdateIdentifier()I

    move-result v2

    const/high16 v3, -0x80000000

    if-eq v2, v3, :cond_7d

    .line 567
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUpdateIdentifier()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Landroid/net/wifi/WifiConfiguration;->updateIdentifier:Ljava/lang/String;

    .line 568
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isMeteredNetwork(Landroid/net/wifi/hotspot2/PasspointConfiguration;)Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 569
    iput v5, v0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    .line 572
    :cond_7d
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFriendlyName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    .line 573
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCarrierId()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_94

    .line 575
    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mBestGuessCarrierId:I

    .line 577
    :cond_94
    iput v2, v0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 578
    iget-object v6, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v6}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v6

    .line 584
    iget-object v7, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-eqz v6, :cond_b4

    .line 579
    invoke-virtual {v7}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiConfiguration;->setSubscriptionGroup(Landroid/os/ParcelUuid;)V

    .line 580
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 581
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getActiveSubscriptionIdInGroup(Landroid/os/ParcelUuid;)I

    move-result v2

    iput v2, v0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    goto :goto_c9

    .line 584
    :cond_b4
    invoke-virtual {v7}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionId()I

    move-result v6

    if-ne v6, v3, :cond_c1

    .line 585
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v3, v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getMatchingSubId(I)I

    move-result v2

    goto :goto_c7

    .line 586
    :cond_c1
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionId()I

    move-result v2

    :goto_c7
    iput v2, v0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    .line 589
    :goto_c9
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->isCarrierMerged()Z

    move-result v2

    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    .line 590
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->isOemPaid()Z

    move-result v2

    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    .line 591
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->isOemPrivate()Z

    move-result v2

    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    .line 593
    new-instance v2, Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-direct {v2}, Landroid/net/wifi/WifiEnterpriseConfig;-><init>()V

    .line 594
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/pps/Credential;->getRealm()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->setRealm(Ljava/lang/String;)V

    .line 595
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->setDomainSuffixMatch(Ljava/lang/String;)V

    .line 596
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/pps/Credential;->getMinimumTlsVersion()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->setMinimumTlsVersion(I)V

    .line 597
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/pps/Credential;->getUserCredential()Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;

    move-result-object v3

    .line 601
    iget-object v6, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-eqz v3, :cond_134

    .line 599
    invoke-virtual {v6}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/pps/Credential;->getUserCredential()Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;

    move-result-object v3

    .line 598
    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->buildEnterpriseConfigForUserCredential(Landroid/net/wifi/WifiEnterpriseConfig;Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;)V

    .line 600
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/pps/Credential;->getRealm()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setAnonymousIdentityToNaiRealm(Landroid/net/wifi/WifiEnterpriseConfig;Ljava/lang/String;)V

    goto :goto_161

    .line 601
    :cond_134
    invoke-virtual {v6}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/pps/Credential;->getCertCredential()Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;

    move-result-object v3

    if-eqz v3, :cond_14f

    .line 602
    invoke-direct {p0, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->buildEnterpriseConfigForCertCredential(Landroid/net/wifi/WifiEnterpriseConfig;)V

    .line 603
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/pps/Credential;->getRealm()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setAnonymousIdentityToNaiRealm(Landroid/net/wifi/WifiEnterpriseConfig;Ljava/lang/String;)V

    goto :goto_161

    .line 605
    :cond_14f
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 606
    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/pps/Credential;->getSimCredential()Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object v3

    .line 605
    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->buildEnterpriseConfigForSimCredential(Landroid/net/wifi/WifiEnterpriseConfig;Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;)V

    .line 607
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mAnonymousIdentity:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->setAnonymousIdentity(Ljava/lang/String;)V

    .line 611
    :goto_161
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getAaaServerTrustedNames()[Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_181

    .line 612
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 613
    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getAaaServerTrustedNames()[Ljava/lang/String;

    move-result-object v3

    const-string v6, ";"

    invoke-static {v6, v3}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 612
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->setDomainSuffixMatch(Ljava/lang/String;)V

    .line 614
    const-string v3, "/system/etc/security/cacerts"

    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->setCaPath(Ljava/lang/String;)V

    .line 616
    :cond_181
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v3

    if-eqz v3, :cond_190

    .line 617
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getDecoratedIdentityPrefix()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->setDecoratedIdentityPrefix(Ljava/lang/String;)V

    .line 619
    :cond_190
    iput-object v2, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 623
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/pps/Credential;->getCheckAaaServerCertStatus()Z

    move-result v2

    if-eqz v2, :cond_1a3

    .line 625
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v2, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setOcsp(I)V

    .line 627
    :cond_1a3
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isAutojoinEnabled()Z

    move-result v2

    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    .line 628
    iget-boolean v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsShared:Z

    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    .line 629
    iget-boolean v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsFromSuggestion:Z

    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    .line 630
    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    .line 631
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mPackageName:Ljava/lang/String;

    iput-object v2, v0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 632
    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCreatorUid:I

    iput v2, v0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    .line 633
    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCreatorUserId:I

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiConfiguration;->setCreatorUserId(I)V

    .line 634
    iget-boolean v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsTrusted:Z

    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    .line 635
    iget-boolean v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsRestricted:Z

    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    .line 636
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->isMacRandomizationEnabled()Z

    move-result v2

    if-eqz v2, :cond_1de

    .line 637
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->isNonPersistentMacRandomizationEnabled()Z

    move-result v2

    if-eqz v2, :cond_1db

    .line 638
    iput v1, v0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    goto :goto_1e0

    .line 640
    :cond_1db
    iput v5, v0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    goto :goto_1e0

    .line 643
    :cond_1de
    iput v4, v0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 645
    :goto_1e0
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getMeteredOverride()I

    move-result v1

    iput v1, v0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    .line 646
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConnectChoice:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setConnectChoice(Ljava/lang/String;)V

    .line 647
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    iget p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConnectChoiceRssi:I

    invoke-virtual {v1, p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setConnectChoiceRssi(I)V

    return-object v0
.end method

.method public hashCode()I
    .registers 5

    .line 745
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mProviderId:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCaCertificateAliases:Ljava/util/List;

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClientPrivateKeyAndCertificateAlias:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRemediationCaCertificateAlias:Ljava/lang/String;

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public installCertsAndKeys()Z
    .registers 9

    .line 339
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential;->getCaCertificates()[Ljava/security/cert/X509Certificate;

    move-result-object v0

    .line 340
    const-string v1, "HS2_"

    const-string v2, "PasspointProvider"

    const/4 v3, 0x0

    if-eqz v0, :cond_4f

    .line 341
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCaCertificateAliases:Ljava/util/List;

    move v4, v3

    .line 342
    :goto_19
    array-length v5, v0

    if-ge v4, v5, :cond_4f

    .line 343
    iget-wide v5, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mProviderId:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v1, v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%s%s_%d"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 344
    iget-object v6, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    aget-object v7, v0, v4

    invoke-virtual {v6, v5, v7}, Lcom/android/server/wifi/WifiKeyStore;->putCaCertInKeyStore(Ljava/lang/String;Ljava/security/cert/Certificate;)Z

    move-result v6

    if-nez v6, :cond_47

    .line 345
    const-string v0, "Failed to install CA Certificate "

    invoke-virtual {v0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->uninstallCertsAndKeys()V

    return v3

    .line 349
    :cond_47
    iget-object v6, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCaCertificateAliases:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    .line 355
    :cond_4f
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential;->getClientPrivateKey()Ljava/security/PrivateKey;

    move-result-object v0

    const/4 v4, 0x1

    if-eqz v0, :cond_ca

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 356
    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential;->getClientCertificateChain()[Ljava/security/cert/X509Certificate;

    move-result-object v0

    if-eqz v0, :cond_ca

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 357
    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential;->getCertCredential()Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;

    move-result-object v0

    if-eqz v0, :cond_ca

    .line 358
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v5, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mProviderId:J

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 359
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/Credential;->getClientPrivateKey()Ljava/security/PrivateKey;

    move-result-object v1

    .line 360
    iget-object v5, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 361
    invoke-virtual {v5}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/wifi/hotspot2/pps/Credential;->getClientCertificateChain()[Ljava/security/cert/X509Certificate;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 362
    invoke-virtual {v6}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/wifi/hotspot2/pps/Credential;->getCertCredential()Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;->getCertSha256Fingerprint()[B

    move-result-object v6

    .line 360
    invoke-static {v5, v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getClientCertificate([Ljava/security/cert/X509Certificate;[B)Ljava/security/cert/X509Certificate;

    move-result-object v5

    if-nez v5, :cond_b3

    .line 364
    const-string v0, "Failed to locate client certificate"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->uninstallCertsAndKeys()V

    return v3

    .line 368
    :cond_b3
    iget-object v6, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    new-array v7, v4, [Ljava/security/cert/Certificate;

    aput-object v5, v7, v3

    invoke-virtual {v6, v0, v1, v7}, Lcom/android/server/wifi/WifiKeyStore;->putUserPrivKeyAndCertsInKeyStore(Ljava/lang/String;Ljava/security/Key;[Ljava/security/cert/Certificate;)Z

    move-result v1

    if-nez v1, :cond_c8

    .line 370
    const-string v0, "Failed to install client private key or certificate"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->uninstallCertsAndKeys()V

    return v3

    .line 374
    :cond_c8
    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClientPrivateKeyAndCertificateAlias:Ljava/lang/String;

    .line 377
    :cond_ca
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object v0

    if-eqz v0, :cond_10a

    .line 378
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getCaCertificate()Ljava/security/cert/X509Certificate;

    move-result-object v0

    if-nez v0, :cond_e7

    .line 380
    const-string v0, "Failed to locate CA certificate for remediation"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->uninstallCertsAndKeys()V

    return v3

    .line 384
    :cond_e7
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "HS2_REMEDIATION_"

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v5, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mProviderId:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 385
    iget-object v5, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    invoke-virtual {v5, v1, v0}, Lcom/android/server/wifi/WifiKeyStore;->putCaCertInKeyStore(Ljava/lang/String;Ljava/security/cert/Certificate;)Z

    move-result v0

    if-nez v0, :cond_108

    .line 386
    const-string v0, "Failed to install CA certificate for remediation"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 387
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->uninstallCertsAndKeys()V

    return v3

    .line 390
    :cond_108
    iput-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRemediationCaCertificateAlias:Ljava/lang/String;

    .line 394
    :cond_10a
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential;->setCaCertificates([Ljava/security/cert/X509Certificate;)V

    .line 395
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential;->setClientPrivateKey(Ljava/security/PrivateKey;)V

    .line 396
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential;->setClientCertificateChain([Ljava/security/cert/X509Certificate;)V

    .line 397
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object v0

    if-eqz v0, :cond_137

    .line 398
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->setCaCertificate(Ljava/security/cert/X509Certificate;)V

    :cond_137
    return v4
.end method

.method public isAutojoinEnabled()Z
    .registers 1

    .line 298
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->isAutojoinEnabled()Z

    move-result p0

    return p0
.end method

.method public isFromSuggestion()Z
    .registers 1

    .line 283
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsFromSuggestion:Z

    return p0
.end method

.method public isRestricted()Z
    .registers 1

    .line 230
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsRestricted:Z

    return p0
.end method

.method public isTrusted()Z
    .registers 1

    .line 211
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsTrusted:Z

    return p0
.end method

.method public match(Ljava/util/Map;Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/hotspot2/PasspointMatch;
    .registers 9

    .line 470
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->sweepMatchedRcoiMap()V

    .line 471
    invoke-direct {p0, p3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isProviderBlocked(Landroid/net/wifi/ScanResult;)Z

    move-result v0

    const-string v1, "PasspointProvider"

    if-eqz v0, :cond_2e

    .line 472
    iget-boolean p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_2b

    .line 473
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Provider "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getServiceFriendlyName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " is blocked because reauthentication delay duration is still in progess"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 477
    :cond_2b
    sget-object p0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->None:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    return-object p0

    .line 482
    :cond_2e
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential;->getSimCredential()Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object v0

    if-eqz v0, :cond_74

    .line 483
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getMatchingSimImsi()Ljava/lang/String;

    move-result-object v0

    .line 484
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_75

    .line 485
    iget-boolean p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_71

    .line 486
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "No SIM card with IMSI "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 487
    invoke-virtual {p0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/hotspot2/pps/Credential;->getSimCredential()Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->getImsi()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " is installed, final match: "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->None:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 486
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    :cond_71
    sget-object p0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->None:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    return-object p0

    :cond_74
    const/4 v0, 0x0

    .line 496
    :cond_75
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->matchFqdnAndRcoi(Ljava/util/Map;Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;Ljava/lang/String;Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/hotspot2/PasspointMatch;

    move-result-object p2

    .line 500
    sget-object p3, Lcom/android/server/wifi/hotspot2/PasspointMatch;->None:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    if-ne p2, p3, :cond_a9

    sget-object v2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQP3GPPNetwork:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    .line 501
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;

    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mImsiParameter:Lcom/android/server/wifi/IMSIParameter;

    .line 500
    invoke-static {v3, v4, v0}, Lcom/android/server/wifi/hotspot2/ANQPMatcher;->matchThreeGPPNetwork(Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;Lcom/android/server/wifi/IMSIParameter;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a9

    .line 503
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_a6

    .line 504
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Final RoamingProvider match with "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 505
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 504
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    :cond_a6
    sget-object p0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->RoamingProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    return-object p0

    .line 511
    :cond_a9
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPNAIRealm:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    .line 512
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 513
    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential;->getRealm()Ljava/lang/String;

    move-result-object v0

    .line 511
    invoke-static {p1, v0}, Lcom/android/server/wifi/hotspot2/ANQPMatcher;->matchNAIRealm(Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;Ljava/lang/String;)Z

    move-result p1

    .line 523
    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mVerboseLoggingEnabled:Z

    if-nez p1, :cond_d7

    if-eqz v0, :cond_d6

    .line 518
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "No NAI realm match, final match: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d6
    return-object p2

    :cond_d7
    if-eqz v0, :cond_f4

    .line 524
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "NAI realm match with "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential;->getRealm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f4
    if-ne p2, p3, :cond_f8

    .line 530
    sget-object p2, Lcom/android/server/wifi/hotspot2/PasspointMatch;->RoamingProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    .line 533
    :cond_f8
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_10d

    .line 534
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Final match: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10d
    return-object p2
.end method

.method public setAnonymousIdentity(Ljava/lang/String;)V
    .registers 2

    .line 237
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mAnonymousIdentity:Ljava/lang/String;

    return-void
.end method

.method public setAutojoinEnabled(Z)Z
    .registers 3

    .line 292
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->isAutojoinEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    .line 293
    :goto_b
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p0, p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setAutojoinEnabled(Z)V

    return v0
.end method

.method public setHasEverConnected(Z)V
    .registers 2

    .line 279
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mHasEverConnected:Z

    return-void
.end method

.method public setMacRandomizationEnabled(Z)Z
    .registers 3

    .line 307
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->isMacRandomizationEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    .line 308
    :goto_b
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p0, p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setMacRandomizationEnabled(Z)V

    return v0
.end method

.method public setMeteredOverride(I)Z
    .registers 3

    .line 325
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getMeteredOverride()I

    move-result v0

    if-eq v0, p1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    .line 326
    :goto_b
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p0, p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setMeteredOverride(I)V

    return v0
.end method

.method public setMostRecentSsid(Ljava/lang/String;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    .line 1249
    :cond_3
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mMostRecentSsid:Ljava/lang/String;

    return-void
.end method

.method public setRestricted(Z)V
    .registers 3

    .line 219
    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsFromSuggestion:Z

    if-nez v0, :cond_c

    .line 220
    const-string p0, "PasspointProvider"

    const-string p1, "setRestricted can only be called for suggestion passpoint network"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 223
    :cond_c
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsRestricted:Z

    return-void
.end method

.method public setTrusted(Z)V
    .registers 3

    .line 200
    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsFromSuggestion:Z

    if-nez v0, :cond_c

    .line 201
    const-string p0, "PasspointProvider"

    const-string p1, "setTrusted can only be called for suggestion passpoint network"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 204
    :cond_c
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsTrusted:Z

    return-void
.end method

.method public setUserConnectChoice(Ljava/lang/String;I)V
    .registers 3

    .line 1232
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConnectChoice:Ljava/lang/String;

    .line 1233
    iput p2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConnectChoiceRssi:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    .line 751
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ProviderId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 752
    iget-wide v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mProviderId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\nCreatorUID: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 753
    iget v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCreatorUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\nBest guess Carrier ID: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 754
    iget v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mBestGuessCarrierId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\nEver connected: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 755
    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mHasEverConnected:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\nShared: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 756
    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsShared:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\nSuggestion: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 757
    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsFromSuggestion:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\nTrusted: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 758
    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsTrusted:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\nRestricted: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 759
    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mIsRestricted:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\nUserConnectChoice: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 760
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConnectChoice:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 761
    iget-wide v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mReauthDelay:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_b8

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mReauthDelay:J

    cmp-long v2, v2, v4

    if-gez v2, :cond_b8

    .line 762
    const-string v2, "Reauth delay remaining (seconds): "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mReauthDelay:J

    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClock:Lcom/android/server/wifi/Clock;

    .line 763
    invoke-virtual {v4}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 764
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 765
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mBlockedBssids:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9a

    .line 766
    const-string v2, "ESS is blocked\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_bd

    .line 768
    :cond_9a
    const-string v2, "List of blocked BSSIDs:\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 769
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mBlockedBssids:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_a5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_bd

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 770
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a5

    .line 774
    :cond_b8
    const-string v2, "Provider is not blocked\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 777
    :cond_bd
    :goto_bd
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mPackageName:Ljava/lang/String;

    if-eqz v2, :cond_ce

    .line 778
    const-string v2, "PackageName: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 780
    :cond_ce
    const-string v1, "Configuration Begin ---\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 781
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 782
    const-string v1, "Configuration End ---\nWifiConfiguration Begin ---\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 784
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getWifiConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 785
    const-string p0, "WifiConfiguration End ---\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 786
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public tryUpdateCarrierId()Z
    .registers 2

    .line 435
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mConfig:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->tryUpdateCarrierIdForPasspoint(Landroid/net/wifi/hotspot2/PasspointConfiguration;)Z

    move-result p0

    return p0
.end method

.method public uninstallCertsAndKeys()V
    .registers 7

    .line 407
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCaCertificateAliases:Ljava/util/List;

    const/4 v1, 0x0

    const-string v2, "Failed to remove entry: "

    const-string v3, "PasspointProvider"

    if-eqz v0, :cond_33

    .line 408
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 409
    iget-object v5, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    invoke-virtual {v5, v4}, Lcom/android/server/wifi/WifiKeyStore;->removeEntryFromKeyStore(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_d

    .line 410
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d

    .line 413
    :cond_31
    iput-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mCaCertificateAliases:Ljava/util/List;

    .line 415
    :cond_33
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClientPrivateKeyAndCertificateAlias:Ljava/lang/String;

    if-eqz v0, :cond_52

    .line 416
    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    invoke-virtual {v4, v0}, Lcom/android/server/wifi/WifiKeyStore;->removeEntryFromKeyStore(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_50

    .line 417
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClientPrivateKeyAndCertificateAlias:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    :cond_50
    iput-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClientPrivateKeyAndCertificateAlias:Ljava/lang/String;

    .line 421
    :cond_52
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRemediationCaCertificateAlias:Ljava/lang/String;

    if-eqz v0, :cond_71

    .line 422
    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    invoke-virtual {v4, v0}, Lcom/android/server/wifi/WifiKeyStore;->removeEntryFromKeyStore(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6f

    .line 423
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRemediationCaCertificateAlias:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 425
    :cond_6f
    iput-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mRemediationCaCertificateAlias:Ljava/lang/String;

    :cond_71
    return-void
.end method

.method public updateMostRecentConnectionTime()V
    .registers 3

    .line 1258
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;->mMostRecentConnectionTime:J

    return-void
.end method
