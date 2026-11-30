.class Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;
.super Ljava/lang/Object;
.source "WifiNetworkFactory.java"

# interfaces
.implements Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkFactory;


# direct methods
.method public static synthetic $r8$lambda$QD18oUVei_A_BYSpnmUkUPFurIg(Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;Ljava/lang/String;Ljava/util/Set;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;->lambda$fromDeserialized$0(Ljava/lang/String;Ljava/util/Set;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 2

    .line 476
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;)V

    return-void
.end method

.method private synthetic lambda$fromDeserialized$0(Ljava/lang/String;Ljava/util/Set;)V
    .registers 4

    .line 487
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedAccessPointMap:Ljava/util/Map;

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0, p2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public fromDeserialized(Ljava/util/Map;)V
    .registers 3

    .line 486
    new-instance v0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;)V

    invoke-interface {p1, v0}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    return-void
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 497
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmHasNewDataToSerialize(Lcom/android/server/wifi/WifiNetworkFactory;)Z

    move-result p0

    return p0
.end method

.method public reset()V
    .registers 1

    .line 492
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedAccessPointMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public toSerialize()Ljava/util/Map;
    .registers 3

    .line 480
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fputmHasNewDataToSerialize(Lcom/android/server/wifi/WifiNetworkFactory;Z)V

    .line 481
    new-instance v0, Ljava/util/HashMap;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedAccessPointMap:Ljava/util/Map;

    invoke-direct {v0, p0}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    return-object v0
.end method
