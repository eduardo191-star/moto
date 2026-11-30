.class public final synthetic Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda2;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda2;->$r8$classId:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_50

    .line 6
    .line 7
    .line 8
    move-object v0, p0

    .line 9
    check-cast v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    .line 10
    .line 11
    check-cast p1, Landroid/content/pm/PackageInfo;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    iget-object p0, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 17
    .line 18
    monitor-enter v0

    .line 19
    :try_start_12
    iget-object p1, v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 20
    .line 21
    iget-object v1, v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 22
    .line 23
    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getUser()Landroid/os/UserHandle;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    iget-object v2, v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 28
    .line 29
    invoke-virtual {p1, p0, v1, v2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->hasNonUserSensitiveHealthPermission(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    .line 30
    .line 31
    .line 32
    move-result p0
    :try_end_20
    .catchall {:try_start_12 .. :try_end_20} :catchall_24

    .line 33
    monitor-exit v0

    .line 34
    xor-int/lit8 p0, p0, 0x1

    .line 35
    .line 36
    return p0

    .line 37
    :catchall_24
    move-exception p0

    .line 38
    :try_start_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_24

    .line 39
    throw p0

    .line 40
    :pswitch_27
    check-cast p0, Ljava/util/Set;

    .line 41
    .line 42
    check-cast p1, Ljava/lang/String;

    .line 43
    .line 44
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    if-nez v0, :cond_3a

    .line 49
    .line 50
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result p0

    .line 54
    if-eqz p0, :cond_38

    .line 55
    .line 56
    goto :goto_3a

    .line 57
    :cond_38
    const/4 p0, 0x0

    .line 58
    goto :goto_3b

    .line 59
    :cond_3a
    :goto_3a
    const/4 p0, 0x1

    .line 60
    :goto_3b
    return p0

    .line 61
    :pswitch_3c
    check-cast p0, Ljava/lang/String;

    .line 62
    .line 63
    check-cast p1, Landroid/content/pm/PackageInfo;

    .line 64
    .line 65
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 66
    .line 67
    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result p0

    .line 71
    if-nez p0, :cond_4e

    .line 72
    .line 73
    iget-object p0, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    .line 74
    .line 75
    if-eqz p0, :cond_4e

    .line 76
    .line 77
    const/4 p0, 0x1

    .line 78
    goto :goto_4f

    .line 79
    :cond_4e
    const/4 p0, 0x0

    .line 80
    :goto_4f
    return p0

    .line 81
    :pswitch_data_50
    .packed-switch 0x0
        :pswitch_3c
        :pswitch_27
    .end packed-switch
.end method
