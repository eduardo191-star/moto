.class public Lcom/android/server/am/ActivityManagerService$Injector;
.super Ljava/lang/Object;
.source "ActivityManagerService.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/am/ActivityManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Injector"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mNmi:Lcom/android/server/net/NetworkManagementInternal;

.field private mUserController:Lcom/android/server/am/UserController;


# direct methods
.method static bridge synthetic -$$Nest$fputmUserController(Lcom/android/server/am/ActivityManagerService$Injector;Lcom/android/server/am/UserController;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/am/ActivityManagerService$Injector;->mUserController:Lcom/android/server/am/UserController;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 21043
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21044
    iput-object p1, p0, Lcom/android/server/am/ActivityManagerService$Injector;->mContext:Landroid/content/Context;

    .line 21045
    return-void
.end method

.method private ensureHasNetworkManagementInternal()Z
    .registers 2

    .line 21195
    iget-object v0, p0, Lcom/android/server/am/ActivityManagerService$Injector;->mNmi:Lcom/android/server/net/NetworkManagementInternal;

    if-nez v0, :cond_e

    .line 21196
    const-class v0, Lcom/android/server/net/NetworkManagementInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/net/NetworkManagementInternal;

    iput-object v0, p0, Lcom/android/server/am/ActivityManagerService$Injector;->mNmi:Lcom/android/server/net/NetworkManagementInternal;

    .line 21198
    :cond_e
    iget-object v0, p0, Lcom/android/server/am/ActivityManagerService$Injector;->mNmi:Lcom/android/server/net/NetworkManagementInternal;

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method


# virtual methods
.method public clearCallingIdentity()J
    .registers 3

    .line 21227
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    return-wide v0
.end method

.method public getActiveServices(Lcom/android/server/am/ActivityManagerService;)Lcom/android/server/am/ActiveServices;
    .registers 3
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;

    .line 21191
    new-instance v0, Lcom/android/server/am/ActiveServices;

    invoke-direct {v0, p1}, Lcom/android/server/am/ActiveServices;-><init>(Lcom/android/server/am/ActivityManagerService;)V

    return-object v0
.end method

.method public getAppErrors()Lcom/android/server/am/AppErrors;
    .registers 2

    .line 21237
    const/4 v0, 0x0

    return-object v0
.end method

.method public getAppOpsService(Ljava/io/File;Ljava/io/File;Landroid/os/Handler;)Lcom/android/server/appop/AppOpsService;
    .registers 6
    .param p1, "recentAccessesFile"    # Ljava/io/File;
    .param p2, "storageFile"    # Ljava/io/File;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 21053
    new-instance v0, Lcom/android/server/appop/AppOpsService;

    invoke-virtual {p0}, Lcom/android/server/am/ActivityManagerService$Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p1, p2, p3, v1}, Lcom/android/server/appop/AppOpsService;-><init>(Ljava/io/File;Ljava/io/File;Landroid/os/Handler;Landroid/content/Context;)V

    return-object v0
.end method

.method public getBatteryStatsService()Lcom/android/server/am/BatteryStatsService;
    .registers 4

    .line 21184
    new-instance v0, Lcom/android/server/am/BatteryStatsService;

    iget-object v1, p0, Lcom/android/server/am/ActivityManagerService$Injector;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/android/server/SystemServiceManager;->ensureSystemDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/android/server/am/BatteryStatsService;-><init>(Landroid/content/Context;Ljava/io/File;)V

    return-object v0
.end method

.method public getBroadcastQueue(Lcom/android/server/am/ActivityManagerService;)Lcom/android/server/am/BroadcastQueue;
    .registers 6
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;

    .line 21203
    new-instance v0, Lcom/android/server/am/BroadcastConstants;

    const-string v1, "bcast_fg_constants"

    invoke-direct {v0, v1}, Lcom/android/server/am/BroadcastConstants;-><init>(Ljava/lang/String;)V

    .line 21205
    .local v0, "foreConstants":Lcom/android/server/am/BroadcastConstants;
    sget v1, Lcom/android/server/am/ActivityManagerService;->BROADCAST_FG_TIMEOUT:I

    int-to-long v1, v1

    iput-wide v1, v0, Lcom/android/server/am/BroadcastConstants;->TIMEOUT:J

    .line 21207
    new-instance v1, Lcom/android/server/am/BroadcastConstants;

    const-string v2, "bcast_bg_constants"

    invoke-direct {v1, v2}, Lcom/android/server/am/BroadcastConstants;-><init>(Ljava/lang/String;)V

    .line 21209
    .local v1, "backConstants":Lcom/android/server/am/BroadcastConstants;
    sget v2, Lcom/android/server/am/ActivityManagerService;->BROADCAST_BG_TIMEOUT:I

    int-to-long v2, v2

    iput-wide v2, v1, Lcom/android/server/am/BroadcastConstants;->TIMEOUT:J

    .line 21211
    new-instance v2, Lcom/android/server/am/BroadcastQueueModernImpl;

    iget-object v3, p1, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    invoke-direct {v2, p1, v3, v0, v1}, Lcom/android/server/am/BroadcastQueueModernImpl;-><init>(Lcom/android/server/am/ActivityManagerService;Landroid/os/Handler;Lcom/android/server/am/BroadcastConstants;Lcom/android/server/am/BroadcastConstants;)V

    return-object v2
.end method

.method public getCallingPid()I
    .registers 2

    .line 21222
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    return v0
.end method

.method public getCallingUid()I
    .registers 2

    .line 21217
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    return v0
.end method

.method public getContext()Landroid/content/Context;
    .registers 2

    .line 21048
    iget-object v0, p0, Lcom/android/server/am/ActivityManagerService$Injector;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getDisplayIdsForStartingVisibleBackgroundUsers()[I
    .registers 16
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 21079
    invoke-static {}, Landroid/os/UserManager;->isVisibleBackgroundUsersEnabled()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "ActivityManager"

    if-nez v0, :cond_10

    .line 21080
    const-string/jumbo v0, "getDisplayIdsForStartingVisibleBackgroundUsers(): not supported"

    invoke-static {v2, v0}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 21081
    return-object v1

    .line 21085
    :cond_10
    iget-object v0, p0, Lcom/android/server/am/ActivityManagerService$Injector;->mContext:Landroid/content/Context;

    const-class v3, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 21087
    .local v0, "displayManager":Landroid/hardware/display/DisplayManager;
    invoke-virtual {v0}, Landroid/hardware/display/DisplayManager;->getDisplays()[Landroid/view/Display;

    move-result-object v3

    .line 21091
    .local v3, "allDisplays":[Landroid/view/Display;
    if-eqz v3, :cond_23

    array-length v4, v3

    if-nez v4, :cond_25

    :cond_23
    goto/16 :goto_ef

    .line 21095
    :cond_25
    const/4 v4, 0x0

    .line 21096
    .local v4, "hasDefaultDisplay":Z
    array-length v5, v3

    const/4 v6, 0x0

    move v7, v6

    :goto_29
    nop

    if-ge v7, v5, :cond_3a

    aget-object v8, v3, v7

    .line 21097
    .local v8, "display":Landroid/view/Display;
    invoke-virtual {v8}, Landroid/view/Display;->getDisplayId()I

    move-result v9

    if-nez v9, :cond_36

    .line 21098
    const/4 v4, 0x1

    .line 21099
    goto :goto_3a

    .line 21097
    :cond_36
    nop

    .line 21096
    .end local v8    # "display":Landroid/view/Display;
    add-int/lit8 v7, v7, 0x1

    goto :goto_29

    .line 21102
    :cond_3a
    :goto_3a
    if-nez v4, :cond_53

    .line 21103
    array-length v5, v3

    .line 21104
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 21105
    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v0, v5, v7, v6}, [Ljava/lang/Object;

    move-result-object v5

    .line 21103
    const-string v6, "displayManager (%s) has %d displays (%s), but none has id DEFAULT_DISPLAY (%d)"

    invoke-static {v2, v6, v5}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 21106
    return-object v1

    .line 21110
    :cond_53
    invoke-static {}, Landroid/os/UserManager;->isVisibleBackgroundUsersOnDefaultDisplayEnabled()Z

    move-result v5

    .line 21111
    .local v5, "allowOnDefaultDisplay":Z
    array-length v7, v3

    .line 21112
    .local v7, "displaysSize":I
    if-nez v5, :cond_5c

    .line 21113
    add-int/lit8 v7, v7, -0x1

    .line 21115
    :cond_5c
    new-array v8, v7, [I

    .line 21117
    .local v8, "displayIds":[I
    const/4 v9, 0x0

    .line 21118
    .local v9, "numberValidDisplays":I
    array-length v10, v3

    move v11, v6

    :goto_61
    if-ge v11, v10, :cond_83

    aget-object v12, v3, v11

    .line 21119
    .local v12, "display":Landroid/view/Display;
    invoke-virtual {v12}, Landroid/view/Display;->getDisplayId()I

    move-result v13

    .line 21121
    .local v13, "displayId":I
    invoke-virtual {v12}, Landroid/view/Display;->isValid()Z

    move-result v14

    if-eqz v14, :cond_80

    invoke-virtual {v12}, Landroid/view/Display;->getFlags()I

    move-result v14

    and-int/lit8 v14, v14, 0x4

    if-nez v14, :cond_80

    if-nez v5, :cond_7b

    if-eqz v13, :cond_80

    .line 21123
    :cond_7b
    add-int/lit8 v14, v9, 0x1

    .end local v9    # "numberValidDisplays":I
    .local v14, "numberValidDisplays":I
    aput v13, v8, v9

    move v9, v14

    .line 21118
    .end local v12    # "display":Landroid/view/Display;
    .end local v13    # "displayId":I
    .end local v14    # "numberValidDisplays":I
    .restart local v9    # "numberValidDisplays":I
    :cond_80
    add-int/lit8 v11, v11, 0x1

    goto :goto_61

    .line 21127
    :cond_83
    if-nez v9, :cond_b6

    .line 21132
    const-string/jumbo v10, "fw.display_ids_for_starting_users_for_testing_purposes"

    .line 21133
    .local v10, "testingProp":Ljava/lang/String;
    invoke-static {v10, v6}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 21134
    .local v6, "displayId":I
    if-eqz v5, :cond_90

    if-eqz v6, :cond_92

    :cond_90
    if-lez v6, :cond_a6

    .line 21136
    :cond_92
    nop

    .line 21137
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1, v10}, [Ljava/lang/Object;

    move-result-object v1

    .line 21136
    const-string/jumbo v11, "getDisplayIdsForStartingVisibleBackgroundUsers(): no valid display found, but returning %d as set by property %s"

    invoke-static {v2, v11, v1}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 21139
    filled-new-array {v6}, [I

    move-result-object v1

    return-object v1

    .line 21141
    :cond_a6
    nop

    .line 21142
    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    .line 21141
    const-string/jumbo v12, "getDisplayIdsForStartingVisibleBackgroundUsers(): no valid display on %s"

    invoke-static {v2, v12, v11}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 21143
    return-object v1

    .line 21146
    .end local v6    # "displayId":I
    .end local v10    # "testingProp":Ljava/lang/String;
    :cond_b6
    array-length v1, v8

    if-eq v9, v1, :cond_db

    .line 21147
    new-array v1, v9, [I

    .line 21148
    .local v1, "validDisplayIds":[I
    invoke-static {v8, v6, v1, v6, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 21149
    sget-boolean v6, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_MU:Z

    if-eqz v6, :cond_da

    .line 21150
    nop

    .line 21151
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    array-length v10, v8

    .line 21152
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v11

    filled-new-array {v6, v10, v11}, [Ljava/lang/Object;

    move-result-object v6

    .line 21150
    const-string/jumbo v10, "getDisplayIdsForStartingVisibleBackgroundUsers(): returning only valid displays (%d instead of %d): %s"

    invoke-static {v2, v10, v6}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 21154
    :cond_da
    return-object v1

    .line 21157
    .end local v1    # "validDisplayIds":[I
    :cond_db
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_MU:Z

    if-eqz v1, :cond_ee

    .line 21158
    nop

    .line 21159
    invoke-static {v8}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 21158
    const-string/jumbo v6, "getDisplayIdsForStartingVisibleBackgroundUsers(): returning all (but DEFAULT_DISPLAY) displays : %s"

    invoke-static {v2, v6, v1}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 21161
    :cond_ee
    return-object v8

    .line 21092
    .end local v4    # "hasDefaultDisplay":Z
    .end local v5    # "allowOnDefaultDisplay":Z
    .end local v7    # "displaysSize":I
    .end local v8    # "displayIds":[I
    .end local v9    # "numberValidDisplays":I
    :goto_ef
    const-string v4, "displayManager (%s) returned no displays"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2, v4, v5}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 21093
    return-object v1
.end method

.method public getIntentFirewall()Lcom/android/server/firewall/IntentFirewall;
    .registers 2

    .line 21242
    const/4 v0, 0x0

    return-object v0
.end method

.method public getProcessList(Lcom/android/server/am/ActivityManagerService;)Lcom/android/server/am/ProcessList;
    .registers 3
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;

    .line 21177
    new-instance v0, Lcom/android/server/am/ProcessList;

    invoke-direct {v0}, Lcom/android/server/am/ProcessList;-><init>()V

    return-object v0
.end method

.method public getUiHandler(Lcom/android/server/am/ActivityManagerService;)Landroid/os/Handler;
    .registers 3
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;

    .line 21057
    new-instance v0, Lcom/android/server/am/ActivityManagerService$UiHandler;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, p1}, Lcom/android/server/am/ActivityManagerService$UiHandler;-><init>(Lcom/android/server/am/ActivityManagerService;)V

    return-object v0
.end method

.method public isNetworkRestrictedForUid(I)Z
    .registers 3
    .param p1, "uid"    # I

    .line 21061
    invoke-direct {p0}, Lcom/android/server/am/ActivityManagerService$Injector;->ensureHasNetworkManagementInternal()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 21062
    iget-object v0, p0, Lcom/android/server/am/ActivityManagerService$Injector;->mNmi:Lcom/android/server/net/NetworkManagementInternal;

    invoke-virtual {v0, p1}, Lcom/android/server/net/NetworkManagementInternal;->isNetworkRestrictedForUid(I)Z

    move-result v0

    return v0

    .line 21064
    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public restoreCallingIdentity(J)V
    .registers 3
    .param p1, "ident"    # J

    .line 21232
    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 21233
    return-void
.end method

.method public startUserInBackgroundVisibleOnDisplay(IILandroid/os/IProgressListener;)Z
    .registers 5
    .param p1, "userId"    # I
    .param p2, "displayId"    # I
    .param p3, "unlockProgressListener"    # Landroid/os/IProgressListener;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 21169
    iget-object v0, p0, Lcom/android/server/am/ActivityManagerService$Injector;->mUserController:Lcom/android/server/am/UserController;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/am/UserController;->startUserVisibleOnDisplay(IILandroid/os/IProgressListener;)Z

    move-result v0

    return v0
.end method
