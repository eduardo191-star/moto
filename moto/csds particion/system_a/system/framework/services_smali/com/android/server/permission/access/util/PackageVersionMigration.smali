.class public final Lcom/android/server/permission/access/util/PackageVersionMigration;
.super Ljava/lang/Object;
.source "PackageVersionMigration.kt"


# static fields
.field public static final INSTANCE:Lcom/android/server/permission/access/util/PackageVersionMigration;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 0
    new-instance v0, Lcom/android/server/permission/access/util/PackageVersionMigration;

    invoke-direct {v0}, Lcom/android/server/permission/access/util/PackageVersionMigration;-><init>()V

    sput-object v0, Lcom/android/server/permission/access/util/PackageVersionMigration;->INSTANCE:Lcom/android/server/permission/access/util/PackageVersionMigration;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getVersion$frameworks__base__services__permission__android_common__services_permission_pre_jarjar(I)I
    .registers 13
    .param p1, "userId"    # I

    .line 35
    const-class v0, Lcom/android/server/pm/permission/PermissionMigrationHelper;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/permission/PermissionMigrationHelper;

    .line 34
    nop

    .line 36
    .local v0, "permissionMigrationHelper":Lcom/android/server/pm/permission/PermissionMigrationHelper;
    invoke-interface {v0, p1}, Lcom/android/server/pm/permission/PermissionMigrationHelper;->getLegacyPermissionStateVersion(I)I

    move-result v1

    .line 38
    .local v1, "permissionVersion":I
    const-class v2, Lcom/android/server/appop/AppOpMigrationHelper;

    invoke-static {v2}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/appop/AppOpMigrationHelper;

    .line 39
    .local v2, "appOpMigrationHelper":Lcom/android/server/appop/AppOpMigrationHelper;
    invoke-interface {v2}, Lcom/android/server/appop/AppOpMigrationHelper;->getLegacyAppOpVersion()I

    move-result v3

    .line 41
    .local v3, "appOpVersion":I
    nop

    .line 43
    const/4 v4, -0x1

    if-ne v1, v4, :cond_1f

    if-eq v3, v4, :cond_20

    :cond_1f
    goto :goto_2d

    :cond_20
    new-instance v4, Ljava/lang/IllegalStateException;

    .line 44
    const-string/jumbo v5, "getVersion() called when there are no legacy files"

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 48
    :goto_2d
    const/16 v5, 0xb

    const/4 v6, 0x3

    if-lt v1, v5, :cond_38

    if-lt v3, v6, :cond_38

    const/16 v5, 0xf

    goto/16 :goto_9c

    .line 49
    :cond_38
    const/16 v7, 0xa

    if-lt v1, v7, :cond_42

    if-lt v3, v6, :cond_42

    const/16 v5, 0xe

    goto/16 :goto_9c

    .line 50
    :cond_42
    const/4 v8, 0x1

    if-lt v1, v7, :cond_4b

    if-lt v3, v8, :cond_4b

    const/16 v5, 0xd

    goto/16 :goto_9c

    .line 51
    :cond_4b
    const/16 v9, 0x9

    if-lt v1, v9, :cond_55

    if-lt v3, v8, :cond_55

    const/16 v5, 0xc

    goto/16 :goto_9c

    .line 52
    :cond_55
    const/16 v10, 0x8

    if-lt v1, v10, :cond_5c

    if-lt v3, v8, :cond_5c

    goto :goto_9c

    .line 53
    :cond_5c
    const/4 v5, 0x7

    if-lt v1, v5, :cond_63

    if-lt v3, v8, :cond_63

    move v5, v7

    goto :goto_9c

    .line 54
    :cond_63
    const/4 v7, 0x6

    if-lt v1, v7, :cond_6a

    if-lt v3, v8, :cond_6a

    move v5, v9

    goto :goto_9c

    .line 55
    :cond_6a
    const/4 v9, 0x5

    if-lt v1, v9, :cond_71

    if-lt v3, v8, :cond_71

    move v5, v10

    goto :goto_9c

    .line 56
    :cond_71
    const/4 v10, 0x4

    if-lt v1, v10, :cond_77

    if-lt v3, v8, :cond_77

    goto :goto_9c

    .line 57
    :cond_77
    if-lt v1, v6, :cond_7d

    if-lt v3, v8, :cond_7d

    move v5, v7

    goto :goto_9c

    .line 58
    :cond_7d
    const/4 v5, 0x2

    if-lt v1, v5, :cond_84

    if-lt v3, v8, :cond_84

    move v5, v9

    goto :goto_9c

    .line 59
    :cond_84
    if-lt v1, v8, :cond_8a

    if-lt v3, v8, :cond_8a

    move v5, v10

    goto :goto_9c

    .line 61
    :cond_8a
    if-ltz v1, :cond_90

    if-lt v3, v8, :cond_90

    move v5, v6

    goto :goto_9c

    .line 63
    :cond_90
    if-ltz v1, :cond_95

    if-ltz v3, :cond_95

    goto :goto_9c

    .line 65
    :cond_95
    if-lt v1, v4, :cond_9b

    if-ltz v3, :cond_9b

    move v5, v8

    goto :goto_9c

    .line 67
    :cond_9b
    const/4 v5, 0x0

    .line 41
    :goto_9c
    return v5
.end method
