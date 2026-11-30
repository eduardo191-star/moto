.class public Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;
.super Ljava/lang/Object;
.source "WifiP2pIfaceHidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/IWifiP2pIface;


# instance fields
.field private mIfaceName:Ljava/lang/String;

.field private mWifiP2pIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;


# direct methods
.method public static synthetic $r8$lambda$G6VDON_XETtKzDzCL1F72QUooEo(Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;->lambda$getName$0(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)V
    .registers 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;->mWifiP2pIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;

    return-void
.end method

.method private handleNullIface(Ljava/lang/String;)V
    .registers 3

    .line 70
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Cannot call "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mWifiP2pIface is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiP2pIfaceHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z
    .registers 3

    .line 64
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    if-nez p0, :cond_6

    const/4 p0, 0x1

    return p0

    .line 65
    :cond_6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with status: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiP2pIfaceHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$getName$0(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)V
    .registers 5

    .line 52
    const-string v0, "getName"

    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_c

    .line 53
    iput-object p3, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 54
    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;->mIfaceName:Ljava/lang/String;

    :cond_c
    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 4

    .line 44
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;->mWifiP2pIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;

    if-nez v0, :cond_b

    .line 45
    const-string v0, "getName"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;->handleNullIface(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 48
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;->mIfaceName:Ljava/lang/String;

    if-eqz v0, :cond_10

    return-object v0

    .line 49
    :cond_10
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 51
    :try_start_15
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;->mWifiP2pIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;

    new-instance v2, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;->getName(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface$getNameCallback;)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1f} :catch_20

    goto :goto_34

    :catch_20
    move-exception p0

    .line 58
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Exception in getName: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "WifiP2pIfaceHidlImpl"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    :goto_34
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
