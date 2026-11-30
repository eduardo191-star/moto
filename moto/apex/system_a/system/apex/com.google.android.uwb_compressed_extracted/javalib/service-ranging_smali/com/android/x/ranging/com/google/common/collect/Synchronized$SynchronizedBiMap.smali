.class final Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;
.super Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedMap;
.source "Synchronized.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/collect/BiMap;
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J


# instance fields
.field private transient inverse:Lcom/android/x/ranging/com/google/common/collect/BiMap;

.field private transient valueSet:Ljava/util/Set;


# direct methods
.method private constructor <init>(Lcom/android/x/ranging/com/google/common/collect/BiMap;Ljava/lang/Object;Lcom/android/x/ranging/com/google/common/collect/BiMap;)V
    .registers 4

    .line 1212
    invoke-direct {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedMap;-><init>(Ljava/util/Map;Ljava/lang/Object;)V

    .line 1213
    iput-object p3, p0, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;->inverse:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/ranging/com/google/common/collect/BiMap;Ljava/lang/Object;Lcom/android/x/ranging/com/google/common/collect/BiMap;Lcom/android/x/ranging/com/google/common/collect/Synchronized$1;)V
    .registers 5

    .line 1205
    invoke-direct {p0, p1, p2, p3}, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;-><init>(Lcom/android/x/ranging/com/google/common/collect/BiMap;Ljava/lang/Object;Lcom/android/x/ranging/com/google/common/collect/BiMap;)V

    return-void
.end method


# virtual methods
.method delegate()Lcom/android/x/ranging/com/google/common/collect/BiMap;
    .registers 1

    .line 1218
    invoke-super {p0}, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedMap;->delegate()Ljava/util/Map;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/collect/BiMap;

    return-object p0
.end method

.method bridge synthetic delegate()Ljava/util/Map;
    .registers 1

    .line 1205
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;->delegate()Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object p0

    return-object p0
.end method

.method public inverse()Lcom/android/x/ranging/com/google/common/collect/BiMap;
    .registers 5

    .line 1241
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedObject;->mutex:Ljava/lang/Object;

    monitor-enter v0

    .line 1242
    :try_start_3
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;->inverse:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    if-nez v1, :cond_1b

    .line 1243
    new-instance v1, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;->delegate()Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/x/ranging/com/google/common/collect/BiMap;->inverse()Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object v2

    iget-object v3, p0, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedObject;->mutex:Ljava/lang/Object;

    invoke-direct {v1, v2, v3, p0}, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;-><init>(Lcom/android/x/ranging/com/google/common/collect/BiMap;Ljava/lang/Object;Lcom/android/x/ranging/com/google/common/collect/BiMap;)V

    iput-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;->inverse:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    goto :goto_1b

    :catchall_19
    move-exception p0

    goto :goto_1f

    .line 1245
    :cond_1b
    :goto_1b
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;->inverse:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    monitor-exit v0

    return-object p0

    .line 1246
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_19

    throw p0
.end method

.method public bridge synthetic values()Ljava/util/Collection;
    .registers 1

    .line 1205
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;->values()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public values()Ljava/util/Set;
    .registers 4

    .line 1223
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedObject;->mutex:Ljava/lang/Object;

    monitor-enter v0

    .line 1224
    :try_start_3
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;->valueSet:Ljava/util/Set;

    if-nez v1, :cond_1a

    .line 1225
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;->delegate()Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/x/ranging/com/google/common/collect/BiMap;->values()Ljava/util/Set;

    move-result-object v1

    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedObject;->mutex:Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/android/x/ranging/com/google/common/collect/Synchronized;->set(Ljava/util/Set;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;->valueSet:Ljava/util/Set;

    goto :goto_1a

    :catchall_18
    move-exception p0

    goto :goto_1e

    .line 1227
    :cond_1a
    :goto_1a
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/Synchronized$SynchronizedBiMap;->valueSet:Ljava/util/Set;

    monitor-exit v0

    return-object p0

    .line 1228
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_18

    throw p0
.end method
