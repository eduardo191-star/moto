.class public Lcom/android/server/uwb/UwbSettingsStore;
.super Ljava/lang/Object;
.source "UwbSettingsStore.java"


# static fields
.field public static final SETTINGS_CACHED_COUNTRY_CODE:Lcom/android/server/uwb/UwbSettingsStore$Key;

.field public static final SETTINGS_FIRST_TOGGLE_DONE:Lcom/android/server/uwb/UwbSettingsStore$Key;

.field public static final SETTINGS_LOG_MODE:Lcom/android/server/uwb/UwbSettingsStore$Key;

.field public static final SETTINGS_TOGGLE_STATE:Lcom/android/server/uwb/UwbSettingsStore$Key;

.field public static final SETTINGS_TOGGLE_STATE_KEY_FOR_MIGRATION:Ljava/lang/String; = "uwb_enabled"

.field private static final sKeys:Ljava/util/ArrayList;


# instance fields
.field private final mAtomicFile:Landroid/util/AtomicFile;

.field private final mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private final mListeners:Ljava/util/Map;

.field private final mLock:Ljava/lang/Object;

.field private final mSettings:Landroid/os/PersistableBundle;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;


# direct methods
.method public static synthetic $r8$lambda$clQ8_QTarX4yoJXPDUzgRQPH3co(Lcom/android/server/uwb/UwbSettingsStore;Lcom/android/server/uwb/UwbSettingsStore$Key;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSettingsStore;->lambda$triggerSaveToStoreAndInvokeListeners$1(Lcom/android/server/uwb/UwbSettingsStore$Key;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vGxcsjy7xLBeNNA3va02ESTlleY(Ljava/util/Map$Entry;Lcom/android/server/uwb/UwbSettingsStore$Key;Ljava/lang/Object;)V
    .registers 3

    .line 178
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/uwb/UwbSettingsStore$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method static bridge synthetic -$$Nest$sfgetsKeys()Ljava/util/ArrayList;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/uwb/UwbSettingsStore;->sKeys:Ljava/util/ArrayList;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 80
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/server/uwb/UwbSettingsStore;->sKeys:Ljava/util/ArrayList;

    .line 86
    new-instance v0, Lcom/android/server/uwb/UwbSettingsStore$Key;

    .line 87
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "settings_toggle"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v1, v3}, Lcom/android/server/uwb/UwbSettingsStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/uwb/UwbSettingsStore-IA;)V

    sput-object v0, Lcom/android/server/uwb/UwbSettingsStore;->SETTINGS_TOGGLE_STATE:Lcom/android/server/uwb/UwbSettingsStore$Key;

    .line 88
    new-instance v0, Lcom/android/server/uwb/UwbSettingsStore$Key;

    sget-object v1, Lcom/android/server/uwb/UciLogModeStore$Mode;->FILTERED:Lcom/android/server/uwb/UciLogModeStore$Mode;

    .line 89
    invoke-virtual {v1}, Lcom/android/server/uwb/UciLogModeStore$Mode;->getMode()Ljava/lang/String;

    move-result-object v1

    const-string v2, "settings_log_mode"

    invoke-direct {v0, v2, v1, v3}, Lcom/android/server/uwb/UwbSettingsStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/uwb/UwbSettingsStore-IA;)V

    sput-object v0, Lcom/android/server/uwb/UwbSettingsStore;->SETTINGS_LOG_MODE:Lcom/android/server/uwb/UwbSettingsStore$Key;

    .line 91
    new-instance v0, Lcom/android/server/uwb/UwbSettingsStore$Key;

    const-string v1, "settings_first_toggle_done"

    .line 92
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/uwb/UwbSettingsStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/uwb/UwbSettingsStore-IA;)V

    sput-object v0, Lcom/android/server/uwb/UwbSettingsStore;->SETTINGS_FIRST_TOGGLE_DONE:Lcom/android/server/uwb/UwbSettingsStore$Key;

    .line 94
    new-instance v0, Lcom/android/server/uwb/UwbSettingsStore$Key;

    const-string v1, "settings_cached_country_code"

    const-string v2, ""

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/uwb/UwbSettingsStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/uwb/UwbSettingsStore-IA;)V

    sput-object v0, Lcom/android/server/uwb/UwbSettingsStore;->SETTINGS_CACHED_COUNTRY_CODE:Lcom/android/server/uwb/UwbSettingsStore$Key;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/util/AtomicFile;Lcom/android/server/uwb/UwbInjector;)V
    .registers 6

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mLock:Ljava/lang/Object;

    .line 104
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    .line 106
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mListeners:Ljava/util/Map;

    .line 127
    iput-object p1, p0, Lcom/android/server/uwb/UwbSettingsStore;->mContext:Landroid/content/Context;

    .line 128
    iput-object p2, p0, Lcom/android/server/uwb/UwbSettingsStore;->mHandler:Landroid/os/Handler;

    .line 129
    iput-object p3, p0, Lcom/android/server/uwb/UwbSettingsStore;->mAtomicFile:Landroid/util/AtomicFile;

    .line 130
    iput-object p4, p0, Lcom/android/server/uwb/UwbSettingsStore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-void
.end method

.method private getObject(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    .line 215
    const-string v0, "Unsupported type "

    iget-object v1, p0, Lcom/android/server/uwb/UwbSettingsStore;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 216
    :try_start_5
    instance-of v2, p2, Ljava/lang/Boolean;

    if-eqz v2, :cond_1c

    .line 217
    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    goto :goto_67

    :catchall_1a
    move-exception p0

    goto :goto_7f

    .line 218
    :cond_1c
    instance-of v2, p2, Ljava/lang/Integer;

    if-eqz v2, :cond_31

    .line 219
    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_67

    .line 220
    :cond_31
    instance-of v2, p2, Ljava/lang/Long;

    if-eqz v2, :cond_46

    .line 221
    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    goto :goto_67

    .line 222
    :cond_46
    instance-of v2, p2, Ljava/lang/Double;

    if-eqz v2, :cond_5b

    .line 223
    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    goto :goto_67

    .line 224
    :cond_5b
    instance-of v2, p2, Ljava/lang/String;

    if-eqz v2, :cond_69

    .line 225
    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 229
    :goto_67
    monitor-exit v1

    return-object p0

    .line 227
    :cond_69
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

    .line 229
    :goto_7f
    monitor-exit v1
    :try_end_80
    .catchall {:try_start_5 .. :try_end_80} :catchall_1a

    throw p0
.end method

.method private invokeAllListeners()V
    .registers 6

    .line 161
    iget-object v0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 162
    :try_start_3
    sget-object v1, Lcom/android/server/uwb/UwbSettingsStore;->sKeys:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v2, :cond_1a

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/android/server/uwb/UwbSettingsStore$Key;

    .line 163
    invoke-direct {p0, v4}, Lcom/android/server/uwb/UwbSettingsStore;->invokeListeners(Lcom/android/server/uwb/UwbSettingsStore$Key;)V

    goto :goto_a

    :catchall_18
    move-exception p0

    goto :goto_1c

    .line 165
    :cond_1a
    monitor-exit v0

    return-void

    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_18

    throw p0
.end method

.method private invokeListeners(Lcom/android/server/uwb/UwbSettingsStore$Key;)V
    .registers 7

    .line 169
    iget-object v0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 170
    :try_start_3
    iget-object v1, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    iget-object v2, p1, Lcom/android/server/uwb/UwbSettingsStore$Key;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_11

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    goto :goto_53

    .line 171
    :cond_11
    iget-object v1, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    iget-object v2, p1, Lcom/android/server/uwb/UwbSettingsStore$Key;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/os/PersistableBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 172
    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mListeners:Ljava/util/Map;

    iget-object v2, p1, Lcom/android/server/uwb/UwbSettingsStore$Key;->key:Ljava/lang/String;

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    if-eqz p0, :cond_51

    .line 173
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2c

    goto :goto_51

    .line 175
    :cond_2c
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_34
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 177
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    new-instance v4, Lcom/android/server/uwb/UwbSettingsStore$$ExternalSyntheticLambda1;

    invoke-direct {v4, v2, p1, v1}, Lcom/android/server/uwb/UwbSettingsStore$$ExternalSyntheticLambda1;-><init>(Ljava/util/Map$Entry;Lcom/android/server/uwb/UwbSettingsStore$Key;Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_34

    .line 180
    :cond_4f
    monitor-exit v0

    return-void

    .line 173
    :cond_51
    :goto_51
    monitor-exit v0

    return-void

    .line 180
    :goto_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_3 .. :try_end_54} :catchall_f

    throw p0
.end method

.method private synthetic lambda$triggerSaveToStoreAndInvokeListeners$1(Lcom/android/server/uwb/UwbSettingsStore$Key;)V
    .registers 2

    .line 188
    invoke-direct {p0}, Lcom/android/server/uwb/UwbSettingsStore;->writeToStoreFile()V

    .line 189
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSettingsStore;->invokeListeners(Lcom/android/server/uwb/UwbSettingsStore$Key;)V

    return-void
.end method

.method private putObject(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 7

    .line 194
    const-string v0, "Unsupported type "

    iget-object v1, p0, Lcom/android/server/uwb/UwbSettingsStore;->mLock:Ljava/lang/Object;

    monitor-enter v1

    if-nez p2, :cond_10

    .line 196
    :try_start_7
    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5b

    :catchall_e
    move-exception p0

    goto :goto_73

    .line 197
    :cond_10
    instance-of v2, p2, Ljava/lang/Boolean;

    if-eqz v2, :cond_20

    .line 198
    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_5b

    .line 199
    :cond_20
    instance-of v2, p2, Ljava/lang/Integer;

    if-eqz v2, :cond_30

    .line 200
    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    goto :goto_5b

    .line 201
    :cond_30
    instance-of v2, p2, Ljava/lang/Long;

    if-eqz v2, :cond_40

    .line 202
    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    goto :goto_5b

    .line 203
    :cond_40
    instance-of v2, p2, Ljava/lang/Double;

    if-eqz v2, :cond_50

    .line 204
    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    goto :goto_5b

    .line 205
    :cond_50
    instance-of v2, p2, Ljava/lang/String;

    if-eqz v2, :cond_5d

    .line 206
    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    :goto_5b
    monitor-exit v1

    return-void

    .line 208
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

    .line 210
    :goto_73
    monitor-exit v1
    :try_end_74
    .catchall {:try_start_7 .. :try_end_74} :catchall_e

    throw p0
.end method

.method private readFromStoreFile()V
    .registers 3

    .line 338
    :try_start_0
    iget-object v0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-static {v0}, Lcom/android/server/uwb/util/FileUtils;->readFromAtomicFile(Landroid/util/AtomicFile;)[B

    move-result-object v0

    .line 339
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 340
    invoke-static {v1}, Landroid/os/PersistableBundle;->readFromStream(Ljava/io/InputStream;)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 342
    const-string v1, "version"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->remove(Ljava/lang/String;)V

    .line 343
    iget-object v1, p0, Lcom/android/server/uwb/UwbSettingsStore;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_17
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_17} :catch_2a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_17} :catch_21

    .line 344
    :try_start_17
    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->putAll(Landroid/os/PersistableBundle;)V

    .line 345
    monitor-exit v1

    return-void

    :catchall_1e
    move-exception p0

    monitor-exit v1
    :try_end_20
    .catchall {:try_start_17 .. :try_end_20} :catchall_1e

    :try_start_20
    throw p0
    :try_end_21
    .catch Ljava/io/FileNotFoundException; {:try_start_20 .. :try_end_21} :catch_2a
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_21} :catch_21

    :catch_21
    move-exception p0

    .line 349
    const-string v0, "UwbSettingsStore"

    const-string v1, "Read from store file failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_31

    .line 347
    :catch_2a
    const-string p0, "UwbSettingsStore"

    const-string v0, "No store file to read"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_31
    return-void
.end method

.method private triggerSaveToStoreAndInvokeListeners(Lcom/android/server/uwb/UwbSettingsStore$Key;)V
    .registers 4

    .line 187
    iget-object v0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/uwb/UwbSettingsStore$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/android/server/uwb/UwbSettingsStore$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/uwb/UwbSettingsStore;Lcom/android/server/uwb/UwbSettingsStore$Key;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private writeToStoreFile()V
    .registers 5

    .line 323
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 325
    iget-object v1, p0, Lcom/android/server/uwb/UwbSettingsStore;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_26

    .line 326
    :try_start_8
    new-instance v2, Landroid/os/PersistableBundle;

    iget-object v3, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    invoke-direct {v2, v3}, Landroid/os/PersistableBundle;-><init>(Landroid/os/PersistableBundle;)V

    .line 327
    monitor-exit v1
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_23

    .line 328
    :try_start_10
    const-string v1, "version"

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 329
    invoke-virtual {v2, v0}, Landroid/os/PersistableBundle;->writeToStream(Ljava/io/OutputStream;)V

    .line 330
    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/uwb/util/FileUtils;->writeToAtomicFile(Landroid/util/AtomicFile;[B)V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_22} :catch_26

    return-void

    :catchall_23
    move-exception p0

    .line 327
    :try_start_24
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    :try_start_25
    throw p0
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_26} :catch_26

    :catch_26
    move-exception p0

    .line 332
    const-string v0, "UwbSettingsStore"

    const-string v1, "Write to store file failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 293
    const-string p1, "Settings: "

    const-string p3, "---- Dump of UwbSettingsStore ----"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 294
    iget-object p3, p0, Lcom/android/server/uwb/UwbSettingsStore;->mLock:Ljava/lang/Object;

    monitor-enter p3

    .line 295
    :try_start_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 296
    monitor-exit p3
    :try_end_1c
    .catchall {:try_start_a .. :try_end_1c} :catchall_22

    .line 297
    const-string p0, "---- Dump of UwbSettingsStore ----"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    :catchall_22
    move-exception p0

    .line 296
    :try_start_23
    monitor-exit p3
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw p0
.end method

.method public get(Lcom/android/server/uwb/UwbSettingsStore$Key;)Ljava/lang/Object;
    .registers 3

    .line 251
    iget-object v0, p1, Lcom/android/server/uwb/UwbSettingsStore$Key;->key:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/uwb/UwbSettingsStore$Key;->defaultValue:Ljava/lang/Object;

    invoke-direct {p0, v0, p1}, Lcom/android/server/uwb/UwbSettingsStore;->getObject(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public initialize()V
    .registers 5

    .line 137
    const-string v0, "Migrate settings toggle from older release: "

    const-string v1, "UwbSettingsStore"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Reading from store file: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/uwb/UwbSettingsStore;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v3}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    invoke-direct {p0}, Lcom/android/server/uwb/UwbSettingsStore;->readFromStoreFile()V

    .line 141
    iget-object v1, p0, Lcom/android/server/uwb/UwbSettingsStore;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 142
    :try_start_21
    iget-object v2, p0, Lcom/android/server/uwb/UwbSettingsStore;->mSettings:Landroid/os/PersistableBundle;

    invoke-virtual {v2}, Landroid/os/PersistableBundle;->isEmpty()Z

    move-result v2

    .line 143
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_21 .. :try_end_28} :catchall_60

    if-eqz v2, :cond_5c

    .line 146
    :try_start_2a
    iget-object v1, p0, Lcom/android/server/uwb/UwbSettingsStore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const-string v2, "uwb_enabled"

    .line 147
    invoke-virtual {v1, v2}, Lcom/android/server/uwb/UwbInjector;->getGlobalSettingsInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v1, v2, :cond_42

    iget-object v1, p0, Lcom/android/server/uwb/UwbSettingsStore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const-string v2, "uwb_enabled"

    .line 149
    invoke-virtual {v1, v2}, Lcom/android/server/uwb/UwbInjector;->getGlobalSettingsInt(Ljava/lang/String;)I

    move-result v1

    if-ne v1, v3, :cond_41

    goto :goto_42

    :cond_41
    const/4 v3, 0x0

    .line 151
    :cond_42
    :goto_42
    const-string v1, "UwbSettingsStore"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    sget-object v0, Lcom/android/server/uwb/UwbSettingsStore;->SETTINGS_TOGGLE_STATE:Lcom/android/server/uwb/UwbSettingsStore$Key;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/UwbSettingsStore;->put(Lcom/android/server/uwb/UwbSettingsStore$Key;Ljava/lang/Object;)V
    :try_end_5c
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_2a .. :try_end_5c} :catch_5c

    .line 157
    :catch_5c
    :cond_5c
    invoke-direct {p0}, Lcom/android/server/uwb/UwbSettingsStore;->invokeAllListeners()V

    return-void

    :catchall_60
    move-exception p0

    .line 143
    :try_start_61
    monitor-exit v1
    :try_end_62
    .catchall {:try_start_61 .. :try_end_62} :catchall_60

    throw p0
.end method

.method public put(Lcom/android/server/uwb/UwbSettingsStore$Key;Ljava/lang/Object;)V
    .registers 4

    .line 240
    iget-object v0, p1, Lcom/android/server/uwb/UwbSettingsStore$Key;->key:Ljava/lang/String;

    invoke-direct {p0, v0, p2}, Lcom/android/server/uwb/UwbSettingsStore;->putObject(Ljava/lang/String;Ljava/lang/Object;)V

    .line 241
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSettingsStore;->triggerSaveToStoreAndInvokeListeners(Lcom/android/server/uwb/UwbSettingsStore$Key;)V

    return-void
.end method
