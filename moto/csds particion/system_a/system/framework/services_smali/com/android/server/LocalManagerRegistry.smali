.class public final Lcom/android/server/LocalManagerRegistry;
.super Ljava/lang/Object;
.source "LocalManagerRegistry.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/LocalManagerRegistry$ManagerNotFoundException;
    }
.end annotation


# static fields
.field private static final sManagers:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 40
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/android/server/LocalManagerRegistry;->sManagers:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addManager(Ljava/lang/Class;Ljava/lang/Object;)V
    .registers 6
    .param p0    # Ljava/lang/Class;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;TT;)V"
        }
    .end annotation

    .line 79
    .local p0, "managerClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .local p1, "manager":Ljava/lang/Object;, "TT;"
    const-string/jumbo v0, "managerClass"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 80
    const-string/jumbo v0, "manager"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 81
    sget-object v0, Lcom/android/server/LocalManagerRegistry;->sManagers:Ljava/util/Map;

    monitor-enter v0

    .line 82
    :try_start_f
    sget-object v1, Lcom/android/server/LocalManagerRegistry;->sManagers:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    .line 85
    sget-object v1, Lcom/android/server/LocalManagerRegistry;->sManagers:Ljava/util/Map;

    invoke-interface {v1, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    monitor-exit v0

    .line 87
    return-void

    .line 86
    :catchall_1e
    move-exception v1

    goto :goto_3b

    .line 83
    :cond_20
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is already registered"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "managerClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .end local p1    # "manager":Ljava/lang/Object;, "TT;"
    throw v1

    .line 86
    .restart local p0    # "managerClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .restart local p1    # "manager":Ljava/lang/Object;, "TT;"
    :goto_3b
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_f .. :try_end_3c} :catchall_1e

    throw v1
.end method

.method public static getManager(Ljava/lang/Class;)Ljava/lang/Object;
    .registers 3
    .param p0    # Ljava/lang/Class;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 51
    .local p0, "managerClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    sget-object v0, Lcom/android/server/LocalManagerRegistry;->sManagers:Ljava/util/Map;

    monitor-enter v0

    .line 52
    :try_start_3
    sget-object v1, Lcom/android/server/LocalManagerRegistry;->sManagers:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 53
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public static getManagerOrThrow(Ljava/lang/Class;)Ljava/lang/Object;
    .registers 3
    .param p0    # Ljava/lang/Class;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/LocalManagerRegistry$ManagerNotFoundException;
        }
    .end annotation

    .line 64
    .local p0, "managerClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {p0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    .line 65
    .local v0, "manager":Ljava/lang/Object;, "TT;"
    if-eqz v0, :cond_7

    .line 68
    return-object v0

    .line 66
    :cond_7
    new-instance v1, Lcom/android/server/LocalManagerRegistry$ManagerNotFoundException;

    invoke-direct {v1, p0}, Lcom/android/server/LocalManagerRegistry$ManagerNotFoundException;-><init>(Ljava/lang/Class;)V

    throw v1
.end method
