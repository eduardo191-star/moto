.class public Lcom/android/server/wifi/hotspot2/PasspointEventHandler;
.super Ljava/lang/Object;
.source "PasspointEventHandler.java"


# instance fields
.field private final mCallbacks:Lcom/android/server/wifi/hotspot2/PasspointEventHandler$Callbacks;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/hotspot2/PasspointEventHandler$Callbacks;)V
    .registers 3

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 72
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->mCallbacks:Lcom/android/server/wifi/hotspot2/PasspointEventHandler$Callbacks;

    return-void
.end method

.method private static buildAnqpIdSet(Ljava/util/List;)Landroid/util/Pair;
    .registers 5

    .line 157
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 158
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 159
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    .line 160
    invoke-static {v2}, Lcom/android/server/wifi/hotspot2/anqp/Constants;->getANQPElementID(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_24

    .line 162
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 164
    :cond_24
    invoke-static {v2}, Lcom/android/server/wifi/hotspot2/anqp/Constants;->getHS20ElementID(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;)Ljava/lang/Integer;

    move-result-object v2

    .line 165
    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 168
    :cond_2c
    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public notifyANQPDone(Lcom/android/server/wifi/hotspot2/AnqpEvent;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    .line 125
    :cond_3
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->mCallbacks:Lcom/android/server/wifi/hotspot2/PasspointEventHandler$Callbacks;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/AnqpEvent;->getBssid()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/AnqpEvent;->getElements()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p0, v0, v1, p1}, Lcom/android/server/wifi/hotspot2/PasspointEventHandler$Callbacks;->onANQPResponse(JLjava/util/Map;)V

    return-void
.end method

.method public notifyIconDone(Lcom/android/server/wifi/hotspot2/IconEvent;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 136
    :cond_3
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->mCallbacks:Lcom/android/server/wifi/hotspot2/PasspointEventHandler$Callbacks;

    .line 137
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/IconEvent;->getBSSID()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/IconEvent;->getFileName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/IconEvent;->getData()[B

    move-result-object p1

    .line 136
    invoke-interface {p0, v0, v1, v2, p1}, Lcom/android/server/wifi/hotspot2/PasspointEventHandler$Callbacks;->onIconResponse(JLjava/lang/String;[B)V

    return-void
.end method

.method public notifyWnmFrameReceived(Lcom/android/server/wifi/hotspot2/WnmData;)V
    .registers 2

    .line 146
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->mCallbacks:Lcom/android/server/wifi/hotspot2/PasspointEventHandler$Callbacks;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointEventHandler$Callbacks;->onWnmFrameReceived(Lcom/android/server/wifi/hotspot2/WnmData;)V

    return-void
.end method

.method public requestANQP(JLjava/util/List;)Z
    .registers 7

    .line 82
    invoke-static {p3}, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->buildAnqpIdSet(Ljava/util/List;)Landroid/util/Pair;

    move-result-object p3

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-eqz v0, :cond_59

    if-nez p3, :cond_e

    goto :goto_59

    .line 84
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p0

    .line 85
    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/util/Set;

    iget-object p3, p3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p3, Ljava/util/Set;

    .line 84
    invoke-interface {p0, v0, v2, p3}, Lcom/android/server/wifi/ClientMode;->requestAnqp(Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)Z

    move-result p0

    const-string p3, "PasspointEventHandler"

    if-nez p0, :cond_42

    .line 86
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "ANQP failed on "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 89
    :cond_42
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "ANQP initiated on "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_59
    :goto_59
    return v1
.end method

.method public requestIcon(JLjava/lang/String;)Z
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-eqz v0, :cond_1c

    if-nez p3, :cond_9

    goto :goto_1c

    .line 112
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p0

    .line 113
    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, p3}, Lcom/android/server/wifi/ClientMode;->requestIcon(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1c
    :goto_1c
    const/4 p0, 0x0

    return p0
.end method

.method public requestVenueUrlAnqp(J)Z
    .registers 5

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 100
    :cond_8
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p0

    .line 101
    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->requestVenueUrlAnqp(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
