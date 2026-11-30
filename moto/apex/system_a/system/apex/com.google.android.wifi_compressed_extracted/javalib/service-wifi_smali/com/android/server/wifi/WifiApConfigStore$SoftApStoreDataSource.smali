.class Lcom/android/server/wifi/WifiApConfigStore$SoftApStoreDataSource;
.super Ljava/lang/Object;
.source "WifiApConfigStore.java"

# interfaces
.implements Lcom/android/server/wifi/SoftApStoreData$DataSource;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiApConfigStore;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiApConfigStore;)V
    .registers 2

    .line 118
    iput-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore$SoftApStoreDataSource;->this$0:Lcom/android/server/wifi/WifiApConfigStore;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiApConfigStore;Lcom/android/server/wifi/WifiApConfigStore-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiApConfigStore$SoftApStoreDataSource;-><init>(Lcom/android/server/wifi/WifiApConfigStore;)V

    return-void
.end method


# virtual methods
.method public fromDeserialized(Landroid/net/wifi/SoftApConfiguration;)V
    .registers 4

    .line 126
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPersistentRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object v0

    if-nez v0, :cond_c

    .line 127
    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore$SoftApStoreDataSource;->this$0:Lcom/android/server/wifi/WifiApConfigStore;

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiApConfigStore;->-$$Nest$mupdatePersistentRandomizedMacAddress(Lcom/android/server/wifi/WifiApConfigStore;Landroid/net/wifi/SoftApConfiguration;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1

    .line 129
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore$SoftApStoreDataSource;->this$0:Lcom/android/server/wifi/WifiApConfigStore;

    new-instance v1, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v1, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    invoke-virtual {v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiApConfigStore;->-$$Nest$fputmPersistentWifiApConfig(Lcom/android/server/wifi/WifiApConfigStore;Landroid/net/wifi/SoftApConfiguration;)V

    .line 130
    iget-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore$SoftApStoreDataSource;->this$0:Lcom/android/server/wifi/WifiApConfigStore;

    invoke-static {p1}, Lcom/android/server/wifi/WifiApConfigStore;->-$$Nest$fgetmPersistentWifiApConfig(Lcom/android/server/wifi/WifiApConfigStore;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_37

    .line 131
    iget-object p0, p0, Lcom/android/server/wifi/WifiApConfigStore$SoftApStoreDataSource;->this$0:Lcom/android/server/wifi/WifiApConfigStore;

    invoke-static {p0}, Lcom/android/server/wifi/WifiApConfigStore;->-$$Nest$fgetmPersistentWifiApConfig(Lcom/android/server/wifi/WifiApConfigStore;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiApConfigStore;->-$$Nest$fputmLastConfiguredPassphrase(Lcom/android/server/wifi/WifiApConfigStore;Ljava/lang/String;)V

    :cond_37
    return-void
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 145
    iget-object p0, p0, Lcom/android/server/wifi/WifiApConfigStore$SoftApStoreDataSource;->this$0:Lcom/android/server/wifi/WifiApConfigStore;

    invoke-static {p0}, Lcom/android/server/wifi/WifiApConfigStore;->-$$Nest$fgetmHasNewDataToSerialize(Lcom/android/server/wifi/WifiApConfigStore;)Z

    move-result p0

    return p0
.end method

.method public reset()V
    .registers 2

    .line 140
    iget-object p0, p0, Lcom/android/server/wifi/WifiApConfigStore$SoftApStoreDataSource;->this$0:Lcom/android/server/wifi/WifiApConfigStore;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiApConfigStore;->-$$Nest$fputmPersistentWifiApConfig(Lcom/android/server/wifi/WifiApConfigStore;Landroid/net/wifi/SoftApConfiguration;)V

    return-void
.end method

.method public toSerialize()Landroid/net/wifi/SoftApConfiguration;
    .registers 3

    .line 121
    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore$SoftApStoreDataSource;->this$0:Lcom/android/server/wifi/WifiApConfigStore;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiApConfigStore;->-$$Nest$fputmHasNewDataToSerialize(Lcom/android/server/wifi/WifiApConfigStore;Z)V

    .line 122
    iget-object p0, p0, Lcom/android/server/wifi/WifiApConfigStore$SoftApStoreDataSource;->this$0:Lcom/android/server/wifi/WifiApConfigStore;

    invoke-static {p0}, Lcom/android/server/wifi/WifiApConfigStore;->-$$Nest$fgetmPersistentWifiApConfig(Lcom/android/server/wifi/WifiApConfigStore;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    return-object p0
.end method
