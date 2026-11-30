.class public abstract Lcom/android/role/controller/model/Roles;
.super Ljava/lang/Object;
.source "Roles.java"


# static fields
.field private static final sLock:Ljava/lang/Object;

.field private static sRoles:Landroid/util/ArrayMap;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 31
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/role/controller/model/Roles;->sLock:Ljava/lang/Object;

    return-void
.end method

.method public static get(Landroid/content/Context;)Landroid/util/ArrayMap;
    .registers 3

    .line 47
    sget-object v0, Lcom/android/role/controller/model/Roles;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 48
    :try_start_3
    sget-object v1, Lcom/android/role/controller/model/Roles;->sRoles:Landroid/util/ArrayMap;

    if-nez v1, :cond_15

    .line 49
    new-instance v1, Lcom/android/role/controller/model/RoleParser;

    invoke-direct {v1, p0}, Lcom/android/role/controller/model/RoleParser;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/android/role/controller/model/RoleParser;->parse()Landroid/util/ArrayMap;

    move-result-object p0

    sput-object p0, Lcom/android/role/controller/model/Roles;->sRoles:Landroid/util/ArrayMap;

    goto :goto_15

    :catchall_13
    move-exception p0

    goto :goto_19

    .line 51
    :cond_15
    :goto_15
    sget-object p0, Lcom/android/role/controller/model/Roles;->sRoles:Landroid/util/ArrayMap;

    monitor-exit v0

    return-object p0

    .line 52
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_13

    throw p0
.end method
