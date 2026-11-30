.class Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;
.super Ljava/lang/Object;
.source "PasspointProvisioner.java"


# instance fields
.field private mHandler:Landroid/os/Handler;

.field private mNetwork:Landroid/net/Network;

.field private mOsuProvider:Landroid/net/wifi/hotspot2/OsuProvider;

.field private mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

.field private mProvisioningCallback:Landroid/net/wifi/hotspot2/IProvisioningCallback;

.field private mRedirectHandlerThread:Landroid/os/HandlerThread;

.field private mRedirectListener:Lcom/android/server/wifi/hotspot2/soap/RedirectListener;

.field private mRedirectStartStopHandler:Landroid/os/Handler;

.field private mServerUrl:Ljava/net/URL;

.field private mSessionId:Ljava/lang/String;

.field private mState:I

.field private mWebUrl:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;


# direct methods
.method public static synthetic $r8$lambda$70eXsBZ2B21rTi5wzxX4vUG-ZMc(Landroid/content/pm/ResolveInfo;)Z
    .registers 1

    .line 811
    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p0, p0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-static {p0}, Landroid/net/wifi/util/Environment;->isAppInWifiApex(Landroid/content/pm/ApplicationInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$8pU0rPcgs8GxM5qcE0fuG5afH-c(Landroid/content/pm/ResolveInfo;)Ljava/lang/String;
    .registers 1

    .line 804
    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p0, p0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic $r8$lambda$8xTqU9W-xNadeRm-qAPSPaX9ZbE(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->lambda$handleServerConnectionStatus$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$jNA0nJ0Vq1ZlnOAMG_96M38GCuU(Landroid/net/wifi/ScanResult;Landroid/net/wifi/ScanResult;)I
    .registers 2

    .line 1027
    iget p1, p1, Landroid/net/wifi/ScanResult;->level:I

    iget p0, p0, Landroid/net/wifi/ScanResult;->level:I

    sub-int/2addr p1, p0

    return p1
.end method

.method public static synthetic $r8$lambda$jiWSiFIOPDLGbvjXAuBnHGQuJvc(Landroid/net/wifi/ScanResult;)Z
    .registers 1

    .line 1026
    invoke-virtual {p0}, Landroid/net/wifi/ScanResult;->isPasspointNetwork()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)V
    .registers 2

    .line 169
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 183
    iput p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    return-void
.end method

.method private buildPasspointConfiguration(Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;)Landroid/net/wifi/hotspot2/PasspointConfiguration;
    .registers 5

    .line 886
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->getPpsMoTree()Ljava/lang/String;

    move-result-object p1

    .line 888
    invoke-static {p1}, Landroid/net/wifi/hotspot2/omadm/PpsMoParser;->parseMoText(Ljava/lang/String;)Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object p1

    const/4 v0, 0x0

    .line 889
    const-string v1, "PasspointProvisioningStateMachine"

    if-nez p1, :cond_13

    .line 890
    const-string p0, "fails to parse the MoTree"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 894
    :cond_13
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->validateForR2()Z

    move-result v2

    if-nez v2, :cond_2b

    .line 895
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "PPS MO received is invalid: "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 899
    :cond_2b
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result p0

    if-eqz p0, :cond_44

    .line 900
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "The parsed PasspointConfiguration: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_44
    return-object p1
.end method

.method private changeState(I)V
    .registers 4

    .line 973
    iget v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    if-eq p1, v0, :cond_2b

    .line 974
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 975
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Changing state from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PasspointProvisioningStateMachine"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 977
    :cond_29
    iput p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    :cond_2b
    return-void
.end method

.method private getBestMatchingOsuProvider(Ljava/util/List;Landroid/net/wifi/hotspot2/OsuProvider;)Landroid/net/wifi/hotspot2/OsuProvider;
    .registers 14

    .line 1011
    const-string v0, "PasspointProvisioningStateMachine"

    const/4 v1, 0x0

    if-nez p1, :cond_b

    .line 1012
    const-string p0, "Attempt to retrieve OSU providers for a null ScanResult"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_b
    if-nez p2, :cond_13

    .line 1017
    const-string p0, "Attempt to retrieve best OSU provider for a null osuProvider"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 1023
    :cond_13
    invoke-virtual {p2, v1}, Landroid/net/wifi/hotspot2/OsuProvider;->setOsuSsid(Landroid/net/wifi/WifiSsid;)V

    .line 1026
    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 1027
    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 1029
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2a
    :goto_2a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_87

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/ScanResult;

    .line 1032
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmPasspointManager(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object v2

    .line 1033
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getANQPElements(Landroid/net/wifi/ScanResult;)Ljava/util/Map;

    move-result-object v0

    .line 1035
    sget-object v2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSOSUProviders:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    .line 1036
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;

    if-nez v0, :cond_4b

    goto :goto_2a

    .line 1039
    :cond_4b
    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->getProviders()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_53
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;

    .line 1040
    new-instance v4, Landroid/net/wifi/hotspot2/OsuProvider;

    .line 1041
    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->getFriendlyNames()Ljava/util/Map;

    move-result-object v6

    .line 1042
    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->getServiceDescription()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->getServerUri()Landroid/net/Uri;

    move-result-object v8

    .line 1043
    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->getNetworkAccessIdentifier()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->getMethodList()Ljava/util/List;

    move-result-object v10

    const/4 v5, 0x0

    invoke-direct/range {v4 .. v10}, Landroid/net/wifi/hotspot2/OsuProvider;-><init>(Landroid/net/wifi/WifiSsid;Ljava/util/Map;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/util/List;)V

    .line 1044
    invoke-virtual {v4, p2}, Landroid/net/wifi/hotspot2/OsuProvider;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_53

    .line 1046
    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->getOsuSsid()Landroid/net/wifi/WifiSsid;

    move-result-object p0

    invoke-virtual {v4, p0}, Landroid/net/wifi/hotspot2/OsuProvider;->setOsuSsid(Landroid/net/wifi/WifiSsid;)V

    return-object v4

    :cond_87
    return-object v1
.end method

.method private initSoapExchange()V
    .registers 9

    .line 715
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    const-string v1, "PasspointProvisioningStateMachine"

    if-eqz v0, :cond_1d

    .line 716
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Initiates soap message exchange in state ="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 719
    :cond_1d
    iget v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/4 v2, 0x3

    const/4 v3, 0x6

    if-eq v0, v2, :cond_3a

    .line 720
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Initiates soap message exchange in wrong state="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 721
    invoke-direct {p0, v3}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 726
    :cond_3a
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectListener:Lcom/android/server/wifi/hotspot2/soap/RedirectListener;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->getServerUrl()Ljava/net/URL;

    move-result-object v0

    .line 729
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuServerConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    move-result-object v2

    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v4}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmContext(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v5}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmSystemInfo(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/SystemInfo;

    move-result-object v5

    .line 731
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v6, "Subscription registration"

    const/4 v7, 0x0

    .line 730
    invoke-static {v4, v5, v0, v6, v7}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataMessage;->serializeToSoapEnvelope(Landroid/content/Context;Lcom/android/server/wifi/hotspot2/SystemInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;

    move-result-object v0

    .line 729
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->exchangeSoapMessage(Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;)Z

    move-result v0

    if-eqz v0, :cond_6c

    const/4 v0, 0x0

    .line 733
    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->invokeProvisioningCallback(II)V

    const/4 v0, 0x4

    .line 736
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->changeState(I)V

    return-void

    .line 738
    :cond_6c
    const-string v0, "HttpsConnection is not established for soap message exchange"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0xb

    .line 739
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void
.end method

.method private initiateServerConnection(Landroid/net/Network;)V
    .registers 4

    .line 666
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 667
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Initiating server connection in state="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PasspointProvisioningStateMachine"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 670
    :cond_1d
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuServerConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mServerUrl:Ljava/net/URL;

    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->connect(Ljava/net/URL;Landroid/net/Network;)Z

    move-result v0

    const/4 v1, 0x3

    if-nez v0, :cond_30

    .line 671
    invoke-direct {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 674
    :cond_30
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mNetwork:Landroid/net/Network;

    .line 675
    invoke-direct {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->changeState(I)V

    const/4 p1, 0x0

    .line 676
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->invokeProvisioningCallback(II)V

    return-void
.end method

.method private invokeProvisioningCallback(II)V
    .registers 5

    .line 681
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mProvisioningCallback:Landroid/net/wifi/hotspot2/IProvisioningCallback;

    const-string v0, "PasspointProvisioningStateMachine"

    if-nez p0, :cond_25

    .line 682
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Provisioning callback "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " with status "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not invoked"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_25
    if-nez p1, :cond_2b

    .line 688
    :try_start_27
    invoke-interface {p0, p2}, Landroid/net/wifi/hotspot2/IProvisioningCallback;->onProvisioningStatus(I)V

    return-void

    .line 690
    :cond_2b
    invoke-interface {p0, p2}, Landroid/net/wifi/hotspot2/IProvisioningCallback;->onProvisioningFailure(I)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_2e} :catch_2f

    return-void

    .line 693
    :catch_2f
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Remote Exception while posting callback type="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " status="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private invokeProvisioningCompleteCallback()V
    .registers 2

    .line 699
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementPasspointProvisionSuccess()V

    .line 700
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mProvisioningCallback:Landroid/net/wifi/hotspot2/IProvisioningCallback;

    const-string v0, "PasspointProvisioningStateMachine"

    if-nez p0, :cond_15

    .line 701
    const-string p0, "No provisioning complete callback registered"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 705
    :cond_15
    :try_start_15
    invoke-interface {p0}, Landroid/net/wifi/hotspot2/IProvisioningCallback;->onProvisioningComplete()V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_18} :catch_19

    return-void

    .line 707
    :catch_19
    const-string p0, "Remote Exception while posting provisioning complete"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private synthetic lambda$handleServerConnectionStatus$0()V
    .registers 1

    .line 327
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->initSoapExchange()V

    return-void
.end method

.method private launchOsuWebView()V
    .registers 7

    .line 748
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    const-string v1, "PasspointProvisioningStateMachine"

    if-eqz v0, :cond_1d

    .line 749
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "launch Osu webview in state ="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 752
    :cond_1d
    iget v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/4 v2, 0x4

    if-eq v0, v2, :cond_3a

    .line 753
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "launch Osu webview in wrong state ="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x6

    .line 754
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 760
    :cond_3a
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectListener:Lcom/android/server/wifi/hotspot2/soap/RedirectListener;

    new-instance v2, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$1;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$1;-><init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;)V

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectStartStopHandler:Landroid/os/Handler;

    invoke-virtual {v0, v2, v3}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->startServer(Lcom/android/server/wifi/hotspot2/soap/RedirectListener$RedirectCallback;Landroid/os/Handler;)Z

    move-result v0

    if-nez v0, :cond_54

    .line 779
    const-string v0, "fails to start redirect listener"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0xc

    .line 780
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 785
    :cond_54
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.net.wifi.action.PASSPOINT_LAUNCH_OSU_VIEW"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 786
    const-string v2, "android.net.wifi.extra.OSU_NETWORK"

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mNetwork:Landroid/net/Network;

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 787
    const-string v2, "android.net.wifi.extra.URL"

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mWebUrl:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x10400000

    .line 788
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 790
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmContext(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/high16 v3, 0x110000

    .line 791
    invoke-virtual {v2, v0, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_106

    .line 794
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_88

    goto/16 :goto_106

    .line 800
    :cond_88
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_c9

    .line 801
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v3}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v3

    if-eqz v3, :cond_c1

    .line 802
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Multiple OsuLogin apps found: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 803
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$$ExternalSyntheticLambda1;-><init>()V

    .line 804
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v4

    const-string v5, ", "

    .line 805
    invoke-static {v5}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 802
    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 810
    :cond_c1
    new-instance v3, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v2, v3}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    :cond_c9
    const/4 v3, 0x0

    .line 814
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 815
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 816
    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v4}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v4

    if-eqz v4, :cond_f2

    .line 817
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Opening OsuLogin app: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 819
    :cond_f2
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmContext(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Landroid/content/Context;

    move-result-object v1

    sget-object v2, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    const/4 v0, 0x7

    .line 820
    invoke-direct {p0, v3, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->invokeProvisioningCallback(II)V

    const/4 v0, 0x5

    .line 822
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->changeState(I)V

    return-void

    .line 795
    :cond_106
    :goto_106
    const-string v0, "can\'t resolve the activity for the intent"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0xe

    .line 796
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void
.end method

.method private resetStateMachine()V
    .registers 3

    .line 988
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectListener:Lcom/android/server/wifi/hotspot2/soap/RedirectListener;

    if-eqz v0, :cond_9

    .line 989
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectStartStopHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->stopServer(Landroid/os/Handler;)V

    .line 991
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuNetworkConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->setEventCallback(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;)V

    .line 992
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuNetworkConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->disconnectIfNeeded()V

    .line 993
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuServerConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->setEventCallback(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;)V

    .line 994
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuServerConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->cleanup()V

    .line 995
    iput-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 996
    iput-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mProvisioningCallback:Landroid/net/wifi/hotspot2/IProvisioningCallback;

    const/4 v0, 0x1

    .line 997
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->changeState(I)V

    return-void
.end method

.method private resetStateMachineForFailure(I)V
    .registers 3

    .line 982
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiMetrics;->incrementPasspointProvisionFailure(I)V

    const/4 v0, 0x1

    .line 983
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->invokeProvisioningCallback(II)V

    .line 984
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachine()V

    return-void
.end method

.method private retrieveTrustRootCerts(Landroid/net/wifi/hotspot2/PasspointConfiguration;)V
    .registers 7

    .line 911
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    const-string v1, "PasspointProvisioningStateMachine"

    if-eqz v0, :cond_1d

    .line 912
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Initiates retrieving trust root certs in state ="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 915
    :cond_1d
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getTrustRootCertList()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_e6

    .line 916
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2b

    goto/16 :goto_e6

    .line 922
    :cond_2b
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const/4 v3, 0x1

    .line 923
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 926
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object v0

    if-eqz v0, :cond_db

    .line 927
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getTrustRootCertUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_db

    .line 928
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 930
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getTrustRootCertUrl()Ljava/lang/String;

    move-result-object v3

    .line 931
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object v4

    .line 932
    invoke-virtual {v4}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getTrustRootCertSha256Fingerprint()[B

    move-result-object v4

    .line 929
    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x2

    .line 933
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 942
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getPolicy()Landroid/net/wifi/hotspot2/pps/Policy;

    move-result-object v0

    const/4 v3, 0x3

    if-eqz v0, :cond_ba

    .line 943
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getPolicy()Landroid/net/wifi/hotspot2/pps/Policy;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Policy;->getPolicyUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object v0

    if-eqz v0, :cond_af

    .line 944
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getPolicy()Landroid/net/wifi/hotspot2/pps/Policy;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Policy;->getPolicyUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getTrustRootCertUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_af

    .line 946
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 948
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getPolicy()Landroid/net/wifi/hotspot2/pps/Policy;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/wifi/hotspot2/pps/Policy;->getPolicyUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object v4

    .line 949
    invoke-virtual {v4}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getTrustRootCertUrl()Ljava/lang/String;

    move-result-object v4

    .line 950
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getPolicy()Landroid/net/wifi/hotspot2/pps/Policy;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Policy;->getPolicyUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object p1

    .line 951
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getTrustRootCertSha256Fingerprint()[B

    move-result-object p1

    .line 947
    invoke-interface {v0, v4, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 952
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ba

    .line 954
    :cond_af
    const-string p1, "no TrustRoot Node for policy server found"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0x13

    .line 955
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 961
    :cond_ba
    :goto_ba
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuServerConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->retrieveTrustRootCerts(Ljava/util/Map;)Z

    move-result p1

    if-eqz p1, :cond_d2

    const/4 p1, 0x0

    const/16 v0, 0xb

    .line 962
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->invokeProvisioningCallback(II)V

    const/16 p1, 0x8

    .line 964
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->changeState(I)V

    return-void

    .line 966
    :cond_d2
    const-string p1, "HttpsConnection is not established for retrieving trust root certs"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 967
    invoke-direct {p0, v3}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 935
    :cond_db
    const-string p1, "no TrustRoot Node for remediation server found"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0x12

    .line 936
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 917
    :cond_e6
    :goto_e6
    const-string p1, "no AAATrustRoot Node found"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0x11

    .line 918
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void
.end method

.method private secondSoapExchange()V
    .registers 9

    .line 829
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    const-string v1, "PasspointProvisioningStateMachine"

    if-eqz v0, :cond_1d

    .line 830
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Initiates the second soap message exchange in state ="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 833
    :cond_1d
    iget v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/4 v2, 0x5

    const/4 v3, 0x6

    if-eq v0, v2, :cond_3a

    .line 834
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Initiates the second soap message exchange in wrong state="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 835
    invoke-direct {p0, v3}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 840
    :cond_3a
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuServerConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmContext(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Landroid/content/Context;

    move-result-object v2

    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v4}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmSystemInfo(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/SystemInfo;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectListener:Lcom/android/server/wifi/hotspot2/soap/RedirectListener;

    .line 842
    invoke-virtual {v5}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->getServerUrl()Ljava/net/URL;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "User input completed"

    iget-object v7, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mSessionId:Ljava/lang/String;

    .line 841
    invoke-static {v2, v4, v5, v6, v7}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataMessage;->serializeToSoapEnvelope(Landroid/content/Context;Lcom/android/server/wifi/hotspot2/SystemInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;

    move-result-object v2

    .line 840
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->exchangeSoapMessage(Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;)Z

    move-result v0

    if-eqz v0, :cond_6e

    const/4 v0, 0x0

    const/16 v1, 0x9

    .line 844
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->invokeProvisioningCallback(II)V

    .line 846
    invoke-direct {p0, v3}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->changeState(I)V

    return-void

    .line 848
    :cond_6e
    const-string v0, "HttpsConnection is not established for soap message exchange"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0xb

    .line 849
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void
.end method

.method private thirdSoapExchange(Z)V
    .registers 5

    .line 858
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    const-string v1, "PasspointProvisioningStateMachine"

    if-eqz v0, :cond_1d

    .line 859
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Initiates the third soap message exchange in state ="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 862
    :cond_1d
    iget v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/4 v2, 0x6

    if-eq v0, v2, :cond_39

    .line 863
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Initiates the third soap message exchange in wrong state="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 864
    invoke-direct {p0, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 869
    :cond_39
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuServerConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mSessionId:Ljava/lang/String;

    .line 870
    invoke-static {v2, p1}, Lcom/android/server/wifi/hotspot2/soap/UpdateResponseMessage;->serializeToSoapEnvelope(Ljava/lang/String;Z)Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;

    move-result-object p1

    .line 869
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->exchangeSoapMessage(Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;)Z

    move-result p1

    if-eqz p1, :cond_56

    const/4 p1, 0x0

    const/16 v0, 0xa

    .line 871
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->invokeProvisioningCallback(II)V

    const/4 p1, 0x7

    .line 873
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->changeState(I)V

    return-void

    .line 875
    :cond_56
    const-string p1, "HttpsConnection is not established for soap message exchange"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0xb

    .line 876
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void
.end method


# virtual methods
.method public getHandler()Landroid/os/Handler;
    .registers 1

    .line 212
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public handleConnectedEvent(Landroid/net/Network;)V
    .registers 5

    .line 430
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    const-string v1, "PasspointProvisioningStateMachine"

    if-eqz v0, :cond_1d

    .line 431
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Connected event received in state="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    :cond_1d
    iget v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_36

    .line 435
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Connection event unhandled in state="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_36
    const/4 v0, 0x0

    .line 438
    invoke-direct {p0, v0, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->invokeProvisioningCallback(II)V

    .line 440
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->initiateServerConnection(Landroid/net/Network;)V

    return-void
.end method

.method public handleDisconnect()V
    .registers 4

    .line 649
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    const-string v1, "PasspointProvisioningStateMachine"

    if-eqz v0, :cond_1d

    .line 650
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Connection failed in state="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 652
    :cond_1d
    iget v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_36

    .line 653
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Disconnect event unhandled in state="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_36
    const/4 v0, 0x0

    .line 656
    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mNetwork:Landroid/net/Network;

    .line 657
    invoke-direct {p0, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void
.end method

.method public handleRedirectResponse()V
    .registers 3

    .line 391
    iget v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1f

    .line 392
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Received redirect request in wrong state="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PasspointProvisioningStateMachine"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x6

    .line 393
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    :cond_1f
    const/4 v0, 0x0

    const/16 v1, 0x8

    .line 397
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->invokeProvisioningCallback(II)V

    .line 399
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectListener:Lcom/android/server/wifi/hotspot2/soap/RedirectListener;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectStartStopHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->stopServer(Landroid/os/Handler;)V

    .line 400
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->secondSoapExchange()V

    return-void
.end method

.method public handleServerConnectionStatus(IZ)V
    .registers 6

    .line 309
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    const-string v1, "PasspointProvisioningStateMachine"

    if-eqz v0, :cond_1d

    .line 310
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Server Connection status received in "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    :cond_1d
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmCurrentSessionId(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)I

    move-result v0

    if-eq p1, v0, :cond_3d

    .line 313
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Expected server connection failure callback for currentSessionId="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmCurrentSessionId(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 317
    :cond_3d
    iget p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/4 v0, 0x3

    if-eq p1, v0, :cond_56

    .line 318
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Server Validation Failure unhandled in mState="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_56
    if-nez p2, :cond_5c

    .line 322
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    :cond_5c
    const/4 p1, 0x0

    const/4 p2, 0x5

    .line 325
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->invokeProvisioningCallback(II)V

    .line 327
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->getHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public handleServerValidationFailure(I)V
    .registers 5

    .line 337
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    const-string v1, "PasspointProvisioningStateMachine"

    if-eqz v0, :cond_1d

    .line 338
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Server Validation failure received in "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    :cond_1d
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmCurrentSessionId(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)I

    move-result v0

    if-eq p1, v0, :cond_3d

    .line 341
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Expected server validation callback for currentSessionId="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmCurrentSessionId(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 345
    :cond_3d
    iget p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/4 v0, 0x3

    if-eq p1, v0, :cond_56

    .line 346
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Server Validation Failure unhandled in mState="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_56
    const/4 p1, 0x4

    .line 349
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void
.end method

.method public handleServerValidationSuccess(I)V
    .registers 5

    .line 359
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    const-string v1, "PasspointProvisioningStateMachine"

    if-eqz v0, :cond_1d

    .line 360
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Server Validation Success received in "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    :cond_1d
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmCurrentSessionId(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)I

    move-result v0

    if-eq p1, v0, :cond_3d

    .line 363
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Expected server validation callback for currentSessionId="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmCurrentSessionId(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 367
    :cond_3d
    iget p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/4 v0, 0x3

    if-eq p1, v0, :cond_56

    .line 368
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Server validation success event unhandled in state="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 371
    :cond_56
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuServerConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mOsuProvider:Landroid/net/wifi/hotspot2/OsuProvider;

    .line 372
    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/OsuProvider;->getFriendlyNameList()Ljava/util/Map;

    move-result-object v0

    .line 371
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->validateProvider(Ljava/util/Map;)Z

    move-result p1

    if-nez p1, :cond_84

    .line 373
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "OSU Server certificate does not have the one matched with the selected Service Name: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mOsuProvider:Landroid/net/wifi/hotspot2/OsuProvider;

    .line 376
    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/OsuProvider;->getFriendlyName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 373
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x5

    .line 377
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    :cond_84
    const/4 p1, 0x0

    const/4 v0, 0x4

    .line 381
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->invokeProvisioningCallback(II)V

    return-void
.end method

.method public handleSoapMessageResponse(ILcom/android/server/wifi/hotspot2/soap/SppResponseMessage;)V
    .registers 10

    .line 452
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmCurrentSessionId(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)I

    move-result v0

    const-string v1, "PasspointProvisioningStateMachine"

    if-eq p1, v0, :cond_22

    .line 453
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Expected soapMessageResponse callback for currentSessionId="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmCurrentSessionId(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_22
    if-nez p2, :cond_2f

    .line 459
    const-string p1, "failed to send the sppPostDevData message"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0xb

    .line 460
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 464
    :cond_2f
    iget p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/16 v0, 0x9

    const-string v2, "Expected a PostDevDataResponse, but got "

    const/4 v3, 0x4

    const/16 v4, 0xa

    if-ne p1, v3, :cond_f0

    .line 465
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->getMessageType()I

    move-result p1

    if-eqz p1, :cond_57

    .line 467
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 468
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->getMessageType()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 467
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 469
    invoke-direct {p0, v4}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 474
    :cond_57
    check-cast p2, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;

    .line 475
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->getSessionID()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mSessionId:Ljava/lang/String;

    .line 476
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->getSppCommand()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->getExecCommandId()I

    move-result p1

    if-eqz p1, :cond_86

    .line 478
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Expected a launchBrowser command, but got "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 479
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->getSppCommand()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->getExecCommandId()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 478
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 485
    :cond_86
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Exec: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->getSppCommand()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->getExecCommandId()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", for \'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 486
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->getSppCommand()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->getCommandData()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 485
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->getSppCommand()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->getCommandData()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;->getUri()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mWebUrl:Ljava/lang/String;

    const/16 p2, 0x8

    if-nez p1, :cond_d1

    .line 490
    const-string p1, "No Web-Url"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    invoke-direct {p0, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 496
    :cond_d1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mSessionId:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_ec

    .line 497
    const-string p1, "Bad or Missing session ID in webUrl"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    invoke-direct {p0, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 502
    :cond_ec
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->launchOsuWebView()V

    return-void

    :cond_f0
    const/4 v5, 0x6

    const/4 v6, 0x1

    if-ne p1, v5, :cond_166

    .line 504
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->getMessageType()I

    move-result p1

    if-eqz p1, :cond_111

    .line 506
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 507
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->getMessageType()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 506
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    invoke-direct {p0, v4}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 513
    :cond_111
    check-cast p2, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;

    .line 514
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->getSppCommand()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    move-result-object p1

    if-eqz p1, :cond_13c

    .line 515
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->getSppCommand()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->getSppCommandId()I

    move-result p1

    if-eq p1, v6, :cond_124

    goto :goto_13c

    .line 526
    :cond_124
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->getSppCommand()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->getCommandData()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;

    .line 525
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->buildPasspointConfiguration(Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;)Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-nez p1, :cond_137

    goto :goto_138

    :cond_137
    const/4 v6, 0x0

    .line 527
    :goto_138
    invoke-direct {p0, v6}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->thirdSoapExchange(Z)V

    return-void

    .line 517
    :cond_13c
    :goto_13c
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Expected a ADD_MO command, but got "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 518
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->getSppCommand()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    move-result-object v2

    if-nez v2, :cond_14c

    const-string p2, "null"

    goto :goto_158

    .line 519
    :cond_14c
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/PostDevDataResponse;->getSppCommand()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->getSppCommandId()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    :goto_158
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 517
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    :cond_166
    const/4 v0, 0x7

    if-ne p1, v0, :cond_1de

    .line 529
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->getMessageType()I

    move-result p1

    if-eq p1, v6, :cond_188

    .line 531
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Expected a ExchangeCompleteMessage, but got "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 532
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->getMessageType()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 531
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    invoke-direct {p0, v4}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 538
    :cond_188
    check-cast p2, Lcom/android/server/wifi/hotspot2/soap/ExchangeCompleteMessage;

    .line 540
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->getStatus()I

    move-result p1

    if-eq p1, v3, :cond_1ab

    .line 542
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Expected a ExchangeCompleteMessage Status, but got "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 543
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->getStatus()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 542
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0xf

    .line 544
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 549
    :cond_1ab
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->getError()I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1cb

    .line 550
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "In the SppExchangeComplete, got error "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 552
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;->getError()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 550
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 553
    invoke-direct {p0, v5}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 557
    :cond_1cb
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-nez p1, :cond_1da

    .line 558
    const-string p1, "No PPS MO to use for retrieving TrustCerts"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0x10

    .line 559
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 562
    :cond_1da
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->retrieveTrustRootCerts(Landroid/net/wifi/hotspot2/PasspointConfiguration;)V

    return-void

    .line 564
    :cond_1de
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result p1

    if-eqz p1, :cond_1f9

    .line 565
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Received an unexpected SOAP message in state="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1f9
    return-void
.end method

.method public handleTimeOutForRedirectResponse()V
    .registers 4

    .line 410
    const-string v0, "Timed out for HTTP redirect response"

    const-string v1, "PasspointProvisioningStateMachine"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    iget v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/4 v2, 0x5

    if-eq v0, v2, :cond_24

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Received timeout error for HTTP redirect response  in wrong state="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x6

    .line 415
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 418
    :cond_24
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectListener:Lcom/android/server/wifi/hotspot2/soap/RedirectListener;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectStartStopHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->stopServer(Landroid/os/Handler;)V

    const/16 v0, 0xd

    .line 419
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void
.end method

.method public handleWifiDisabled()V
    .registers 4

    .line 291
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    const-string v1, "PasspointProvisioningStateMachine"

    if-eqz v0, :cond_1d

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Wifi Disabled in state="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    :cond_1d
    iget v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_36

    .line 295
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Wifi Disable unhandled in state="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 298
    :cond_36
    invoke-direct {p0, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void
.end method

.method public installTrustRootCertificates(ILjava/util/Map;)V
    .registers 8

    .line 578
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmCurrentSessionId(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)I

    move-result v0

    const-string v1, "PasspointProvisioningStateMachine"

    if-eq p1, v0, :cond_22

    .line 579
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Expected TrustRootCertificates callback for currentSessionId="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmCurrentSessionId(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 583
    :cond_22
    iget p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/16 v0, 0x8

    if-eq p1, v0, :cond_44

    .line 584
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result p1

    if-eqz p1, :cond_43

    .line 585
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Received an unexpected TrustRootCertificates in state="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_43
    return-void

    .line 590
    :cond_44
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    const/16 v0, 0x14

    if-eqz p1, :cond_55

    .line 591
    const-string p1, "fails to retrieve trust root certificates"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 592
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    :cond_55
    const/4 p1, 0x1

    .line 598
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 597
    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_108

    .line 599
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6a

    goto/16 :goto_108

    .line 607
    :cond_6a
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mOsuProvider:Landroid/net/wifi/hotspot2/OsuProvider;

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/OsuProvider;->getFriendlyNameList()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setServiceFriendlyNames(Ljava/util/Map;)V

    .line 609
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/security/cert/X509Certificate;

    .line 610
    invoke-interface {p1, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/security/cert/X509Certificate;

    .line 609
    invoke-virtual {v2, p1}, Landroid/net/wifi/hotspot2/pps/Credential;->setCaCertificates([Ljava/security/cert/X509Certificate;)V

    const/4 p1, 0x2

    .line 613
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 612
    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_ff

    .line 614
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_9b

    goto :goto_ff

    .line 621
    :cond_9b
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object p2

    if-eqz p2, :cond_b2

    .line 622
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object p2

    .line 623
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/security/cert/X509Certificate;

    .line 622
    invoke-virtual {p2, p1}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->setCaCertificate(Ljava/security/cert/X509Certificate;)V

    .line 627
    :cond_b2
    :try_start_b2
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmWifiManager(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Landroid/net/wifi/WifiManager;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiManager;->addOrUpdatePasspointConfiguration(Landroid/net/wifi/hotspot2/PasspointConfiguration;)V
    :try_end_bd
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b2 .. :try_end_bd} :catch_e7

    .line 635
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->invokeProvisioningCompleteCallback()V

    .line 636
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result p1

    if-eqz p1, :cond_e3

    .line 637
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Provisioning is complete for "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 638
    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 637
    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 640
    :cond_e3
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachine()V

    return-void

    :catch_e7
    move-exception p1

    .line 629
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "fails to add a new PasspointConfiguration: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0x16

    .line 630
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 615
    :cond_ff
    :goto_ff
    const-string p1, "fails to retrieve trust root certificate for Remediation"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 600
    :cond_108
    :goto_108
    const-string p1, "fails to retrieve trust root certificate for AAA server"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0x15

    .line 601
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void
.end method

.method public start(Landroid/os/Handler;)V
    .registers 3

    .line 198
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mHandler:Landroid/os/Handler;

    .line 199
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectHandlerThread:Landroid/os/HandlerThread;

    if-nez p1, :cond_1f

    .line 200
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "RedirectListenerHandler"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectHandlerThread:Landroid/os/HandlerThread;

    .line 201
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 202
    new-instance p1, Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectStartStopHandler:Landroid/os/Handler;

    :cond_1f
    return-void
.end method

.method public startProvisioning(Landroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)V
    .registers 7

    .line 223
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    const-string v1, "PasspointProvisioningStateMachine"

    if-eqz v0, :cond_1d

    .line 224
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "startProvisioning received in state="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    :cond_1d
    iget v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mState:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_33

    .line 228
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 229
    const-string v0, "State Machine needs to be reset before starting provisioning"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2f
    const/4 v0, 0x6

    .line 231
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    .line 233
    :cond_33
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mProvisioningCallback:Landroid/net/wifi/hotspot2/IProvisioningCallback;

    .line 234
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmLooper(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Landroid/os/Looper;

    move-result-object p2

    invoke-static {p2}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->createInstance(Landroid/os/Looper;)Lcom/android/server/wifi/hotspot2/soap/RedirectListener;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mRedirectListener:Lcom/android/server/wifi/hotspot2/soap/RedirectListener;

    if-nez p2, :cond_49

    const/16 p1, 0xc

    .line 237
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 242
    :cond_49
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuServerConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->canValidateServer()Z

    move-result p2

    if-nez p2, :cond_5f

    .line 243
    const-string p1, "Provisioning is not possible"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x7

    .line 244
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    :cond_5f
    const/4 p2, 0x2

    .line 250
    :try_start_60
    new-instance v0, Ljava/net/URL;

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/OsuProvider;->getServerUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_6d
    .catch Ljava/net/MalformedURLException; {:try_start_60 .. :try_end_6d} :catch_e2

    .line 256
    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mServerUrl:Ljava/net/URL;

    .line 257
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mOsuProvider:Landroid/net/wifi/hotspot2/OsuProvider;

    .line 258
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/OsuProvider;->getOsuSsid()Landroid/net/wifi/WifiSsid;

    move-result-object p1

    if-nez p1, :cond_91

    .line 260
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmWifiManager(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Landroid/net/wifi/WifiManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object p1

    .line 261
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mOsuProvider:Landroid/net/wifi/hotspot2/OsuProvider;

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->getBestMatchingOsuProvider(Ljava/util/List;Landroid/net/wifi/hotspot2/OsuProvider;)Landroid/net/wifi/hotspot2/OsuProvider;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mOsuProvider:Landroid/net/wifi/hotspot2/OsuProvider;

    if-nez p1, :cond_91

    const/16 p1, 0x17

    .line 263
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    .line 270
    :cond_91
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuNetworkConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuNetworkCallbacks(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->setEventCallback(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;)V

    .line 273
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuServerConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmCurrentSessionId(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)I

    move-result v3

    add-int/2addr v3, v2

    invoke-static {v1, v3}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fputmCurrentSessionId(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;I)V

    invoke-direct {v0, v1, v3}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;-><init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;I)V

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->setEventCallback(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;)V

    .line 275
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmOsuNetworkConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mOsuProvider:Landroid/net/wifi/hotspot2/OsuProvider;

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/OsuProvider;->getOsuSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mOsuProvider:Landroid/net/wifi/hotspot2/OsuProvider;

    .line 276
    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/OsuProvider;->getNetworkAccessIdentifier()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->mOsuProvider:Landroid/net/wifi/hotspot2/OsuProvider;

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/OsuProvider;->getFriendlyName()Ljava/lang/String;

    move-result-object v3

    .line 275
    invoke-virtual {p1, v0, v1, v3}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->connect(Landroid/net/wifi/WifiSsid;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_da

    .line 277
    invoke-direct {p0, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void

    :cond_da
    const/4 p1, 0x0

    .line 280
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->invokeProvisioningCallback(II)V

    .line 282
    invoke-direct {p0, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->changeState(I)V

    return-void

    .line 252
    :catch_e2
    const-string p1, "Invalid Server URL"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    invoke-direct {p0, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->resetStateMachineForFailure(I)V

    return-void
.end method
