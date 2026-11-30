.class public Lcom/android/server/wifi/aware/WifiAwareNativeApi;
.super Ljava/lang/Object;
.source "WifiAwareNativeApi.java"

# interfaces
.implements Lcom/android/server/wifi/aware/WifiAwareShellCommand$DelegatedShellCommand;


# static fields
.field public static final SDEA_HEADER:[B


# instance fields
.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mExternalSetParams:Ljava/util/Map;

.field private final mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

.field private final mSettableParameters:Ljava/util/Map;

.field private final mSettablePowerParameters:Ljava/util/Map;

.field private mTransactionIds:Landroid/util/SparseIntArray;

.field private mVdbg:Z

.field private mVerboseLoggingEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 55
    const-string v0, "50-6F-9A-02"

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->byteArrayFromString(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->SDEA_HEADER:[B

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/aware/WifiAwareNativeManager;Landroid/net/wifi/WifiContext;)V
    .registers 4

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVdbg:Z

    .line 50
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    .line 132
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    .line 133
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettableParameters:Ljava/util/Map;

    .line 134
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mExternalSetParams:Ljava/util/Map;

    .line 58
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    .line 59
    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mContext:Landroid/net/wifi/WifiContext;

    .line 60
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->onReset()V

    return-void
.end method

.method private static byteArrayFromString(Ljava/lang/String;)[B
    .registers 5

    .line 1001
    const-string v0, "-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 1002
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 1003
    :goto_a
    array-length v2, p0

    if-ge v1, v2, :cond_1f

    .line 1004
    aget-object v2, p0, v1

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-byte v2, v2

    .line 1005
    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_1f
    return-object v0
.end method

.method private getPowerParameters(ZZ)Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;
    .registers 4

    .line 973
    new-instance v0, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;

    invoke-direct {v0}, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;-><init>()V

    if-eqz p2, :cond_a

    .line 976
    const-string p1, "idle"

    goto :goto_11

    :cond_a
    if-nez p1, :cond_f

    .line 978
    const-string p1, "inactive"

    goto :goto_11

    .line 977
    :cond_f
    const-string p1, "default"

    .line 981
    :goto_11
    const-string p2, "dw_24ghz"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->getSettablePowerParameters(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    iput p2, v0, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryWindow24Ghz:I

    .line 982
    const-string p2, "dw_5ghz"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->getSettablePowerParameters(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    iput p2, v0, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryWindow5Ghz:I

    .line 983
    const-string p2, "dw_6ghz"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->getSettablePowerParameters(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    iput p2, v0, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryWindow6Ghz:I

    .line 984
    const-string p2, "disc_beacon_interval_ms"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->getSettablePowerParameters(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    iput p2, v0, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryBeaconIntervalMs:I

    .line 986
    const-string p2, "num_ss_in_discovery"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->getSettablePowerParameters(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    iput p2, v0, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->numberOfSpatialStreamsInDiscovery:I

    .line 988
    const-string p2, "enable_dw_early_term"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->getSettablePowerParameters(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_43

    const/4 p0, 0x1

    goto :goto_44

    :cond_43
    const/4 p0, 0x0

    :goto_44
    iput-boolean p0, v0, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->enableDiscoveryWindowEarlyTermination:Z

    return-object v0
.end method

.method private getSettablePowerParameters(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    .line 994
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mExternalSetParams:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 995
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mExternalSetParams:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 997
    :cond_15
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private isSdeaHeaderNeeded()Z
    .registers 2

    .line 1011
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f020019

    .line 1012
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method private recordTransactionId(I)V
    .registers 5

    .line 73
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVdbg:Z

    if-nez v0, :cond_5

    goto :goto_7

    :cond_5
    if-nez p1, :cond_8

    :goto_7
    return-void

    .line 79
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mTransactionIds:Landroid/util/SparseIntArray;

    if-nez v0, :cond_13

    .line 80
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mTransactionIds:Landroid/util/SparseIntArray;

    .line 82
    :cond_13
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mTransactionIds:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    if-eqz v0, :cond_2e

    .line 84
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Repeated transaction ID == "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WifiAwareNativeApi"

    invoke-static {v2, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    :cond_2e
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mTransactionIds:Landroid/util/SparseIntArray;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseIntArray;->append(II)V

    return-void
.end method


# virtual methods
.method public createAwareNetworkInterface(SLjava/lang/String;)Z
    .registers 5

    .line 589
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "createAwareNetworkInterface: transactionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", interfaceName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareNativeApi"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 592
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getSupplicantNanIface()Lcom/android/server/wifi/aware/AwareIfaceAidlSupplicantImpl;

    .line 597
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    if-nez p0, :cond_32

    .line 599
    const-string p0, "createAwareNetworkInterface: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 602
    :cond_32
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->createAwareNetworkInterface(SLjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public deleteAwareNetworkInterface(SLjava/lang/String;)Z
    .registers 5

    .line 613
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "deleteAwareNetworkInterface: transactionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", interfaceName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareNativeApi"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 615
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 616
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getSupplicantNanIface()Lcom/android/server/wifi/aware/AwareIfaceAidlSupplicantImpl;

    .line 621
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    if-nez p0, :cond_32

    .line 623
    const-string p0, "deleteAwareNetworkInterface: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 626
    :cond_32
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->deleteAwareNetworkInterface(SLjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public disable(S)Z
    .registers 4

    .line 400
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeApi"

    if-eqz v0, :cond_b

    const-string v0, "disable"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    :cond_b
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 402
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getSupplicantNanIface()Lcom/android/server/wifi/aware/AwareIfaceAidlSupplicantImpl;

    .line 406
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    if-nez p0, :cond_22

    .line 408
    const-string p0, "disable: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 411
    :cond_22
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface;->disable(S)Z

    move-result p0

    return p0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 1019
    const-string v0, "WifiAwareNativeApi:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1020
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mSettableParameters: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettableParameters:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1021
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mExternalSetParams"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mExternalSetParams:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1022
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public enableAndConfigure(SLandroid/net/wifi/aware/ConfigRequest;ZZZZZZII)Z
    .registers 15

    .line 366
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enableAndConfigure: transactionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", configRequest="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", notifyIdentityChange="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", initialConfiguration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isInteractive="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isIdle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isRangingEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isInstantCommunicationEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", instantModeChannel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", clusterId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareNativeApi"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 375
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getSupplicantNanIface()Lcom/android/server/wifi/aware/AwareIfaceAidlSupplicantImpl;

    .line 380
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object v0

    if-nez v0, :cond_72

    .line 382
    const-string p0, "enableAndConfigure: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 385
    :cond_72
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mExternalSetParams:Ljava/util/Map;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettableParameters:Ljava/util/Map;

    .line 389
    const-string v3, "mac_random_interval_sec"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 388
    invoke-interface {v1, v3, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 390
    invoke-direct {p0, p5, p6}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->getPowerParameters(ZZ)Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;

    move-result-object p0

    move p5, p7

    move p6, p8

    move p7, p9

    move p8, p10

    move p9, v1

    move-object p10, p0

    move-object p0, v0

    .line 385
    invoke-virtual/range {p0 .. p10}, Lcom/android/server/wifi/hal/WifiNanIface;->enableAndConfigure(SLandroid/net/wifi/aware/ConfigRequest;ZZZZIIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Z

    move-result p0

    return p0
.end method

.method public enableVerboseLogging(ZZ)V
    .registers 3

    .line 68
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    .line 69
    iput-boolean p2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVdbg:Z

    return-void
.end method

.method public endDataPath(SI)Z
    .registers 6

    .line 737
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeApi"

    if-eqz v0, :cond_1f

    .line 738
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "endDataPath: transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", ndpId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 740
    :cond_1f
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 742
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    if-nez p0, :cond_31

    .line 744
    const-string p0, "endDataPath: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 747
    :cond_31
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->endDataPath(SI)Z

    move-result p0

    return p0
.end method

.method public endPairing(SI)Z
    .registers 6

    .line 758
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeApi"

    if-eqz v0, :cond_1f

    .line 759
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "endPairing: transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", ndpId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 761
    :cond_1f
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 763
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    if-nez p0, :cond_31

    .line 765
    const-string p0, "endDataPath: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 768
    :cond_31
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->endPairing(SI)Z

    move-result p0

    return p0
.end method

.method public getCapabilities(S)Z
    .registers 5

    .line 333
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeApi"

    if-eqz v0, :cond_17

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "getCapabilities: transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 335
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getSupplicantNanIface()Lcom/android/server/wifi/aware/AwareIfaceAidlSupplicantImpl;

    .line 339
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    if-nez p0, :cond_2e

    .line 341
    const-string p0, "getCapabilities: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 344
    :cond_2e
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface;->getCapabilities(S)Z

    move-result p0

    return p0
.end method

.method public initiateBootstrapping(SI[BI[BBZ[B)Z
    .registers 22

    .line 869
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeApi"

    if-eqz v0, :cond_3a

    .line 870
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "initiateBootstrapping: transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", peerId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", method="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v7, p4

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", peer="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 872
    invoke-static/range {p3 .. p3}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 870
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3c

    :cond_3a
    move/from16 v7, p4

    .line 874
    :goto_3c
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 876
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object v3

    const/4 v0, 0x0

    if-nez v3, :cond_4e

    .line 878
    const-string p0, "initiateBootstrapping: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 883
    :cond_4e
    :try_start_4e
    invoke-static/range {p3 .. p3}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v6

    .line 885
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->isSdeaHeaderNeeded()Z

    move-result p0

    if-eqz p0, :cond_66

    sget-object p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->SDEA_HEADER:[B

    :goto_5a
    move-object v12, p0

    move v4, p1

    move v5, p2

    move-object/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move-object/from16 v11, p8

    goto :goto_68

    :cond_66
    const/4 p0, 0x0

    goto :goto_5a

    .line 884
    :goto_68
    invoke-virtual/range {v3 .. v12}, Lcom/android/server/wifi/hal/WifiNanIface;->initiateBootstrapping(SILandroid/net/MacAddress;I[BBZ[B[B)Z

    move-result p0
    :try_end_6c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4e .. :try_end_6c} :catch_6d

    return p0

    .line 887
    :catch_6d
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Invalid peer mac received: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p3 .. p3}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public initiateDataPath(SIII[BLjava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z
    .registers 28

    move-object/from16 v8, p8

    .line 657
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const/4 v13, 0x0

    const-string v14, "WifiAwareNativeApi"

    if-eqz v0, :cond_94

    .line 658
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initiateDataPath: transactionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", peerId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v2, p2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", channelRequestType="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v3, p3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", channel="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v4, p4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", peer="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 660
    invoke-static/range {p5 .. p5}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", interfaceName="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, p6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", securityConfig="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v10, p10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", isOutOfBand="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v7, p7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", appInfo.length="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v8, :cond_6a

    move v5, v13

    goto :goto_6b

    .line 663
    :cond_6a
    array-length v5, v8

    :goto_6b
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", capabilities="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v9, p9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", pubSubId="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v11, p11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", frameProtectionEnabled="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v12, p12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 658
    invoke-static {v14, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a8

    :cond_94
    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    .line 667
    :goto_a8
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 669
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object v0

    if-nez v0, :cond_b9

    .line 671
    const-string p0, "initiateDataPath: null interface"

    invoke-static {v14, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v13

    .line 676
    :cond_b9
    :try_start_b9
    invoke-static/range {p5 .. p5}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v5

    .line 677
    invoke-virtual/range {v0 .. v12}, Lcom/android/server/wifi/hal/WifiNanIface;->initiateDataPath(SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z

    move-result p0
    :try_end_c1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b9 .. :try_end_c1} :catch_c2

    return p0

    .line 681
    :catch_c2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Invalid peer mac received: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p5 .. p5}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v14, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v13
.end method

.method public initiatePairing(SI[B[BZI[BLjava/lang/String;II)Z
    .registers 25

    .line 788
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeApi"

    if-eqz v0, :cond_46

    .line 789
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "initiatePairing: transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", peerId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v5, p2

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", requestType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v9, p6

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", enablePairingCache="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v8, p5

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", peer="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 791
    invoke-static/range {p3 .. p3}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 789
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4c

    :cond_46
    move/from16 v5, p2

    move/from16 v8, p5

    move/from16 v9, p6

    .line 793
    :goto_4c
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 795
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object v3

    const/4 p0, 0x0

    if-nez v3, :cond_5e

    .line 797
    const-string v0, "initiatePairing: null interface"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p0

    .line 802
    :cond_5e
    :try_start_5e
    invoke-static/range {p3 .. p3}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v6

    move v4, p1

    move-object/from16 v7, p4

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    move/from16 v12, p9

    move/from16 v13, p10

    .line 803
    invoke-virtual/range {v3 .. v13}, Lcom/android/server/wifi/hal/WifiNanIface;->initiatePairing(SILandroid/net/MacAddress;[BZI[BLjava/lang/String;II)Z

    move-result p0
    :try_end_71
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5e .. :try_end_71} :catch_72

    return p0

    .line 806
    :catch_72
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid peer mac received: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p3 .. p3}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public onCommand(Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;)I
    .registers 14

    .line 182
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 184
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 185
    iget-boolean v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVdbg:Z

    const-string v3, "WifiAwareNativeApi"

    const-string v4, "\'"

    if-eqz v2, :cond_24

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "onCommand: subCmd=\'"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    :cond_24
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v5, 0x0

    const/4 v6, -0x1

    sparse-switch v2, :sswitch_data_24a

    :goto_30
    move v1, v6

    goto :goto_5d

    :sswitch_32
    const-string v2, "set"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    goto :goto_30

    :cond_3b
    const/4 v1, 0x3

    goto :goto_5d

    :sswitch_3d
    const-string v2, "get"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_46

    goto :goto_30

    :cond_46
    const/4 v1, 0x2

    goto :goto_5d

    :sswitch_48
    const-string v2, "get-power"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_51

    goto :goto_30

    :cond_51
    const/4 v1, 0x1

    goto :goto_5d

    :sswitch_53
    const-string v2, "set-power"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5c

    goto :goto_30

    :cond_5c
    move v1, v5

    .line 265
    :goto_5d
    const-string v2, "\' in mode \'"

    const-string v7, "\', name=\'"

    const-string v8, "onCommand: mode=\'"

    const-string v9, "Can\'t convert value to integer -- \'"

    const-string v10, "onCommand: name=\'"

    const-string v11, "Unknown parameter name -- \'"

    packed-switch v1, :pswitch_data_25c

    const-string p0, "Unknown \'wifiaware native_api <cmd>\'"

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v6

    .line 188
    :pswitch_72
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 189
    iget-boolean v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVdbg:Z

    if-eqz v2, :cond_8c

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    :cond_8c
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettableParameters:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a7

    .line 191
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v6

    .line 195
    :cond_a7
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p1

    .line 196
    iget-boolean v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVdbg:Z

    if-eqz v2, :cond_c3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v7, "onCommand: valueStr=\'"

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    :cond_c3
    :try_start_c3
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I
    :try_end_ca
    .catch Ljava/lang/NumberFormatException; {:try_start_c3 .. :try_end_ca} :catch_d0

    .line 204
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettableParameters:Ljava/util/Map;

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v5

    .line 201
    :catch_d0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v6

    .line 237
    :pswitch_e3
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 238
    iget-boolean v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVdbg:Z

    if-eqz v2, :cond_fd

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    :cond_fd
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettableParameters:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_118

    .line 240
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v6

    .line 244
    :cond_118
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettableParameters:Ljava/util/Map;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(I)V

    return v5

    .line 248
    :pswitch_12c
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 249
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v9

    .line 250
    iget-boolean v10, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVdbg:Z

    if-eqz v10, :cond_150

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    :cond_150
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_16d

    .line 252
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unknown mode -- \'"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v6

    .line 255
    :cond_16d
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_194

    .line 256
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v6

    .line 260
    :cond_194
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    .line 261
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    invoke-interface {p0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 260
    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(I)V

    return v5

    .line 208
    :pswitch_1ae
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 209
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v10

    .line 210
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p1

    .line 212
    iget-boolean v11, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVdbg:Z

    if-eqz v11, :cond_1de

    .line 213
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\', value=\'"

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    :cond_1de
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1fb

    .line 218
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unknown mode name -- \'"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v6

    .line 221
    :cond_1fb
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_224

    .line 222
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unknown parameter name \'"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v6

    .line 228
    :cond_224
    :try_start_224
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I
    :try_end_22b
    .catch Ljava/lang/NumberFormatException; {:try_start_224 .. :try_end_22b} :catch_237

    .line 233
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    invoke-interface {p0, v10, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v5

    .line 230
    :catch_237
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v6

    :sswitch_data_24a
    .sparse-switch
        -0x1deff826 -> :sswitch_53
        -0x11252c32 -> :sswitch_48
        0x18f56 -> :sswitch_3d
        0x1bc62 -> :sswitch_32
    .end sparse-switch

    :pswitch_data_25c
    .packed-switch 0x0
        :pswitch_1ae
        :pswitch_12c
        :pswitch_e3
        :pswitch_72
    .end packed-switch
.end method

.method public onHelp(Ljava/lang/String;Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;)V
    .registers 6

    .line 311
    invoke-virtual {p2}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p2

    .line 313
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 314
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "    set <name> <value>: sets named parameter to value. Names: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettableParameters:Ljava/util/Map;

    .line 315
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 314
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 316
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "    set-power <mode> <name> <value>: sets named power parameter to value. Modes: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    .line 317
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", Names: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    .line 318
    const-string v2, "default"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 316
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 319
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "    get <name>: gets named parameter value. Names: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettableParameters:Ljava/util/Map;

    .line 320
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 319
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 321
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "    get-power <mode> <name>: gets named parameter value. Modes: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    .line 322
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    .line 323
    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 321
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public onReset()V
    .registers 12

    .line 273
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x1

    .line 274
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "dw_24ghz"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    const-string v3, "dw_5ghz"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    const-string v4, "dw_6ghz"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    .line 278
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 277
    const-string v5, "disc_beacon_interval_ms"

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    const-string v6, "num_ss_in_discovery"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    const-string v7, "enable_dw_early_term"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    const/4 v9, 0x4

    .line 283
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v2, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    invoke-interface {v8, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    invoke-interface {v8, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    invoke-interface {v8, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    invoke-interface {v8, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    invoke-interface {v8, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    .line 292
    invoke-interface {v10, v2, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    invoke-interface {v10, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    invoke-interface {v10, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    invoke-interface {v10, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    invoke-interface {v10, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    invoke-interface {v10, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    const-string v2, "default"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    const-string v1, "inactive"

    invoke-interface {v0, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettablePowerParameters:Ljava/util/Map;

    const-string v1, "idle"

    invoke-interface {v0, v1, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mSettableParameters:Ljava/util/Map;

    const/16 v1, 0x708

    .line 305
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 304
    const-string v2, "mac_random_interval_sec"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mExternalSetParams:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public publish(SBLandroid/net/wifi/aware/PublishConfig;[B)Z
    .registers 13

    .line 426
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeApi"

    if-eqz v0, :cond_27

    .line 427
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "publish: transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", publishId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", config="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    :cond_27
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 432
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getSupplicantNanIface()Lcom/android/server/wifi/aware/AwareIfaceAidlSupplicantImpl;

    .line 437
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object v2

    if-nez v2, :cond_3e

    .line 439
    const-string p0, "publish: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 443
    :cond_3e
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->isSdeaHeaderNeeded()Z

    move-result p0

    if-eqz p0, :cond_4c

    sget-object p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->SDEA_HEADER:[B

    :goto_46
    move-object v7, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    goto :goto_4e

    :cond_4c
    const/4 p0, 0x0

    goto :goto_46

    .line 442
    :goto_4e
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/hal/WifiNanIface;->publish(SBLandroid/net/wifi/aware/PublishConfig;[B[B)Z

    move-result p0

    return p0
.end method

.method public respondToBootstrappingRequest(SIZBI)Z
    .registers 14

    .line 906
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeApi"

    if-eqz v0, :cond_27

    .line 907
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "respondToBootstrappingRequest: transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", bootstrappingId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", pubsubId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 910
    :cond_27
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 912
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object v2

    if-nez v2, :cond_39

    .line 914
    const-string p0, "respondToBootstrappingRequest: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_39
    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    .line 918
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/hal/WifiNanIface;->respondToBootstrappingRequest(SIZBI)Z

    move-result p0

    return p0
.end method

.method public respondToDataPathRequest(SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z
    .registers 23

    move-object/from16 v5, p5

    .line 710
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const/4 v1, 0x0

    const-string v2, "WifiAwareNativeApi"

    if-eqz v0, :cond_74

    .line 711
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "respondToDataPathRequest: transactionId="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", accept="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", int ndpId="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", interfaceName="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, p4

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", appInfo.length="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v5, :cond_36

    move v7, v1

    goto :goto_37

    .line 713
    :cond_36
    array-length v7, v5

    :goto_37
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", securityConfig"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v8, p8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", isOutOfBand="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v7, p6

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, ", capabilities="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v9, p7

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, ", pubSubId="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v10, p9

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", frameProtectionEnabled="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v11, p10

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 711
    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_80

    :cond_74
    move-object/from16 v6, p4

    move/from16 v7, p6

    move-object/from16 v9, p7

    move-object/from16 v8, p8

    move/from16 v10, p9

    move/from16 v11, p10

    .line 718
    :goto_80
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 720
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object v0

    if-nez v0, :cond_91

    .line 722
    const-string p0, "respondToDataPathRequest: null interface"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_91
    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, v6

    move v6, v7

    move-object v7, v9

    move v9, v10

    move v10, v11

    .line 725
    invoke-virtual/range {v0 .. v10}, Lcom/android/server/wifi/hal/WifiNanIface;->respondToDataPathRequest(SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z

    move-result p0

    return p0
.end method

.method public respondToPairingRequest(SIZ[BZI[BLjava/lang/String;II)Z
    .registers 25

    .line 828
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeApi"

    if-eqz v0, :cond_40

    .line 829
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "respondToPairingRequest: transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", accept="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v6, p3

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", int pairingId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v5, p2

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", enablePairingCache="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v8, p5

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", requestType"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v9, p6

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_48

    :cond_40
    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v8, p5

    move/from16 v9, p6

    .line 842
    :goto_48
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 844
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object v3

    if-nez v3, :cond_5a

    .line 846
    const-string p0, "respondToPairingRequest: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_5a
    move v4, p1

    move-object/from16 v7, p4

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    move/from16 v12, p9

    move/from16 v13, p10

    .line 849
    invoke-virtual/range {v3 .. v13}, Lcom/android/server/wifi/hal/WifiNanIface;->respondToPairingRequest(SIZ[BZI[BLjava/lang/String;II)Z

    move-result p0

    return p0
.end method

.method public resumeRequest(SB)Z
    .registers 6

    .line 952
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeApi"

    if-eqz v0, :cond_17

    .line 953
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "resumeRequest: transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 955
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 957
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    if-nez p0, :cond_29

    .line 959
    const-string p0, "resumeRequest: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 963
    :cond_29
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->resumeRequest(SB)Z

    move-result p0

    return p0
.end method

.method public sendMessage(SBI[B[BI)Z
    .registers 16

    .line 493
    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const/4 v2, 0x0

    const-string v3, "WifiAwareNativeApi"

    if-eqz v1, :cond_5e

    .line 494
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "sendMessage: transactionId="

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", pubSubId="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", requestorInstanceId="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", dest="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 497
    invoke-static {p4}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", messageId="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", message="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p5, :cond_43

    .line 498
    const-string v8, "<null>"

    goto :goto_47

    .line 499
    :cond_43
    invoke-static {p5}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v8

    :goto_47
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", message.length="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p5, :cond_53

    move v8, v2

    goto :goto_54

    .line 500
    :cond_53
    array-length v8, p5

    :goto_54
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 494
    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    :cond_5e
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 505
    :try_start_61
    invoke-static {p4}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v4
    :try_end_65
    .catch Ljava/lang/IllegalArgumentException; {:try_start_61 .. :try_end_65} :catch_8e

    .line 511
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getSupplicantNanIface()Lcom/android/server/wifi/aware/AwareIfaceAidlSupplicantImpl;

    .line 517
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object v1

    if-nez v1, :cond_78

    .line 519
    const-string v0, "sendMessage: null interface"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 525
    :cond_78
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->isSdeaHeaderNeeded()Z

    move-result v0

    if-eqz v0, :cond_87

    sget-object v0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->SDEA_HEADER:[B

    :goto_80
    move v2, p2

    move v3, p3

    move-object v5, p5

    move-object v6, v0

    move-object v0, v1

    move v1, p1

    goto :goto_89

    :cond_87
    const/4 v0, 0x0

    goto :goto_80

    .line 523
    :goto_89
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/wifi/hal/WifiNanIface;->sendMessage(SBILandroid/net/MacAddress;[B[B)Z

    move-result v0

    return v0

    .line 507
    :catch_8e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid dest mac received: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p4}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method public setAwareParams(Landroid/net/wifi/aware/AwareParams;)V
    .registers 6

    .line 140
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mExternalSetParams:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    if-nez p1, :cond_9

    goto/16 :goto_b0

    .line 144
    :cond_9
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_20

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setting Aware Parameters="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareNativeApi"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    :cond_20
    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->getDiscoveryWindowWakeInterval24Ghz()I

    move-result v0

    const/4 v1, 0x5

    if-lez v0, :cond_3c

    .line 148
    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->getDiscoveryWindowWakeInterval24Ghz()I

    move-result v0

    if-gt v0, v1, :cond_3c

    .line 149
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mExternalSetParams:Ljava/util/Map;

    .line 150
    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->getDiscoveryWindowWakeInterval24Ghz()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 149
    const-string v3, "dw_24ghz"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    :cond_3c
    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->getDiscoveryWindowWakeInterval5Ghz()I

    move-result v0

    if-ltz v0, :cond_57

    .line 153
    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->getDiscoveryWindowWakeInterval5Ghz()I

    move-result v0

    if-gt v0, v1, :cond_57

    .line 154
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mExternalSetParams:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->getDiscoveryWindowWakeInterval5Ghz()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "dw_5ghz"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    :cond_57
    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->getDiscoveryBeaconIntervalMillis()I

    move-result v0

    if-lez v0, :cond_6c

    .line 157
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mExternalSetParams:Ljava/util/Map;

    .line 158
    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->getDiscoveryBeaconIntervalMillis()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 157
    const-string v2, "disc_beacon_interval_ms"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    :cond_6c
    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->getNumSpatialStreamsInDiscovery()I

    move-result v0

    if-lez v0, :cond_81

    .line 161
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mExternalSetParams:Ljava/util/Map;

    .line 162
    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->getNumSpatialStreamsInDiscovery()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 161
    const-string v2, "num_ss_in_discovery"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    :cond_81
    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->getMacRandomizationIntervalSeconds()I

    move-result v0

    if-lez v0, :cond_9e

    .line 165
    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->getMacRandomizationIntervalSeconds()I

    move-result v0

    const/16 v1, 0x708

    if-gt v0, v1, :cond_9e

    .line 166
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mExternalSetParams:Ljava/util/Map;

    .line 167
    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->getMacRandomizationIntervalSeconds()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 166
    const-string v2, "mac_random_interval_sec"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    :cond_9e
    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->isDwEarlyTerminationEnabled()Z

    move-result p1

    if-eqz p1, :cond_b0

    .line 170
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mExternalSetParams:Ljava/util/Map;

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "enable_dw_early_term"

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b0
    :goto_b0
    return-void
.end method

.method public stopPublish(SB)Z
    .registers 6

    .line 537
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeApi"

    if-eqz v0, :cond_1f

    .line 538
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "stopPublish: transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", pubSubId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 540
    :cond_1f
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 541
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getSupplicantNanIface()Lcom/android/server/wifi/aware/AwareIfaceAidlSupplicantImpl;

    .line 546
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    if-nez p0, :cond_36

    .line 548
    const-string p0, "stopPublish: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 551
    :cond_36
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->stopPublish(SB)Z

    move-result p0

    return p0
.end method

.method public stopSubscribe(SB)Z
    .registers 6

    .line 563
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeApi"

    if-eqz v0, :cond_1f

    .line 564
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "stopSubscribe: transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", pubSubId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 566
    :cond_1f
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 567
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getSupplicantNanIface()Lcom/android/server/wifi/aware/AwareIfaceAidlSupplicantImpl;

    .line 572
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    if-nez p0, :cond_36

    .line 574
    const-string p0, "stopSubscribe: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 577
    :cond_36
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->stopSubscribe(SB)Z

    move-result p0

    return p0
.end method

.method public subscribe(SBLandroid/net/wifi/aware/SubscribeConfig;[B)Z
    .registers 13

    .line 457
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeApi"

    if-eqz v0, :cond_27

    .line 458
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "subscribe: transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", subscribeId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", config="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    :cond_27
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 463
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getSupplicantNanIface()Lcom/android/server/wifi/aware/AwareIfaceAidlSupplicantImpl;

    .line 468
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object v2

    if-nez v2, :cond_3e

    .line 470
    const-string p0, "subscribe: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 474
    :cond_3e
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->isSdeaHeaderNeeded()Z

    move-result p0

    if-eqz p0, :cond_4c

    sget-object p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->SDEA_HEADER:[B

    :goto_46
    move-object v7, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    goto :goto_4e

    :cond_4c
    const/4 p0, 0x0

    goto :goto_46

    .line 473
    :goto_4e
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/hal/WifiNanIface;->subscribe(SBLandroid/net/wifi/aware/SubscribeConfig;[B[B)Z

    move-result p0

    return p0
.end method

.method public suspendRequest(SB)Z
    .registers 6

    .line 930
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeApi"

    if-eqz v0, :cond_17

    .line 931
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "suspendRequest: transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 933
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->recordTransactionId(I)V

    .line 935
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->mHal:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    if-nez p0, :cond_29

    .line 937
    const-string p0, "suspendRequest: null interface"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 941
    :cond_29
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->suspendRequest(SB)Z

    move-result p0

    return p0
.end method
