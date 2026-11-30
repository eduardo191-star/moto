.class public Lcom/android/server/wifi/WifiRoamingConfigStore;
.super Ljava/lang/Object;
.source "WifiRoamingConfigStore.java"


# instance fields
.field private final mDeviceAdminRoamingPolicies:Ljava/util/Map;

.field private mHasNewDataToSerialize:Z

.field private final mNonAdminRoamingPolicies:Ljava/util/Map;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDeviceAdminRoamingPolicies(Lcom/android/server/wifi/WifiRoamingConfigStore;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mDeviceAdminRoamingPolicies:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHasNewDataToSerialize(Lcom/android/server/wifi/WifiRoamingConfigStore;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mHasNewDataToSerialize:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNonAdminRoamingPolicies(Lcom/android/server/wifi/WifiRoamingConfigStore;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mNonAdminRoamingPolicies:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmHasNewDataToSerialize(Lcom/android/server/wifi/WifiRoamingConfigStore;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mHasNewDataToSerialize:Z

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;)V
    .registers 4

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mDeviceAdminRoamingPolicies:Ljava/util/Map;

    .line 52
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mNonAdminRoamingPolicies:Ljava/util/Map;

    const/4 v0, 0x0

    .line 54
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mHasNewDataToSerialize:Z

    .line 58
    iput-object p1, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 60
    new-instance p1, Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;-><init>(Lcom/android/server/wifi/WifiRoamingConfigStore;Lcom/android/server/wifi/WifiRoamingConfigStore-IA;)V

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiConfigStore;->registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z

    return-void
.end method

.method private triggerSaveToStore()V
    .registers 2

    const/4 v0, 0x1

    .line 67
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mHasNewDataToSerialize:Z

    .line 68
    iget-object p0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return-void
.end method


# virtual methods
.method public addRoamingMode(Ljava/lang/String;IZ)V
    .registers 4

    if-eqz p3, :cond_c

    .line 81
    iget-object p3, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mDeviceAdminRoamingPolicies:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_15

    .line 83
    :cond_c
    iget-object p3, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mNonAdminRoamingPolicies:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    :goto_15
    invoke-direct {p0}, Lcom/android/server/wifi/WifiRoamingConfigStore;->triggerSaveToStore()V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 141
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 142
    const-string p1, "Dump of WifiRoamingConfigStore"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 143
    const-string p1, "DEVICE_ADMIN_POLICIES"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 144
    iget-object p1, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mDeviceAdminRoamingPolicies:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_17
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    const-string v0, "="

    if-eqz p3, :cond_39

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map$Entry;

    .line 145
    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 146
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 147
    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_17

    .line 149
    :cond_39
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 150
    const-string p1, "NON_ADMIN_POLICIES"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 151
    iget-object p0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mNonAdminRoamingPolicies:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_6b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 152
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 153
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 154
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_4b

    :cond_6b
    return-void
.end method

.method public getPerSsidRoamingModes(Z)Ljava/util/Map;
    .registers 3

    .line 128
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    if-eqz p1, :cond_d

    .line 130
    iget-object p0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mDeviceAdminRoamingPolicies:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object v0

    .line 132
    :cond_d
    iget-object p0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mNonAdminRoamingPolicies:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object v0
.end method

.method public getRoamingMode(Ljava/lang/String;)I
    .registers 5

    .line 112
    iget-object v0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mDeviceAdminRoamingPolicies:Ljava/util/Map;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_25

    .line 114
    iget-object p0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mNonAdminRoamingPolicies:Ljava/util/Map;

    const/4 v0, 0x1

    .line 115
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 114
    invoke-interface {p0, p1, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_25
    return v0
.end method

.method public removeRoamingMode(Ljava/lang/String;Z)V
    .registers 3

    if-eqz p2, :cond_8

    .line 96
    iget-object p2, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mDeviceAdminRoamingPolicies:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    .line 98
    :cond_8
    iget-object p2, p0, Lcom/android/server/wifi/WifiRoamingConfigStore;->mNonAdminRoamingPolicies:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    :goto_d
    invoke-direct {p0}, Lcom/android/server/wifi/WifiRoamingConfigStore;->triggerSaveToStore()V

    return-void
.end method
