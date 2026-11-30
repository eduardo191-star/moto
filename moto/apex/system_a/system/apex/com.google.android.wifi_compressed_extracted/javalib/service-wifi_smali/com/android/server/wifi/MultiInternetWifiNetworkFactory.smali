.class public Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;
.super Lcom/android/wifi/x/android/net/NetworkFactory;
.source "MultiInternetWifiNetworkFactory.java"


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private mConnectionReqCount:Landroid/util/SparseArray;

.field private final mContext:Landroid/content/Context;

.field private final mFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private final mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

.field private mNetworkRequestStates:Landroid/util/SparseArray;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;


# direct methods
.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/net/NetworkCapabilities;Lcom/android/server/wifi/FrameworkFacade;Landroid/app/AlarmManager;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/MultiInternetManager;Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/wifi/x/android/util/LocalLog;)V
    .registers 11

    .line 118
    const-string v0, "MultiInternetWifiNetworkFactory"

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/wifi/x/android/net/NetworkFactory;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    const/4 p1, 0x0

    .line 53
    iput-boolean p1, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mVerboseLoggingEnabled:Z

    .line 55
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mNetworkRequestStates:Landroid/util/SparseArray;

    .line 57
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mConnectionReqCount:Landroid/util/SparseArray;

    .line 119
    iput-object p2, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mContext:Landroid/content/Context;

    .line 120
    iput-object p4, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 121
    iput-object p5, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mAlarmManager:Landroid/app/AlarmManager;

    .line 122
    iput-object p6, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 123
    iput-object p7, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    .line 124
    iput-object p8, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    .line 125
    iput-object p9, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    const p1, 0x7fffffff

    .line 126
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->setScoreFilter(I)V

    return-void
.end method

.method public static isWifiMultiInternetRequest(Landroid/net/NetworkRequest;Z)Z
    .registers 5

    .line 96
    invoke-virtual {p0}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2f

    .line 97
    invoke-virtual {p0}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    instance-of v0, v0, Landroid/net/wifi/WifiNetworkSpecifier;

    if-nez v0, :cond_10

    goto :goto_2f

    .line 100
    :cond_10
    invoke-virtual {p0}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiNetworkSpecifier;

    const/16 v2, 0xc

    .line 104
    invoke-virtual {p0, v2}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result p0

    if-eqz p0, :cond_2f

    .line 105
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSpecifier;->getBand()I

    move-result p0

    const/4 v2, -0x1

    if-eq p0, v2, :cond_2f

    if-nez p1, :cond_2d

    .line 106
    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isMatchAllNetworkSpecifier(Landroid/net/wifi/WifiNetworkSpecifier;)Z

    move-result p0

    if-eqz p0, :cond_2f

    :cond_2d
    const/4 p0, 0x1

    return p0

    :cond_2f
    :goto_2f
    return v1
.end method

.method private localLog(Ljava/lang/String;)V
    .registers 3

    .line 62
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 63
    iget-boolean p0, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_e

    const-string p0, "MultiInternetWifiNetworkFactory"

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    return-void
.end method


# virtual methods
.method public acceptRequest(Landroid/net/NetworkRequest;)Z
    .registers 7

    .line 142
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v0

    .line 143
    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_19

    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 144
    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSetupWizardPermission(I)Z

    move-result v1

    if-eqz v1, :cond_17

    goto :goto_19

    :cond_17
    move v1, v3

    goto :goto_1a

    :cond_19
    :goto_19
    move v1, v2

    .line 145
    :goto_1a
    iget-object v4, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    invoke-virtual {v4}, Lcom/android/server/wifi/MultiInternetManager;->isStaConcurrencyForMultiInternetEnabled()Z

    move-result v4

    if-eqz v4, :cond_75

    .line 146
    invoke-static {p1, v1}, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->isWifiMultiInternetRequest(Landroid/net/NetworkRequest;Z)Z

    move-result v4

    if-nez v4, :cond_29

    goto :goto_75

    .line 149
    :cond_29
    iget-object v4, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v4, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkStackPermission(I)Z

    move-result v4

    if-nez v4, :cond_3c

    iget-object v4, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 150
    invoke-virtual {v4, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkMainlineNetworkStackPermission(I)Z

    move-result v0

    if-eqz v0, :cond_3a

    goto :goto_3c

    :cond_3a
    move v0, v3

    goto :goto_3d

    :cond_3c
    :goto_3c
    move v0, v2

    :goto_3d
    if-nez v1, :cond_59

    if-nez v0, :cond_59

    .line 156
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Request is from app or service does not have the permission. Rejecting request from "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 157
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 156
    const-string p1, "MultiInternetWifiNetworkFactory"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 160
    :cond_59
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiNetworkSpecifier;

    .line 161
    invoke-virtual {p1}, Landroid/net/wifi/WifiNetworkSpecifier;->getBand()I

    move-result p1

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Accepted network request with specifier for band "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->localLog(Ljava/lang/String;)V

    return v2

    :cond_75
    :goto_75
    return v3
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 9

    .line 235
    invoke-super {p0, p1, p2, p3}, Lcom/android/wifi/x/android/net/NetworkFactory;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 236
    const-string v0, "Dump of MultiInternetWifiNetworkFactory"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 237
    :goto_9
    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mConnectionReqCount:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_7b

    .line 238
    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mConnectionReqCount:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    .line 239
    iget-object v2, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mNetworkRequestStates:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory$NetworkRequestState;

    .line 240
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "    Band "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " Req count "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mConnectionReqCount:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " isFromSetting "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, v2, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory$NetworkRequestState;->isFromSetting:Z

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isFromForegroundApp "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, v2, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory$NetworkRequestState;->isFromForegroundApp:Z

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isFromForegroundAppOrService "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, v2, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory$NetworkRequestState;->isFromForegroundAppOrService:Z

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " Uid "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory$NetworkRequestState;->networkRequest:Landroid/net/NetworkRequest;

    .line 244
    invoke-virtual {v1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " PackageName "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory$NetworkRequestState;->networkRequest:Landroid/net/NetworkRequest;

    .line 245
    invoke-virtual {v1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 240
    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 247
    :cond_7b
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/MultiInternetManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 133
    iput-boolean p1, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method protected needNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 18

    move-object/from16 v0, p0

    .line 169
    iget-object v1, v0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 170
    invoke-virtual/range {p1 .. p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v2

    .line 169
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v6

    .line 171
    iget-object v1, v0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/MultiInternetManager;->isStaConcurrencyForMultiInternetEnabled()Z

    move-result v1

    if-eqz v1, :cond_e7

    move-object/from16 v4, p1

    .line 172
    invoke-static {v4, v6}, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->isWifiMultiInternetRequest(Landroid/net/NetworkRequest;Z)Z

    move-result v1

    if-nez v1, :cond_1e

    goto/16 :goto_e7

    .line 175
    :cond_1e
    invoke-virtual {v4}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiNetworkSpecifier;

    .line 176
    invoke-virtual {v1}, Landroid/net/wifi/WifiNetworkSpecifier;->getBand()I

    move-result v2

    .line 177
    iget-object v3, v0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v5, v0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mContext:Landroid/content/Context;

    .line 178
    invoke-virtual {v4}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v7

    .line 177
    invoke-virtual {v3, v5, v7}, Lcom/android/server/wifi/FrameworkFacade;->isRequestFromForegroundApp(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    .line 179
    iget-object v3, v0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v5, v0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mContext:Landroid/content/Context;

    .line 181
    invoke-virtual {v4}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v8

    .line 180
    invoke-virtual {v3, v5, v8}, Lcom/android/server/wifi/FrameworkFacade;->isRequestFromForegroundAppOrService(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v8

    .line 182
    new-instance v3, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory$NetworkRequestState;

    new-instance v5, Landroid/net/wifi/WifiNetworkSpecifier;

    iget-object v10, v1, Landroid/net/wifi/WifiNetworkSpecifier;->ssidPatternMatcher:Landroid/os/PatternMatcher;

    iget-object v11, v1, Landroid/net/wifi/WifiNetworkSpecifier;->bssidPatternMatcher:Landroid/util/Pair;

    .line 184
    invoke-virtual {v1}, Landroid/net/wifi/WifiNetworkSpecifier;->getBand()I

    move-result v12

    iget-object v13, v1, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 185
    invoke-virtual {v1}, Landroid/net/wifi/WifiNetworkSpecifier;->getPreferredChannelFrequenciesMhz()[I

    move-result-object v14

    .line 186
    invoke-virtual {v1}, Landroid/net/wifi/WifiNetworkSpecifier;->isPreferSecondarySta()Z

    move-result v15

    move-object v9, v5

    invoke-direct/range {v9 .. v15}, Landroid/net/wifi/WifiNetworkSpecifier;-><init>(Landroid/os/PatternMatcher;Landroid/util/Pair;ILandroid/net/wifi/WifiConfiguration;[IZ)V

    invoke-direct/range {v3 .. v8}, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory$NetworkRequestState;-><init>(Landroid/net/NetworkRequest;Landroid/net/wifi/WifiNetworkSpecifier;ZZZ)V

    .line 190
    iget-object v4, v0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mNetworkRequestStates:Landroid/util/SparseArray;

    invoke-virtual {v4, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 194
    new-instance v3, Landroid/os/WorkSource;

    invoke-virtual/range {p1 .. p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v4

    invoke-direct {v3, v4}, Landroid/os/WorkSource;-><init>(I)V

    .line 196
    iget-object v3, v0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mConnectionReqCount:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->contains(I)Z

    move-result v3

    if-eqz v3, :cond_80

    .line 197
    iget-object v3, v0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mConnectionReqCount:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_81

    :cond_80
    const/4 v3, 0x0

    :goto_81
    if-eqz v3, :cond_85

    if-eqz v6, :cond_dc

    .line 200
    :cond_85
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Need network : Uid "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " PackageName "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    invoke-virtual/range {p1 .. p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " for band "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " is rom Setting "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " ForegroundApp "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " ForegroundAppOrService "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 200
    invoke-direct {v0, v4}, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->localLog(Ljava/lang/String;)V

    .line 204
    iget-object v4, v0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    iget-object v1, v1, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    new-instance v5, Landroid/os/WorkSource;

    .line 206
    invoke-virtual/range {p1 .. p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v6

    .line 207
    invoke-virtual/range {p1 .. p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Landroid/os/WorkSource;-><init>(ILjava/lang/String;)V

    .line 204
    invoke-virtual {v4, v2, v1, v5}, Lcom/android/server/wifi/MultiInternetManager;->setMultiInternetConnectionWorksource(ILjava/lang/String;Landroid/os/WorkSource;)V

    .line 209
    :cond_dc
    iget-object v0, v0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mConnectionReqCount:Landroid/util/SparseArray;

    add-int/lit8 v3, v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_e7
    :goto_e7
    return-void
.end method

.method protected releaseNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 6

    .line 214
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 215
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v1

    .line 214
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    .line 216
    invoke-static {p1, v0}, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->isWifiMultiInternetRequest(Landroid/net/NetworkRequest;Z)Z

    move-result v0

    if-nez v0, :cond_11

    return-void

    .line 219
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "releaseNetworkFor "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->localLog(Ljava/lang/String;)V

    .line 220
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiNetworkSpecifier;

    invoke-virtual {p1}, Landroid/net/wifi/WifiNetworkSpecifier;->getBand()I

    move-result p1

    .line 221
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mConnectionReqCount:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 222
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mConnectionReqCount:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_42

    :cond_41
    const/4 v0, 0x0

    :goto_42
    if-nez v0, :cond_4c

    .line 224
    const-string p0, "MultiInternetWifiNetworkFactory"

    const-string p1, "No valid network request to release"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4c
    const/4 v1, 0x1

    if-ne v0, v1, :cond_55

    .line 228
    iget-object v2, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    const/4 v3, 0x0

    invoke-virtual {v2, p1, v3, v3}, Lcom/android/server/wifi/MultiInternetManager;->setMultiInternetConnectionWorksource(ILjava/lang/String;Landroid/os/WorkSource;)V

    .line 230
    :cond_55
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->mConnectionReqCount:Landroid/util/SparseArray;

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
