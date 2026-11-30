.class public Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;
.super Ljava/lang/Object;
.source "WifiSettingsConfigStore.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigStore$StoreData;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiSettingsConfigStore;)V
    .registers 2

    .line 753
    iput-object p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;->this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    if-nez p1, :cond_8

    .line 781
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;->this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-static {p0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$mmigrateFromSettingsIfNeeded(Lcom/android/server/wifi/WifiSettingsConfigStore;)V

    return-void

    .line 784
    :cond_8
    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiSettingsConfigStore;->deserializeSettingsData(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_31

    .line 786
    iget-object p2, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;->this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-static {p2}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiSettingsConfigStore;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    .line 787
    :try_start_15
    iget-object p3, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;->this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-static {p3}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$fgetmSettings(Lcom/android/server/wifi/WifiSettingsConfigStore;)Ljava/util/Map;

    move-result-object p3

    invoke-interface {p3, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 789
    iget-object p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;->this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-static {p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/WifiSettingsConfigStore;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 797
    iget-object p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;->this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-static {}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$sfgetsKeys()Ljava/util/ArrayList;

    move-result-object p3

    invoke-static {p1, p3}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$minvokeListenersForKeys(Lcom/android/server/wifi/WifiSettingsConfigStore;Ljava/lang/Iterable;)V

    .line 800
    monitor-exit p2

    goto :goto_31

    :catchall_2e
    move-exception p0

    monitor-exit p2
    :try_end_30
    .catchall {:try_start_15 .. :try_end_30} :catchall_2e

    throw p0

    .line 803
    :cond_31
    :goto_31
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;->this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-static {p0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/WifiSettingsConfigStore;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    return-void
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 830
    const-string p0, "Settings"

    return-object p0
.end method

.method public getStoreFileId()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 825
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;->this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-static {p0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$fgetmHasNewSharedStoreDataToSerialize(Lcom/android/server/wifi/WifiSettingsConfigStore;)Z

    move-result p0

    return p0
.end method

.method public resetData()V
    .registers 3

    .line 812
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;->this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-static {v0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiSettingsConfigStore;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 813
    :try_start_7
    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;->this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-static {v1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$fgetmSettings(Lcom/android/server/wifi/WifiSettingsConfigStore;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 815
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;->this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-static {p0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/WifiSettingsConfigStore;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 820
    monitor-exit v0

    return-void

    :catchall_17
    move-exception p0

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_17

    throw p0
.end method

.method public serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 4

    .line 758
    iget-object p2, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;->this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-static {p2}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiSettingsConfigStore;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    .line 760
    :try_start_7
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;->this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-static {v0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/WifiSettingsConfigStore;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 768
    const-string v0, "Values"

    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;->this$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-static {p0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$fgetmSettings(Lcom/android/server/wifi/WifiSettingsConfigStore;)Ljava/util/Map;

    move-result-object p0

    invoke-static {p1, v0, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 770
    monitor-exit p2

    return-void

    :catchall_19
    move-exception p0

    monitor-exit p2
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_19

    throw p0
.end method
