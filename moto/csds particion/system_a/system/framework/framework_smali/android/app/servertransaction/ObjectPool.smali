.class Landroid/app/servertransaction/ObjectPool;
.super Ljava/lang/Object;
.source "ObjectPool.java"


# static fields
.field private static final blacklist MAX_POOL_SIZE:I = 0x32

.field private static final blacklist sPoolMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class;",
            "Ljava/util/ArrayList<",
            "+",
            "Landroid/app/servertransaction/ObjectPoolItem;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final blacklist sPoolSync:Ljava/lang/Object;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 31
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroid/app/servertransaction/ObjectPool;->sPoolSync:Ljava/lang/Object;

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroid/app/servertransaction/ObjectPool;->sPoolMap:Ljava/util/Map;

    return-void
.end method

.method constructor blacklist <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist obtain(Ljava/lang/Class;)Landroid/app/servertransaction/ObjectPoolItem;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/app/servertransaction/ObjectPoolItem;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 43
    .local p0, "itemClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {}, Lcom/android/window/flags/Flags;->disableObjectPool()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 44
    return-object v1

    .line 46
    :cond_8
    sget-object v0, Landroid/app/servertransaction/ObjectPool;->sPoolSync:Ljava/lang/Object;

    monitor-enter v0

    .line 48
    :try_start_b
    sget-object v2, Landroid/app/servertransaction/ObjectPool;->sPoolMap:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 49
    .local v2, "itemPool":Ljava/util/ArrayList;, "Ljava/util/ArrayList<TT;>;"
    if-eqz v2, :cond_29

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_29

    .line 50
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/servertransaction/ObjectPoolItem;

    monitor-exit v0

    return-object v1

    .line 52
    :cond_29
    monitor-exit v0

    return-object v1

    .line 53
    .end local v2    # "itemPool":Ljava/util/ArrayList;, "Ljava/util/ArrayList<TT;>;"
    :catchall_2b
    move-exception v1

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_b .. :try_end_2d} :catchall_2b

    throw v1
.end method

.method public static blacklist recycle(Landroid/app/servertransaction/ObjectPoolItem;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/app/servertransaction/ObjectPoolItem;",
            ">(TT;)V"
        }
    .end annotation

    .line 62
    .local p0, "item":Landroid/app/servertransaction/ObjectPoolItem;, "TT;"
    invoke-static {}, Lcom/android/window/flags/Flags;->disableObjectPool()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 63
    return-void

    .line 65
    :cond_7
    sget-object v0, Landroid/app/servertransaction/ObjectPool;->sPoolSync:Ljava/lang/Object;

    monitor-enter v0

    .line 67
    :try_start_a
    sget-object v1, Landroid/app/servertransaction/ObjectPool;->sPoolMap:Ljava/util/Map;

    invoke-interface {p0}, Landroid/app/servertransaction/ObjectPoolItem;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 68
    .local v1, "itemPool":Ljava/util/ArrayList;, "Ljava/util/ArrayList<TT;>;"
    if-nez v1, :cond_27

    .line 69
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v2

    .line 70
    sget-object v2, Landroid/app/servertransaction/ObjectPool;->sPoolMap:Ljava/util/Map;

    invoke-interface {p0}, Landroid/app/servertransaction/ObjectPoolItem;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    :cond_27
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 74
    .local v2, "size":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_2c
    if-ge v3, v2, :cond_3f

    .line 75
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eq v4, p0, :cond_37

    .line 74
    add-int/lit8 v3, v3, 0x1

    goto :goto_2c

    .line 76
    :cond_37
    new-instance v4, Ljava/lang/IllegalStateException;

    const-string v5, "Trying to recycle already recycled item"

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "item":Landroid/app/servertransaction/ObjectPoolItem;, "TT;"
    throw v4

    .line 80
    .end local v3    # "i":I
    .restart local p0    # "item":Landroid/app/servertransaction/ObjectPoolItem;, "TT;"
    :cond_3f
    const/16 v3, 0x32

    if-ge v2, v3, :cond_46

    .line 81
    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 83
    .end local v1    # "itemPool":Ljava/util/ArrayList;, "Ljava/util/ArrayList<TT;>;"
    .end local v2    # "size":I
    :cond_46
    monitor-exit v0

    .line 84
    return-void

    .line 83
    :catchall_48
    move-exception v1

    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_a .. :try_end_4a} :catchall_48

    throw v1
.end method
