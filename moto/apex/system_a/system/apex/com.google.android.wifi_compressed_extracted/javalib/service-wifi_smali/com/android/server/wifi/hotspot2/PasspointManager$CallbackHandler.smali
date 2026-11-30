.class Lcom/android/server/wifi/hotspot2/PasspointManager$CallbackHandler;
.super Ljava/lang/Object;
.source "PasspointManager.java"

# interfaces
.implements Lcom/android/server/wifi/hotspot2/PasspointEventHandler$Callbacks;


# instance fields
.field private final mContext:Landroid/content/Context;

.field final synthetic this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointManager;Landroid/content/Context;)V
    .registers 3

    .line 159
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$CallbackHandler;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 160
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$CallbackHandler;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onANQPResponse(JLjava/util/Map;)V
    .registers 11

    .line 166
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$CallbackHandler;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointManager;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_59

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "ANQP response received from BSSID "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 168
    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - List of ANQP elements:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 167
    const-string v2, "PasspointManager"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p3, :cond_59

    .line 171
    invoke-interface {p3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v3, v1

    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_59

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    .line 172
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "#"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v3, v6

    goto :goto_30

    .line 177
    :cond_59
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$CallbackHandler;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$fgetmAnqpRequestManager(Lcom/android/server/wifi/hotspot2/PasspointManager;)Lcom/android/server/wifi/hotspot2/ANQPRequestManager;

    move-result-object v0

    if-eqz p3, :cond_62

    const/4 v1, 0x1

    .line 178
    :cond_62
    invoke-virtual {v0, p1, p2, v1}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->onRequestCompleted(JZ)Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;

    move-result-object p1

    if-eqz p3, :cond_85

    if-nez p1, :cond_6b

    goto :goto_85

    .line 185
    :cond_6b
    sget-object p2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPVenueUrl:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-interface {p3, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7c

    .line 187
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$CallbackHandler;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {p2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/hotspot2/PasspointManager;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiMetrics;->incrementTotalNumberOfPasspointConnectionsWithVenueUrl()V

    .line 191
    :cond_7c
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$CallbackHandler;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$fgetmAnqpCache(Lcom/android/server/wifi/hotspot2/PasspointManager;)Lcom/android/server/wifi/hotspot2/AnqpCache;

    move-result-object p0

    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/hotspot2/AnqpCache;->addOrUpdateEntry(Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;Ljava/util/Map;)V

    :cond_85
    :goto_85
    return-void
.end method

.method public onIconResponse(JLjava/lang/String;[B)V
    .registers 5

    .line 0
    return-void
.end method

.method public onWnmFrameReceived(Lcom/android/server/wifi/hotspot2/WnmData;)V
    .registers 2

    .line 0
    return-void
.end method
