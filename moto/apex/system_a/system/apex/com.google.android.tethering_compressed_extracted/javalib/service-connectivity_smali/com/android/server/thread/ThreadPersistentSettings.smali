.class public Lcom/android/server/thread/ThreadPersistentSettings;
.super Ljava/lang/Object;
.source "ThreadPersistentSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/thread/ThreadPersistentSettings$Key;
    }
.end annotation


# static fields
.field private static final KEY_CONFIG_BORDER_ROUTER_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

.field private static final KEY_CONFIG_DHCP6_PD_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

.field private static final KEY_CONFIG_NAT64_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

.field public static final KEY_COUNTRY_CODE:Lcom/android/server/thread/ThreadPersistentSettings$Key;

.field public static final KEY_THREAD_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

.field public static final KEY_THREAD_ENABLED_IN_AIRPLANE_MODE:Lcom/android/server/thread/ThreadPersistentSettings$Key;

.field private static final LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;


# instance fields
.field private final mAtomicFile:Landroid/util/AtomicFile;

.field private final mDefaultValues:Ljava/util/Map;

.field private final mLock:Ljava/lang/Object;

.field private final mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

.field private final mSettings:Landroid/os/PersistableBundle;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 53
    const-string v0, "ThreadPersistentSettings"

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkLogger;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    sput-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 71
    new-instance v0, Lcom/android/server/thread/ThreadPersistentSettings$Key;

    const-string v1, "thread_enabled"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/thread/ThreadPersistentSettings$Key;-><init>(Ljava/lang/String;Lcom/android/server/thread/ThreadPersistentSettings-IA;)V

    sput-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_THREAD_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    .line 77
    new-instance v0, Lcom/android/server/thread/ThreadPersistentSettings$Key;

    const-string v1, "config_border_router_enabled"

    invoke-direct {v0, v1, v2}, Lcom/android/server/thread/ThreadPersistentSettings$Key;-><init>(Ljava/lang/String;Lcom/android/server/thread/ThreadPersistentSettings-IA;)V

    sput-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_CONFIG_BORDER_ROUTER_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    .line 81
    new-instance v0, Lcom/android/server/thread/ThreadPersistentSettings$Key;

    const-string v1, "config_nat64_enabled"

    invoke-direct {v0, v1, v2}, Lcom/android/server/thread/ThreadPersistentSettings$Key;-><init>(Ljava/lang/String;Lcom/android/server/thread/ThreadPersistentSettings-IA;)V

    sput-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_CONFIG_NAT64_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    .line 86
    new-instance v0, Lcom/android/server/thread/ThreadPersistentSettings$Key;

    const-string v1, "config_dhcp6_pd_enabled"

    invoke-direct {v0, v1, v2}, Lcom/android/server/thread/ThreadPersistentSettings$Key;-><init>(Ljava/lang/String;Lcom/android/server/thread/ThreadPersistentSettings-IA;)V

    sput-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_CONFIG_DHCP6_PD_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    .line 94
    new-instance v0, Lcom/android/server/thread/ThreadPersistentSettings$Key;

    const-string v1, "thread_enabled_in_airplane_mode"

    invoke-direct {v0, v1, v2}, Lcom/android/server/thread/ThreadPersistentSettings$Key;-><init>(Ljava/lang/String;Lcom/android/server/thread/ThreadPersistentSettings-IA;)V

    sput-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_THREAD_ENABLED_IN_AIRPLANE_MODE:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    .line 98
    new-instance v0, Lcom/android/server/thread/ThreadPersistentSettings$Key;

    const-string v1, "thread_country_code"

    invoke-direct {v0, v1, v2}, Lcom/android/server/thread/ThreadPersistentSettings$Key;-><init>(Ljava/lang/String;Lcom/android/server/thread/ThreadPersistentSettings-IA;)V

    sput-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_COUNTRY_CODE:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    return-void
.end method

.method constructor <init>(Landroid/util/AtomicFile;Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;)V
    .registers 5

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mLock:Ljava/lang/Object;

    .line 105
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mDefaultValues:Ljava/util/Map;

    .line 107
    new-instance v1, Landroid/os/PersistableBundle;

    invoke-direct {v1}, Landroid/os/PersistableBundle;-><init>()V

    iput-object v1, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    .line 120
    iput-object p1, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mAtomicFile:Landroid/util/AtomicFile;

    .line 121
    iput-object p2, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    .line 123
    sget-object p0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_THREAD_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings$Key;->key:Ljava/lang/String;

    .line 125
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f05000a

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 123
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    sget-object p0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_CONFIG_BORDER_ROUTER_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings$Key;->key:Ljava/lang/String;

    .line 128
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f050008

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 126
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    sget-object p0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_CONFIG_NAT64_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings$Key;->key:Ljava/lang/String;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    sget-object p0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_CONFIG_DHCP6_PD_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings$Key;->key:Ljava/lang/String;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    sget-object p0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_THREAD_ENABLED_IN_AIRPLANE_MODE:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings$Key;->key:Ljava/lang/String;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    sget-object p0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_COUNTRY_CODE:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings$Key;->key:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private getObject(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    .line 162
    const-string v0, "Unsupported type "

    iget-object v1, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mLock:Ljava/lang/Object;

    monitor-enter v1

    if-nez p2, :cond_12

    .line 164
    :try_start_7
    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_72

    :catchall_f
    move-exception p0

    goto/16 :goto_8a

    .line 165
    :cond_12
    instance-of v2, p2, Ljava/lang/Boolean;

    if-eqz v2, :cond_27

    .line 166
    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    goto :goto_72

    .line 167
    :cond_27
    instance-of v2, p2, Ljava/lang/Integer;

    if-eqz v2, :cond_3c

    .line 168
    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_72

    .line 169
    :cond_3c
    instance-of v2, p2, Ljava/lang/Long;

    if-eqz v2, :cond_51

    .line 170
    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    goto :goto_72

    .line 171
    :cond_51
    instance-of v2, p2, Ljava/lang/Double;

    if-eqz v2, :cond_66

    .line 172
    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    goto :goto_72

    .line 173
    :cond_66
    instance-of v2, p2, Ljava/lang/String;

    if-eqz v2, :cond_74

    .line 174
    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 178
    :goto_72
    monitor-exit v1

    return-object p0

    .line 176
    :cond_74
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 178
    :goto_8a
    monitor-exit v1
    :try_end_8b
    .catchall {:try_start_7 .. :try_end_8b} :catchall_f

    throw p0
.end method

.method private static getOrCreateThreadNetworkDir()Ljava/io/File;
    .registers 3

    .line 321
    const-string v0, "com.android.tethering"

    .line 322
    invoke-static {v0}, Landroid/content/ApexEnvironment;->getApexEnvironment(Ljava/lang/String;)Landroid/content/ApexEnvironment;

    move-result-object v0

    .line 323
    invoke-virtual {v0}, Landroid/content/ApexEnvironment;->getDeviceProtectedDataDir()Ljava/io/File;

    move-result-object v0

    .line 324
    new-instance v1, Ljava/io/File;

    const-string v2, "thread"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 326
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_25

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_25

    .line 329
    :cond_1e
    const-string v0, "Cannot write into thread network data directory: "

    invoke-static {v0, v1}, Lcom/android/server/thread/ThreadPersistentSettings$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v0, 0x0

    return-object v0

    :cond_25
    :goto_25
    return-object v1
.end method

.method public static newInstance(Landroid/content/Context;)Lcom/android/server/thread/ThreadPersistentSettings;
    .registers 6

    .line 113
    new-instance v0, Lcom/android/server/thread/ThreadPersistentSettings;

    new-instance v1, Landroid/util/AtomicFile;

    new-instance v2, Ljava/io/File;

    .line 114
    invoke-static {}, Lcom/android/server/thread/ThreadPersistentSettings;->getOrCreateThreadNetworkDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "ThreadPersistentSettings.xml"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-direct {v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v1, v2}, Lcom/android/server/thread/ThreadPersistentSettings;-><init>(Landroid/util/AtomicFile;Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;)V

    return-object v0
.end method

.method private putObject(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 7

    .line 141
    const-string v0, "Unsupported type "

    iget-object v1, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mLock:Ljava/lang/Object;

    monitor-enter v1

    if-nez p2, :cond_10

    .line 143
    :try_start_7
    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5b

    :catchall_e
    move-exception p0

    goto :goto_73

    .line 144
    :cond_10
    instance-of v2, p2, Ljava/lang/Boolean;

    if-eqz v2, :cond_20

    .line 145
    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_5b

    .line 146
    :cond_20
    instance-of v2, p2, Ljava/lang/Integer;

    if-eqz v2, :cond_30

    .line 147
    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    goto :goto_5b

    .line 148
    :cond_30
    instance-of v2, p2, Ljava/lang/Long;

    if-eqz v2, :cond_40

    .line 149
    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    goto :goto_5b

    .line 150
    :cond_40
    instance-of v2, p2, Ljava/lang/Double;

    if-eqz v2, :cond_50

    .line 151
    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    goto :goto_5b

    .line 152
    :cond_50
    instance-of v2, p2, Ljava/lang/String;

    if-eqz v2, :cond_5d

    .line 153
    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    :goto_5b
    monitor-exit v1

    return-void

    .line 155
    :cond_5d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 157
    :goto_73
    monitor-exit v1
    :try_end_74
    .catchall {:try_start_7 .. :try_end_74} :catchall_e

    throw p0
.end method

.method private static readFromAtomicFile(Landroid/util/AtomicFile;)[B
    .registers 6

    .line 280
    :try_start_0
    invoke-virtual {p0}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_2b

    .line 282
    :try_start_4
    invoke-virtual {p0}, Ljava/io/FileInputStream;->available()I

    move-result v0

    .line 283
    new-array v0, v0, [B

    const/4 v1, 0x0

    move v2, v1

    .line 285
    :cond_c
    :goto_c
    array-length v3, v0

    sub-int/2addr v3, v2

    invoke-virtual {p0, v0, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_29

    if-gtz v3, :cond_18

    .line 298
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V

    return-object v0

    :cond_18
    add-int/2addr v2, v3

    .line 290
    :try_start_19
    invoke-virtual {p0}, Ljava/io/FileInputStream;->available()I

    move-result v3

    .line 291
    array-length v4, v0

    sub-int/2addr v4, v2

    if-le v3, v4, :cond_c

    add-int/2addr v3, v2

    .line 292
    new-array v3, v3, [B

    .line 293
    invoke-static {v0, v1, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_27
    .catchall {:try_start_19 .. :try_end_27} :catchall_29

    move-object v0, v3

    goto :goto_c

    :catchall_29
    move-exception v0

    goto :goto_2d

    :catchall_2b
    move-exception v0

    const/4 p0, 0x0

    :goto_2d
    if-eqz p0, :cond_32

    .line 298
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V

    .line 299
    :cond_32
    throw v0
.end method

.method private readFromStoreFile()V
    .registers 5

    .line 254
    const-string v0, "Reading from store file: "

    :try_start_2
    iget-object v1, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_5} :catch_4a
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_41

    .line 255
    :try_start_5
    sget-object v2, Lcom/android/server/thread/ThreadPersistentSettings;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v0}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 256
    iget-object v0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-static {v0}, Lcom/android/server/thread/ThreadPersistentSettings;->readFromAtomicFile(Landroid/util/AtomicFile;)[B

    move-result-object v0

    .line 257
    monitor-exit v1
    :try_end_23
    .catchall {:try_start_5 .. :try_end_23} :catchall_3e

    .line 258
    :try_start_23
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 259
    invoke-static {v1}, Landroid/os/PersistableBundle;->readFromStream(Ljava/io/InputStream;)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 261
    const-string v1, "version"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->remove(Ljava/lang/String;)V

    .line 262
    iget-object v1, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_34
    .catch Ljava/io/FileNotFoundException; {:try_start_23 .. :try_end_34} :catch_4a
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_34} :catch_41

    .line 263
    :try_start_34
    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->putAll(Landroid/os/PersistableBundle;)V

    .line 264
    monitor-exit v1

    return-void

    :catchall_3b
    move-exception p0

    monitor-exit v1
    :try_end_3d
    .catchall {:try_start_34 .. :try_end_3d} :catchall_3b

    :try_start_3d
    throw p0
    :try_end_3e
    .catch Ljava/io/FileNotFoundException; {:try_start_3d .. :try_end_3e} :catch_4a
    .catch Ljava/io/IOException; {:try_start_3d .. :try_end_3e} :catch_41

    :catchall_3e
    move-exception p0

    .line 257
    :try_start_3f
    monitor-exit v1
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

    :try_start_40
    throw p0
    :try_end_41
    .catch Ljava/io/FileNotFoundException; {:try_start_40 .. :try_end_41} :catch_4a
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_41} :catch_41

    :catch_41
    move-exception p0

    .line 268
    sget-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "Read from store file failed"

    invoke-virtual {v0, v1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_62

    :catch_4a
    move-exception p0

    .line 266
    sget-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No store file to read "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    :goto_62
    return-void
.end method

.method private static writeToAtomicFile(Landroid/util/AtomicFile;[B)V
    .registers 3

    .line 307
    :try_start_0
    invoke-virtual {p0}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_d

    .line 308
    :try_start_4
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 309
    invoke-virtual {p0, v0}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception p1

    goto :goto_f

    :catch_d
    move-exception p1

    const/4 v0, 0x0

    :goto_f
    if-eqz v0, :cond_14

    .line 312
    invoke-virtual {p0, v0}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 314
    :cond_14
    throw p1
.end method

.method private writeToStoreFile()V
    .registers 5

    .line 236
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 238
    iget-object v1, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_2d

    .line 239
    :try_start_8
    new-instance v2, Landroid/os/PersistableBundle;

    iget-object v3, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mSettings:Landroid/os/PersistableBundle;

    invoke-direct {v2, v3}, Landroid/os/PersistableBundle;-><init>(Landroid/os/PersistableBundle;)V

    .line 240
    monitor-exit v1
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_2a

    .line 241
    :try_start_10
    const-string v1, "version"

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 242
    invoke-virtual {v2, v0}, Landroid/os/PersistableBundle;->writeToStream(Ljava/io/OutputStream;)V

    .line 243
    iget-object v1, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_1c} :catch_2d

    .line 244
    :try_start_1c
    iget-object p0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/thread/ThreadPersistentSettings;->writeToAtomicFile(Landroid/util/AtomicFile;[B)V

    .line 245
    monitor-exit v1

    return-void

    :catchall_27
    move-exception p0

    monitor-exit v1
    :try_end_29
    .catchall {:try_start_1c .. :try_end_29} :catchall_27

    :try_start_29
    throw p0
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2a} :catch_2d

    :catchall_2a
    move-exception p0

    .line 240
    :try_start_2b
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    :try_start_2c
    throw p0
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_2d} :catch_2d

    :catch_2d
    move-exception p0

    .line 247
    sget-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "Write to store file failed"

    invoke-virtual {v0, v1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public get(Lcom/android/server/thread/ThreadPersistentSettings$Key;)Ljava/lang/Object;
    .registers 4

    .line 191
    iget-object v0, p0, Lcom/android/server/thread/ThreadPersistentSettings;->mDefaultValues:Ljava/util/Map;

    iget-object v1, p1, Lcom/android/server/thread/ThreadPersistentSettings$Key;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 192
    iget-object p1, p1, Lcom/android/server/thread/ThreadPersistentSettings$Key;->key:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/android/server/thread/ThreadPersistentSettings;->getObject(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getConfiguration()Landroid/net/thread/ThreadConfiguration;
    .registers 3

    .line 214
    new-instance v0, Landroid/net/thread/ThreadConfiguration$Builder;

    invoke-direct {v0}, Landroid/net/thread/ThreadConfiguration$Builder;-><init>()V

    sget-object v1, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_CONFIG_BORDER_ROUTER_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    .line 215
    invoke-virtual {p0, v1}, Lcom/android/server/thread/ThreadPersistentSettings;->get(Lcom/android/server/thread/ThreadPersistentSettings$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/thread/ThreadConfiguration$Builder;->setBorderRouterEnabled(Z)Landroid/net/thread/ThreadConfiguration$Builder;

    move-result-object v0

    sget-object v1, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_CONFIG_NAT64_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    .line 216
    invoke-virtual {p0, v1}, Lcom/android/server/thread/ThreadPersistentSettings;->get(Lcom/android/server/thread/ThreadPersistentSettings$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/thread/ThreadConfiguration$Builder;->setNat64Enabled(Z)Landroid/net/thread/ThreadConfiguration$Builder;

    move-result-object v0

    sget-object v1, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_CONFIG_DHCP6_PD_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    .line 217
    invoke-virtual {p0, v1}, Lcom/android/server/thread/ThreadPersistentSettings;->get(Lcom/android/server/thread/ThreadPersistentSettings$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-virtual {v0, p0}, Landroid/net/thread/ThreadConfiguration$Builder;->setDhcpv6PdEnabled(Z)Landroid/net/thread/ThreadConfiguration$Builder;

    move-result-object p0

    .line 218
    invoke-virtual {p0}, Landroid/net/thread/ThreadConfiguration$Builder;->build()Landroid/net/thread/ThreadConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public initialize()V
    .registers 1

    .line 137
    invoke-direct {p0}, Lcom/android/server/thread/ThreadPersistentSettings;->readFromStoreFile()V

    return-void
.end method

.method public put(Lcom/android/server/thread/ThreadPersistentSettings$Key;Ljava/lang/Object;)V
    .registers 3

    .line 184
    iget-object p1, p1, Lcom/android/server/thread/ThreadPersistentSettings$Key;->key:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadPersistentSettings;->putObject(Ljava/lang/String;Ljava/lang/Object;)V

    .line 185
    invoke-direct {p0}, Lcom/android/server/thread/ThreadPersistentSettings;->writeToStoreFile()V

    return-void
.end method

.method public putConfiguration(Landroid/net/thread/ThreadConfiguration;)Z
    .registers 4

    .line 202
    invoke-virtual {p0}, Lcom/android/server/thread/ThreadPersistentSettings;->getConfiguration()Landroid/net/thread/ThreadConfiguration;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/thread/ThreadConfiguration;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 205
    :cond_c
    sget-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_CONFIG_BORDER_ROUTER_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    invoke-virtual {p1}, Landroid/net/thread/ThreadConfiguration;->isBorderRouterEnabled()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/android/server/thread/ThreadPersistentSettings;->put(Lcom/android/server/thread/ThreadPersistentSettings$Key;Ljava/lang/Object;)V

    .line 206
    sget-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_CONFIG_NAT64_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    invoke-virtual {p1}, Landroid/net/thread/ThreadConfiguration;->isNat64Enabled()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/android/server/thread/ThreadPersistentSettings;->put(Lcom/android/server/thread/ThreadPersistentSettings$Key;Ljava/lang/Object;)V

    .line 207
    sget-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_CONFIG_DHCP6_PD_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    invoke-virtual {p1}, Landroid/net/thread/ThreadConfiguration;->isDhcpv6PdEnabled()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/thread/ThreadPersistentSettings;->put(Lcom/android/server/thread/ThreadPersistentSettings$Key;Ljava/lang/Object;)V

    .line 208
    invoke-direct {p0}, Lcom/android/server/thread/ThreadPersistentSettings;->writeToStoreFile()V

    const/4 p0, 0x1

    return p0
.end method
