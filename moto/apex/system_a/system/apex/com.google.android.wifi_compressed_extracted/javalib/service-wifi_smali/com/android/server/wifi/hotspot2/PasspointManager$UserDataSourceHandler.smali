.class Lcom/android/server/wifi/hotspot2/PasspointManager$UserDataSourceHandler;
.super Ljava/lang/Object;
.source "PasspointManager.java"

# interfaces
.implements Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData$DataSource;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointManager;)V
    .registers 2

    .line 209
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$UserDataSourceHandler;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/hotspot2/PasspointManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager$UserDataSourceHandler;-><init>(Lcom/android/server/wifi/hotspot2/PasspointManager;)V

    return-void
.end method


# virtual methods
.method public getProviders()Ljava/util/List;
    .registers 3

    .line 212
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 213
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$UserDataSourceHandler;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$fgetmProviders(Lcom/android/server/wifi/hotspot2/PasspointManager;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 214
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_29
    return-object v0
.end method

.method public setProviders(Ljava/util/List;)V
    .registers 5

    .line 221
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$UserDataSourceHandler;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$fgetmProviders(Lcom/android/server/wifi/hotspot2/PasspointManager;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 222
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_47

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    .line 223
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$UserDataSourceHandler;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {v1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointManager;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->enableVerboseLogging(Z)V

    .line 224
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$UserDataSourceHandler;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {v1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$fgetmProviders(Lcom/android/server/wifi/hotspot2/PasspointManager;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getPackageName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d

    .line 226
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$UserDataSourceHandler;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 227
    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getCreatorUid()I

    move-result v0

    .line 226
    invoke-static {v1, v2, v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$mstartTrackingAppOpsChange(Lcom/android/server/wifi/hotspot2/PasspointManager;Ljava/lang/String;I)V

    goto :goto_d

    :cond_47
    return-void
.end method
