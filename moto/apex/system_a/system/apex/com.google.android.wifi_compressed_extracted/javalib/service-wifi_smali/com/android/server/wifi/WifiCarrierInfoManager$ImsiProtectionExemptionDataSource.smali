.class Lcom/android/server/wifi/WifiCarrierInfoManager$ImsiProtectionExemptionDataSource;
.super Ljava/lang/Object;
.source "WifiCarrierInfoManager.java"

# interfaces
.implements Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiCarrierInfoManager;)V
    .registers 2

    .line 417
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$ImsiProtectionExemptionDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiCarrierInfoManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager$ImsiProtectionExemptionDataSource;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager;)V

    return-void
.end method


# virtual methods
.method public fromDeserialized(Ljava/util/Map;)V
    .registers 3

    .line 428
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$ImsiProtectionExemptionDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmImsiPrivacyProtectionExemptionMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 429
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$ImsiProtectionExemptionDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmImsiPrivacyProtectionExemptionMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 430
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$ImsiProtectionExemptionDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fputmUserDataLoaded(Lcom/android/server/wifi/WifiCarrierInfoManager;Z)V

    return-void
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 441
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$ImsiProtectionExemptionDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmHasNewUserDataToSerialize(Lcom/android/server/wifi/WifiCarrierInfoManager;)Z

    move-result p0

    return p0
.end method

.method public reset()V
    .registers 3

    .line 435
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$ImsiProtectionExemptionDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fputmUserDataLoaded(Lcom/android/server/wifi/WifiCarrierInfoManager;Z)V

    .line 436
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$ImsiProtectionExemptionDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmImsiPrivacyProtectionExemptionMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public toSerialize()Ljava/util/Map;
    .registers 3

    .line 422
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$ImsiProtectionExemptionDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fputmHasNewUserDataToSerialize(Lcom/android/server/wifi/WifiCarrierInfoManager;Z)V

    .line 423
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$ImsiProtectionExemptionDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmImsiPrivacyProtectionExemptionMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method
