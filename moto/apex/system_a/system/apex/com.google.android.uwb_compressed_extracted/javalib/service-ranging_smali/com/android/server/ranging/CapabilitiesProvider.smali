.class public Lcom/android/server/ranging/CapabilitiesProvider;
.super Ljava/lang/Object;
.source "CapabilitiesProvider.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CapabilitiesProvider"


# instance fields
.field private mCachedCapabilities:Landroid/ranging/RangingCapabilities;

.field private final mCallbacks:Landroid/os/RemoteCallbackList;

.field private final mCapabilityAdapters:Ljava/util/Map;

.field private final mRangingInjector:Lcom/android/server/ranging/RangingInjector;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCachedCapabilities(Lcom/android/server/ranging/CapabilitiesProvider;)Landroid/ranging/RangingCapabilities;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCachedCapabilities:Landroid/ranging/RangingCapabilities;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCallbacks(Lcom/android/server/ranging/CapabilitiesProvider;)Landroid/os/RemoteCallbackList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCallbacks:Landroid/os/RemoteCallbackList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCachedCapabilities(Lcom/android/server/ranging/CapabilitiesProvider;Landroid/ranging/RangingCapabilities;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCachedCapabilities:Landroid/ranging/RangingCapabilities;

    return-void
.end method

.method static bridge synthetic -$$Nest$mqueryAdaptersForCapabilities(Lcom/android/server/ranging/CapabilitiesProvider;)Landroid/ranging/RangingCapabilities$Builder;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/CapabilitiesProvider;->queryAdaptersForCapabilities()Landroid/ranging/RangingCapabilities$Builder;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/ranging/CapabilitiesProvider;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/ranging/RangingInjector;)V
    .registers 3

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCallbacks:Landroid/os/RemoteCallbackList;

    .line 78
    iput-object p1, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 79
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCapabilityAdapters:Ljava/util/Map;

    const/4 p1, 0x0

    .line 80
    iput-object p1, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCachedCapabilities:Landroid/ranging/RangingCapabilities;

    return-void
.end method

.method private declared-synchronized initializeAdaptersForAllTechnologies()V
    .registers 8

    monitor-enter p0

    .line 126
    :try_start_1
    sget-object v0, Lcom/android/server/ranging/CapabilitiesProvider;->TAG:Ljava/lang/String;

    const-string v1, "Registering availability listeners for each technology"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 130
    sget-object v2, Lcom/android/server/ranging/RangingTechnology;->TECHNOLOGIES:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-virtual {v2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->iterator()Lcom/android/x/ranging/com/google/common/collect/UnmodifiableIterator;

    move-result-object v2

    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_31

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/ranging/RangingTechnology;

    .line 131
    iget-object v4, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCapabilityAdapters:Ljava/util/Map;

    iget-object v5, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    new-instance v6, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;

    invoke-direct {v6, p0, v3}, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;-><init>(Lcom/android/server/ranging/CapabilitiesProvider;Lcom/android/server/ranging/RangingTechnology;)V

    .line 133
    invoke-virtual {v5, v3, v6}, Lcom/android/server/ranging/RangingInjector;->createCapabilitiesAdapter(Lcom/android/server/ranging/RangingTechnology;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;

    move-result-object v5

    .line 131
    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    :catchall_2f
    move-exception v0

    goto :goto_36

    .line 137
    :cond_31
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_34
    .catchall {:try_start_1 .. :try_end_34} :catchall_2f

    .line 138
    monitor-exit p0

    return-void

    :goto_36
    :try_start_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_2f

    throw v0
.end method

.method private declared-synchronized queryAdaptersForCapabilities()Landroid/ranging/RangingCapabilities$Builder;
    .registers 8

    monitor-enter p0

    .line 109
    :try_start_1
    new-instance v0, Landroid/ranging/RangingCapabilities$Builder;

    invoke-direct {v0}, Landroid/ranging/RangingCapabilities$Builder;-><init>()V

    .line 110
    iget-object v1, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCapabilityAdapters:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/ranging/RangingTechnology;

    .line 111
    iget-object v3, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCapabilityAdapters:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;

    .line 114
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v4

    .line 115
    invoke-virtual {v3}, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;->getCapabilities()Landroid/ranging/RangingCapabilities$TechnologyCapabilities;

    move-result-object v6

    .line 116
    invoke-virtual {v2}, Lcom/android/server/ranging/RangingTechnology;->getValue()I

    move-result v2

    invoke-virtual {v3}, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;->getAvailability()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/ranging/RangingCapabilities$Builder;->addAvailability(II)Landroid/ranging/RangingCapabilities$Builder;

    if-eqz v6, :cond_3f

    .line 118
    invoke-virtual {v0, v6}, Landroid/ranging/RangingCapabilities$Builder;->addCapabilities(Landroid/ranging/RangingCapabilities$TechnologyCapabilities;)Landroid/ranging/RangingCapabilities$Builder;

    goto :goto_3f

    :catchall_3d
    move-exception v0

    goto :goto_45

    .line 120
    :cond_3f
    :goto_3f
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_42
    .catchall {:try_start_1 .. :try_end_42} :catchall_3d

    goto :goto_10

    .line 122
    :cond_43
    monitor-exit p0

    return-object v0

    :goto_45
    :try_start_45
    monitor-exit p0
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_3d

    throw v0
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 8

    .line 174
    const-string p1, "---- Dump of CapabilitiesProvider ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 176
    iget-object p0, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCapabilityAdapters:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_82

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map$Entry;

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "-- Dump of CapabilitiesAdapter for technology "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " --"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Availability: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;

    invoke-virtual {v3}, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;->getAvailability()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Capabilities: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;

    invoke-virtual {v3}, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;->getCapabilities()Landroid/ranging/RangingCapabilities$TechnologyCapabilities;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_f

    .line 183
    :cond_82
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized getCapabilities()Landroid/ranging/RangingCapabilities;
    .registers 2

    monitor-enter p0

    .line 101
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCachedCapabilities:Landroid/ranging/RangingCapabilities;

    if-nez v0, :cond_15

    .line 102
    invoke-direct {p0}, Lcom/android/server/ranging/CapabilitiesProvider;->initializeAdaptersForAllTechnologies()V

    .line 103
    invoke-direct {p0}, Lcom/android/server/ranging/CapabilitiesProvider;->queryAdaptersForCapabilities()Landroid/ranging/RangingCapabilities$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities$Builder;->build()Landroid/ranging/RangingCapabilities;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCachedCapabilities:Landroid/ranging/RangingCapabilities;

    goto :goto_15

    :catchall_13
    move-exception v0

    goto :goto_19

    .line 105
    :cond_15
    :goto_15
    iget-object v0, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCachedCapabilities:Landroid/ranging/RangingCapabilities;
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_13

    monitor-exit p0

    return-object v0

    :goto_19
    :try_start_19
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_13

    throw v0
.end method

.method public declared-synchronized registerCapabilitiesCallback(Landroid/ranging/IRangingCapabilitiesCallback;)V
    .registers 4

    monitor-enter p0

    .line 86
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_e

    .line 88
    :try_start_6
    invoke-virtual {p0}, Lcom/android/server/ranging/CapabilitiesProvider;->getCapabilities()Landroid/ranging/RangingCapabilities;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/ranging/IRangingCapabilitiesCallback;->onRangingCapabilities(Landroid/ranging/RangingCapabilities;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_d} :catch_10
    .catchall {:try_start_6 .. :try_end_d} :catchall_e

    goto :goto_18

    :catchall_e
    move-exception p1

    goto :goto_1a

    :catch_10
    move-exception p1

    .line 90
    :try_start_11
    sget-object v0, Lcom/android/server/ranging/CapabilitiesProvider;->TAG:Ljava/lang/String;

    const-string v1, "Failed to call provided capabilities callback"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_18
    .catchall {:try_start_11 .. :try_end_18} :catchall_e

    .line 92
    :goto_18
    monitor-exit p0

    return-void

    :goto_1a
    :try_start_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_e

    throw p1
.end method

.method public declared-synchronized unregisterCapabilitiesCallback(Landroid/ranging/IRangingCapabilitiesCallback;)V
    .registers 3

    monitor-enter p0

    .line 97
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/CapabilitiesProvider;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 98
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw p1
.end method
