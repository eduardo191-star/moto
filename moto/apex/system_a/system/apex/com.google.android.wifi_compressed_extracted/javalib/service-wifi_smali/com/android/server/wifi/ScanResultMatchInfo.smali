.class public Lcom/android/server/wifi/ScanResultMatchInfo;
.super Ljava/lang/Object;
.source "ScanResultMatchInfo.java"


# instance fields
.field private mFromScanResult:Z

.field public networkSsid:Ljava/lang/String;

.field public securityParamsList:Ljava/util/List;


# direct methods
.method public static synthetic $r8$lambda$j-e1DLWblh-_jimY8Jsr8yab4Ok(Ljava/lang/StringBuffer;Landroid/net/wifi/SecurityParams;)V
    .registers 2

    .line 244
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->mFromScanResult:Z

    return-void
.end method

.method private static findBestMatchingSecurityParams(Ljava/util/List;Ljava/util/List;)Landroid/net/wifi/SecurityParams;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    if-nez p1, :cond_7

    return-object v0

    .line 117
    :cond_7
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_d
    if-ltz v1, :cond_41

    .line 118
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/SecurityParams;

    .line 119
    invoke-static {v2}, Lcom/android/server/wifi/WifiConfigurationUtil;->isSecurityParamsValid(Landroid/net/wifi/SecurityParams;)Z

    move-result v3

    if-eqz v3, :cond_3e

    .line 120
    invoke-static {v2}, Lcom/android/server/wifi/ScanResultMatchInfo;->isAutoUpgradeSecurityParamsAllowed(Landroid/net/wifi/SecurityParams;)Z

    move-result v3

    if-nez v3, :cond_22

    goto :goto_3e

    .line 123
    :cond_22
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_26
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/SecurityParams;

    .line 124
    invoke-virtual {v4}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v4

    if-nez v4, :cond_3d

    goto :goto_26

    :cond_3d
    return-object v2

    :cond_3e
    :goto_3e
    add-int/lit8 v1, v1, -0x1

    goto :goto_d

    :cond_41
    return-object v0
.end method

.method public static fromScanResult(Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/ScanResultMatchInfo;
    .registers 5

    .line 62
    new-instance v0, Lcom/android/server/wifi/ScanResultMatchInfo;

    invoke-direct {v0}, Lcom/android/server/wifi/ScanResultMatchInfo;-><init>()V

    .line 63
    invoke-virtual {p0}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v1

    if-eqz v1, :cond_12

    .line 65
    invoke-virtual {v1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    goto :goto_27

    .line 67
    :cond_12
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    .line 70
    :goto_27
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->generateSecurityParamsListFromScanResult(Landroid/net/wifi/ScanResult;)Ljava/util/List;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    const/4 p0, 0x1

    .line 71
    iput-boolean p0, v0, Lcom/android/server/wifi/ScanResultMatchInfo;->mFromScanResult:Z

    return-object v0
.end method

.method public static fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;
    .registers 3

    .line 52
    new-instance v0, Lcom/android/server/wifi/ScanResultMatchInfo;

    invoke-direct {v0}, Lcom/android/server/wifi/ScanResultMatchInfo;-><init>()V

    .line 53
    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iput-object v1, v0, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    .line 54
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    return-object v0
.end method

.method public static getBestMatchingSecurityParams(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)Landroid/net/wifi/SecurityParams;
    .registers 2

    if-eqz p0, :cond_e

    if-nez p1, :cond_5

    goto :goto_e

    .line 155
    :cond_5
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object p0

    .line 154
    invoke-static {p0, p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->findBestMatchingSecurityParams(Ljava/util/List;Ljava/util/List;)Landroid/net/wifi/SecurityParams;

    move-result-object p0

    return-object p0

    :cond_e
    :goto_e
    const/4 p0, 0x0

    return-object p0
.end method

.method private static isAutoUpgradeSecurityParamsAllowed(Landroid/net/wifi/SecurityParams;)Z
    .registers 5

    .line 83
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiGlobals()Lcom/android/server/wifi/WifiGlobals;

    move-result-object v0

    .line 88
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1d

    .line 89
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->isAddedByAutoUpgrade()Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 90
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeUpgradeEnabled()Z

    move-result v1

    if-nez v1, :cond_1d

    return v3

    .line 93
    :cond_1d
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_31

    .line 94
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->isAddedByAutoUpgrade()Z

    move-result p0

    if-eqz p0, :cond_31

    .line 95
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isOweUpgradeEnabled()Z

    move-result p0

    if-nez p0, :cond_31

    return v3

    :cond_31
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 195
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/ScanResultMatchInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 198
    :cond_a
    check-cast p1, Lcom/android/server/wifi/ScanResultMatchInfo;

    .line 199
    iget-boolean v1, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->mFromScanResult:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/ScanResultMatchInfo;->mFromScanResult:Z

    if-ne v1, v3, :cond_28

    .line 200
    iget-object v1, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    iget-object p0, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    .line 201
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_27

    return v0

    :cond_27
    return v2

    .line 203
    :cond_28
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->matchForNetworkSelection(Lcom/android/server/wifi/ScanResultMatchInfo;)Landroid/net/wifi/SecurityParams;

    move-result-object p0

    if-eqz p0, :cond_2f

    return v0

    :cond_2f
    return v2
.end method

.method public getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;
    .registers 2

    .line 160
    iget-object v0, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/SecurityParams;

    return-object p0
.end method

.method public getFirstAvailableSecurityParams()Landroid/net/wifi/SecurityParams;
    .registers 2

    .line 164
    iget-object p0, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda12;-><init>()V

    .line 165
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 166
    invoke-interface {p0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p0

    const/4 v0, 0x0

    .line 167
    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/SecurityParams;

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 234
    iget-object p0, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public matchForNetworkSelection(Lcom/android/server/wifi/ScanResultMatchInfo;)Landroid/net/wifi/SecurityParams;
    .registers 4

    .line 213
    iget-object v0, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    iget-object v1, p1, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    .line 214
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    if-nez v0, :cond_11

    return-object v1

    .line 215
    :cond_11
    iget-object p1, p1, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    if-nez p1, :cond_16

    return-object v1

    .line 217
    :cond_16
    iget-boolean p0, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->mFromScanResult:Z

    if-eqz p0, :cond_1c

    move-object v1, p1

    goto :goto_1d

    :cond_1c
    move-object v1, v0

    :goto_1d
    if-eqz p0, :cond_20

    goto :goto_21

    :cond_20
    move-object v0, p1

    .line 222
    :goto_21
    invoke-static {v1, v0}, Lcom/android/server/wifi/ScanResultMatchInfo;->findBestMatchingSecurityParams(Ljava/util/List;Ljava/util/List;)Landroid/net/wifi/SecurityParams;

    move-result-object p0

    return-object p0
.end method

.method public networkTypeEquals(Lcom/android/server/wifi/ScanResultMatchInfo;)Z
    .registers 5

    .line 174
    iget-object v0, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_26

    iget-object v2, p1, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    if-nez v2, :cond_a

    goto :goto_26

    .line 177
    :cond_a
    iget-boolean p0, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->mFromScanResult:Z

    iget-boolean p1, p1, Lcom/android/server/wifi/ScanResultMatchInfo;->mFromScanResult:Z

    if-ne p0, p1, :cond_15

    .line 178
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_15
    if-eqz p0, :cond_19

    move-object p1, v2

    goto :goto_1a

    :cond_19
    move-object p1, v0

    :goto_1a
    if-eqz p0, :cond_1d

    goto :goto_1e

    :cond_1d
    move-object v0, v2

    .line 186
    :goto_1e
    invoke-static {p1, v0}, Lcom/android/server/wifi/ScanResultMatchInfo;->findBestMatchingSecurityParams(Ljava/util/List;Ljava/util/List;)Landroid/net/wifi/SecurityParams;

    move-result-object p0

    if-eqz p0, :cond_26

    const/4 p0, 0x1

    return p0

    :cond_26
    :goto_26
    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 239
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 240
    const-string v1, "ScanResultMatchInfo: SSID: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 241
    const-string v1, ", from scan result: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-boolean v1, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->mFromScanResult:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    .line 242
    const-string v1, ", SecurityParams List:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 243
    iget-object p0, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/server/wifi/ScanResultMatchInfo$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/android/server/wifi/ScanResultMatchInfo$$ExternalSyntheticLambda0;-><init>(Ljava/lang/StringBuffer;)V

    .line 244
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 245
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
