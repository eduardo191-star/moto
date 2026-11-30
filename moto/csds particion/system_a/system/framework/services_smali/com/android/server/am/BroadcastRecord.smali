.class final Lcom/android/server/am/BroadcastRecord;
.super Landroid/os/Binder;
.source "BroadcastRecord.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/am/BroadcastRecord$DeliveryState;
    }
.end annotation


# static fields
.field static final APP_RECEIVE:I = 0x1

.field static final CALL_DONE_RECEIVE:I = 0x3

.field static final CALL_IN_RECEIVE:I = 0x2

.field static CORE_DEFER_UNTIL_ACTIVE:Z = false

.field static final DELIVERY_DEFERRED:I = 0x6

.field static final DELIVERY_DELIVERED:I = 0x1

.field static final DELIVERY_FAILURE:I = 0x5

.field static final DELIVERY_PENDING:I = 0x0

.field static final DELIVERY_SCHEDULED:I = 0x4

.field static final DELIVERY_SKIPPED:I = 0x2

.field static final DELIVERY_TIMEOUT:I = 0x3

.field static final EMPTY_RECEIVERS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field static final IDLE:I = 0x0

.field static final WAITING_SERVICES:I = 0x4


# instance fields
.field final alarm:Z

.field anrCount:I

.field final appOp:I

.field beyondCount:I

.field final blockedUntilBeyondCount:[I

.field final callerApp:Lcom/android/server/am/ProcessRecord;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final callerFeatureId:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final callerInstantApp:Z

.field final callerInstrumented:Z

.field final callerPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final callerProcState:I

.field final callingPid:I

.field final callingUid:I

.field curApp:Lcom/android/server/am/ProcessRecord;

.field curComponent:Landroid/content/ComponentName;

.field curFilter:Lcom/android/server/am/BroadcastFilter;

.field curFilteredExtras:Landroid/os/Bundle;

.field curReceiver:Landroid/content/pm/ActivityInfo;

.field final deferUntilActive:Z

.field deferredCount:I

.field final delivery:[I

.field final deliveryReasons:[Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field dispatchClockTime:J

.field dispatchRealTime:J

.field dispatchTime:J

.field enqueueClockTime:J

.field enqueueRealTime:J

.field enqueueTime:J

.field final excludedPackages:[Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final excludedPermissions:[Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final filterExtrasForReceiver:Ljava/util/function/BiFunction;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiFunction<",
            "Ljava/lang/Integer;",
            "Landroid/os/Bundle;",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation
.end field

.field finishTime:J

.field final initialSticky:Z

.field final intent:Landroid/content/Intent;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field final interactive:Z

.field final mBackgroundStartPrivileges:Landroid/app/BackgroundStartPrivileges;

.field private mCachedToShortString:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mCachedToString:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mMatchingRecordsCache:Landroid/util/ArrayMap;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Lcom/android/server/am/BroadcastRecord;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field manifestCount:I

.field manifestSkipCount:I

.field nextReceiver:I

.field final options:Landroid/app/BroadcastOptions;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final ordered:Z

.field originalEnqueueClockTime:J

.field final originalStickyCallingUid:I

.field final prioritized:Z

.field final pushMessage:Z

.field final pushMessageOverQuota:Z

.field queue:Lcom/android/server/am/BroadcastQueue;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field receiverTime:J

.field final receivers:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final requiredPermissions:[Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final resolvedType:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field resultAbort:Z

.field resultCode:I

.field resultData:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field resultExtras:Landroid/os/Bundle;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field resultTo:Landroid/content/IIntentReceiver;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field resultToApp:Lcom/android/server/am/ProcessRecord;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final scheduledTime:[J

.field final shareIdentity:Z

.field state:I

.field final sticky:Z

.field final targetComp:Landroid/content/ComponentName;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field terminalCount:I

.field final terminalTime:[J

.field final timeoutExempt:Z

.field final urgent:Z

.field final userId:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 166
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/server/am/BroadcastRecord;->CORE_DEFER_UNTIL_ACTIVE:Z

    .line 169
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/server/am/BroadcastRecord;->EMPTY_RECEIVERS:Ljava/util/List;

    return-void
.end method

.method constructor <init>(Lcom/android/server/am/BroadcastQueue;Landroid/content/Intent;Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;IIZLjava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILandroid/app/BroadcastOptions;Ljava/util/List;Lcom/android/server/am/ProcessRecord;Landroid/content/IIntentReceiver;ILjava/lang/String;Landroid/os/Bundle;ZZZIILandroid/app/BackgroundStartPrivileges;ZLjava/util/function/BiFunction;I)V
    .registers 48
    .param p1, "_queue"    # Lcom/android/server/am/BroadcastQueue;
    .param p2, "_intent"    # Landroid/content/Intent;
    .param p3, "_callerApp"    # Lcom/android/server/am/ProcessRecord;
    .param p4, "_callerPackage"    # Ljava/lang/String;
    .param p5, "_callerFeatureId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "_callingPid"    # I
    .param p7, "_callingUid"    # I
    .param p8, "_callerInstantApp"    # Z
    .param p9, "_resolvedType"    # Ljava/lang/String;
    .param p10, "_requiredPermissions"    # [Ljava/lang/String;
    .param p11, "_excludedPermissions"    # [Ljava/lang/String;
    .param p12, "_excludedPackages"    # [Ljava/lang/String;
    .param p13, "_appOp"    # I
    .param p14, "_options"    # Landroid/app/BroadcastOptions;
    .param p15, "_receivers"    # Ljava/util/List;
    .param p16, "_resultToApp"    # Lcom/android/server/am/ProcessRecord;
    .param p17, "_resultTo"    # Landroid/content/IIntentReceiver;
    .param p18, "_resultCode"    # I
    .param p19, "_resultData"    # Ljava/lang/String;
    .param p20, "_resultExtras"    # Landroid/os/Bundle;
    .param p21, "_serialized"    # Z
    .param p22, "_sticky"    # Z
    .param p23, "_initialSticky"    # Z
    .param p24, "_userId"    # I
    .param p25, "originalStickyCallingUid"    # I
    .param p26, "backgroundStartPrivileges"    # Landroid/app/BackgroundStartPrivileges;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p27, "timeoutExempt"    # Z
    .param p28    # Ljava/util/function/BiFunction;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p29, "callerAppProcessState"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/am/BroadcastQueue;",
            "Landroid/content/Intent;",
            "Lcom/android/server/am/ProcessRecord;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIZ",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "I",
            "Landroid/app/BroadcastOptions;",
            "Ljava/util/List;",
            "Lcom/android/server/am/ProcessRecord;",
            "Landroid/content/IIntentReceiver;",
            "I",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            "ZZZII",
            "Landroid/app/BackgroundStartPrivileges;",
            "Z",
            "Ljava/util/function/BiFunction<",
            "Ljava/lang/Integer;",
            "Landroid/os/Bundle;",
            "Landroid/os/Bundle;",
            ">;I)V"
        }
    .end annotation

    .line 441
    .local p28, "filterExtrasForReceiver":Ljava/util/function/BiFunction;, "Ljava/util/function/BiFunction<Ljava/lang/Integer;Landroid/os/Bundle;Landroid/os/Bundle;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p7

    move-object/from16 v4, p14

    move-object/from16 v5, p17

    move/from16 v6, p21

    invoke-direct/range {p0 .. p0}, Landroid/os/Binder;-><init>()V

    .line 442
    if-eqz v1, :cond_137

    .line 445
    move-object/from16 v7, p1

    iput-object v7, v0, Lcom/android/server/am/BroadcastRecord;->queue:Lcom/android/server/am/BroadcastQueue;

    .line 446
    invoke-static/range {p2 .. p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v8, v1

    check-cast v8, Landroid/content/Intent;

    iput-object v8, v0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    .line 447
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v8

    iput-object v8, v0, Lcom/android/server/am/BroadcastRecord;->targetComp:Landroid/content/ComponentName;

    .line 448
    iput-object v2, v0, Lcom/android/server/am/BroadcastRecord;->callerApp:Lcom/android/server/am/ProcessRecord;

    .line 449
    move-object/from16 v8, p4

    iput-object v8, v0, Lcom/android/server/am/BroadcastRecord;->callerPackage:Ljava/lang/String;

    .line 450
    move-object/from16 v9, p5

    iput-object v9, v0, Lcom/android/server/am/BroadcastRecord;->callerFeatureId:Ljava/lang/String;

    .line 451
    move/from16 v10, p6

    iput v10, v0, Lcom/android/server/am/BroadcastRecord;->callingPid:I

    .line 452
    iput v3, v0, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    .line 453
    move/from16 v11, p29

    iput v11, v0, Lcom/android/server/am/BroadcastRecord;->callerProcState:I

    .line 454
    move/from16 v12, p8

    iput-boolean v12, v0, Lcom/android/server/am/BroadcastRecord;->callerInstantApp:Z

    .line 455
    invoke-static {v2, v3}, Lcom/android/server/am/BroadcastRecord;->isCallerInstrumented(Lcom/android/server/am/ProcessRecord;I)Z

    move-result v13

    iput-boolean v13, v0, Lcom/android/server/am/BroadcastRecord;->callerInstrumented:Z

    .line 456
    move-object/from16 v13, p9

    iput-object v13, v0, Lcom/android/server/am/BroadcastRecord;->resolvedType:Ljava/lang/String;

    .line 457
    move-object/from16 v14, p10

    iput-object v14, v0, Lcom/android/server/am/BroadcastRecord;->requiredPermissions:[Ljava/lang/String;

    .line 458
    move-object/from16 v15, p11

    iput-object v15, v0, Lcom/android/server/am/BroadcastRecord;->excludedPermissions:[Ljava/lang/String;

    .line 459
    move-object/from16 v2, p12

    iput-object v2, v0, Lcom/android/server/am/BroadcastRecord;->excludedPackages:[Ljava/lang/String;

    .line 460
    move/from16 v2, p13

    iput v2, v0, Lcom/android/server/am/BroadcastRecord;->appOp:I

    .line 461
    iput-object v4, v0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    .line 462
    if-eqz p15, :cond_5e

    move-object/from16 v2, p15

    goto :goto_62

    :cond_5e
    sget-object v16, Lcom/android/server/am/BroadcastRecord;->EMPTY_RECEIVERS:Ljava/util/List;

    move-object/from16 v2, v16

    :goto_62
    iput-object v2, v0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    .line 463
    if-eqz p15, :cond_6d

    invoke-interface/range {p15 .. p15}, Ljava/util/List;->size()I

    move-result v16

    move/from16 v2, v16

    goto :goto_6e

    :cond_6d
    const/4 v2, 0x0

    :goto_6e
    new-array v2, v2, [I

    iput-object v2, v0, Lcom/android/server/am/BroadcastRecord;->delivery:[I

    .line 464
    iget-object v2, v0, Lcom/android/server/am/BroadcastRecord;->delivery:[I

    array-length v2, v2

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, v0, Lcom/android/server/am/BroadcastRecord;->deliveryReasons:[Ljava/lang/String;

    .line 465
    invoke-static {v1, v4}, Lcom/android/server/am/BroadcastRecord;->calculateUrgent(Landroid/content/Intent;Landroid/app/BroadcastOptions;)Z

    move-result v2

    iput-boolean v2, v0, Lcom/android/server/am/BroadcastRecord;->urgent:Z

    .line 466
    iget-boolean v2, v0, Lcom/android/server/am/BroadcastRecord;->urgent:Z

    invoke-static {v3, v4, v5, v6, v2}, Lcom/android/server/am/BroadcastRecord;->calculateDeferUntilActive(ILandroid/app/BroadcastOptions;Landroid/content/IIntentReceiver;ZZ)Z

    move-result v2

    iput-boolean v2, v0, Lcom/android/server/am/BroadcastRecord;->deferUntilActive:Z

    .line 468
    iget-object v2, v0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-static {v2, v6}, Lcom/android/server/am/BroadcastRecord;->calculateBlockedUntilBeyondCount(Ljava/util/List;Z)[I

    move-result-object v2

    iput-object v2, v0, Lcom/android/server/am/BroadcastRecord;->blockedUntilBeyondCount:[I

    .line 469
    iget-object v2, v0, Lcom/android/server/am/BroadcastRecord;->delivery:[I

    array-length v2, v2

    new-array v2, v2, [J

    iput-object v2, v0, Lcom/android/server/am/BroadcastRecord;->scheduledTime:[J

    .line 470
    iget-object v2, v0, Lcom/android/server/am/BroadcastRecord;->delivery:[I

    array-length v2, v2

    new-array v2, v2, [J

    iput-object v2, v0, Lcom/android/server/am/BroadcastRecord;->terminalTime:[J

    .line 471
    move-object/from16 v2, p16

    iput-object v2, v0, Lcom/android/server/am/BroadcastRecord;->resultToApp:Lcom/android/server/am/ProcessRecord;

    .line 472
    iput-object v5, v0, Lcom/android/server/am/BroadcastRecord;->resultTo:Landroid/content/IIntentReceiver;

    .line 473
    move/from16 v1, p18

    iput v1, v0, Lcom/android/server/am/BroadcastRecord;->resultCode:I

    .line 474
    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/android/server/am/BroadcastRecord;->resultData:Ljava/lang/String;

    .line 475
    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/android/server/am/BroadcastRecord;->resultExtras:Landroid/os/Bundle;

    .line 476
    iput-boolean v6, v0, Lcom/android/server/am/BroadcastRecord;->ordered:Z

    .line 477
    move/from16 v1, p22

    iput-boolean v1, v0, Lcom/android/server/am/BroadcastRecord;->sticky:Z

    .line 478
    move/from16 v1, p23

    iput-boolean v1, v0, Lcom/android/server/am/BroadcastRecord;->initialSticky:Z

    .line 479
    iget-object v1, v0, Lcom/android/server/am/BroadcastRecord;->blockedUntilBeyondCount:[I

    invoke-static {v1, v6}, Lcom/android/server/am/BroadcastRecord;->isPrioritized([IZ)Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/server/am/BroadcastRecord;->prioritized:Z

    .line 480
    move/from16 v1, p24

    iput v1, v0, Lcom/android/server/am/BroadcastRecord;->userId:I

    .line 481
    const/4 v1, 0x0

    iput v1, v0, Lcom/android/server/am/BroadcastRecord;->nextReceiver:I

    .line 482
    iput v1, v0, Lcom/android/server/am/BroadcastRecord;->state:I

    .line 483
    move-object/from16 v1, p26

    iput-object v1, v0, Lcom/android/server/am/BroadcastRecord;->mBackgroundStartPrivileges:Landroid/app/BackgroundStartPrivileges;

    .line 484
    move/from16 v1, p27

    iput-boolean v1, v0, Lcom/android/server/am/BroadcastRecord;->timeoutExempt:Z

    .line 485
    iget-object v1, v0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    const/16 v17, 0x1

    if-eqz v1, :cond_e3

    iget-object v1, v0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    invoke-virtual {v1}, Landroid/app/BroadcastOptions;->isAlarmBroadcast()Z

    move-result v1

    if-eqz v1, :cond_e3

    move/from16 v1, v17

    goto :goto_e4

    :cond_e3
    const/4 v1, 0x0

    :goto_e4
    iput-boolean v1, v0, Lcom/android/server/am/BroadcastRecord;->alarm:Z

    .line 486
    iget-object v1, v0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    if-eqz v1, :cond_f5

    iget-object v1, v0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    invoke-virtual {v1}, Landroid/app/BroadcastOptions;->isPushMessagingBroadcast()Z

    move-result v1

    if-eqz v1, :cond_f5

    move/from16 v1, v17

    goto :goto_f6

    :cond_f5
    const/4 v1, 0x0

    :goto_f6
    iput-boolean v1, v0, Lcom/android/server/am/BroadcastRecord;->pushMessage:Z

    .line 487
    iget-object v1, v0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    if-eqz v1, :cond_107

    iget-object v1, v0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    invoke-virtual {v1}, Landroid/app/BroadcastOptions;->isPushMessagingOverQuotaBroadcast()Z

    move-result v1

    if-eqz v1, :cond_107

    move/from16 v1, v17

    goto :goto_108

    :cond_107
    const/4 v1, 0x0

    :goto_108
    iput-boolean v1, v0, Lcom/android/server/am/BroadcastRecord;->pushMessageOverQuota:Z

    .line 488
    iget-object v1, v0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    if-eqz v1, :cond_119

    iget-object v1, v0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    invoke-virtual {v1}, Landroid/app/BroadcastOptions;->isInteractive()Z

    move-result v1

    if-eqz v1, :cond_119

    move/from16 v1, v17

    goto :goto_11a

    :cond_119
    const/4 v1, 0x0

    :goto_11a
    iput-boolean v1, v0, Lcom/android/server/am/BroadcastRecord;->interactive:Z

    .line 489
    iget-object v1, v0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    if-eqz v1, :cond_12b

    iget-object v1, v0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    invoke-virtual {v1}, Landroid/app/BroadcastOptions;->isShareIdentityEnabled()Z

    move-result v1

    if-eqz v1, :cond_12b

    move/from16 v1, v17

    goto :goto_12c

    :cond_12b
    const/4 v1, 0x0

    :goto_12c
    iput-boolean v1, v0, Lcom/android/server/am/BroadcastRecord;->shareIdentity:Z

    .line 490
    move-object/from16 v1, p28

    iput-object v1, v0, Lcom/android/server/am/BroadcastRecord;->filterExtrasForReceiver:Ljava/util/function/BiFunction;

    .line 491
    move/from16 v1, p25

    iput v1, v0, Lcom/android/server/am/BroadcastRecord;->originalStickyCallingUid:I

    .line 492
    return-void

    .line 443
    :cond_137
    move-object/from16 v7, p1

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move/from16 v10, p6

    move/from16 v12, p8

    move-object/from16 v13, p9

    move-object/from16 v14, p10

    move-object/from16 v15, p11

    move-object/from16 v2, p16

    move/from16 v1, p25

    move/from16 v11, p29

    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Can\'t construct with a null intent"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method constructor <init>(Lcom/android/server/am/BroadcastQueue;Landroid/content/Intent;Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;IIZLjava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILandroid/app/BroadcastOptions;Ljava/util/List;Lcom/android/server/am/ProcessRecord;Landroid/content/IIntentReceiver;ILjava/lang/String;Landroid/os/Bundle;ZZZILandroid/app/BackgroundStartPrivileges;ZLjava/util/function/BiFunction;I)V
    .registers 59
    .param p1, "queue"    # Lcom/android/server/am/BroadcastQueue;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "callerApp"    # Lcom/android/server/am/ProcessRecord;
    .param p4, "callerPackage"    # Ljava/lang/String;
    .param p5, "callerFeatureId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "callingPid"    # I
    .param p7, "callingUid"    # I
    .param p8, "callerInstantApp"    # Z
    .param p9, "resolvedType"    # Ljava/lang/String;
    .param p10, "requiredPermissions"    # [Ljava/lang/String;
    .param p11, "excludedPermissions"    # [Ljava/lang/String;
    .param p12, "excludedPackages"    # [Ljava/lang/String;
    .param p13, "appOp"    # I
    .param p14, "options"    # Landroid/app/BroadcastOptions;
    .param p15, "receivers"    # Ljava/util/List;
    .param p16, "resultToApp"    # Lcom/android/server/am/ProcessRecord;
    .param p17, "resultTo"    # Landroid/content/IIntentReceiver;
    .param p18, "resultCode"    # I
    .param p19, "resultData"    # Ljava/lang/String;
    .param p20, "resultExtras"    # Landroid/os/Bundle;
    .param p21, "serialized"    # Z
    .param p22, "sticky"    # Z
    .param p23, "initialSticky"    # Z
    .param p24, "userId"    # I
    .param p25, "backgroundStartPrivileges"    # Landroid/app/BackgroundStartPrivileges;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p26, "timeoutExempt"    # Z
    .param p27    # Ljava/util/function/BiFunction;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p28, "callerAppProcessState"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/am/BroadcastQueue;",
            "Landroid/content/Intent;",
            "Lcom/android/server/am/ProcessRecord;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIZ",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "I",
            "Landroid/app/BroadcastOptions;",
            "Ljava/util/List;",
            "Lcom/android/server/am/ProcessRecord;",
            "Landroid/content/IIntentReceiver;",
            "I",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            "ZZZI",
            "Landroid/app/BackgroundStartPrivileges;",
            "Z",
            "Ljava/util/function/BiFunction<",
            "Ljava/lang/Integer;",
            "Landroid/os/Bundle;",
            "Landroid/os/Bundle;",
            ">;I)V"
        }
    .end annotation

    .line 420
    .local p27, "filterExtrasForReceiver":Ljava/util/function/BiFunction;, "Ljava/util/function/BiFunction<Ljava/lang/Integer;Landroid/os/Bundle;Landroid/os/Bundle;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move/from16 v13, p13

    move-object/from16 v14, p14

    move-object/from16 v15, p15

    move-object/from16 v16, p16

    move-object/from16 v17, p17

    move/from16 v18, p18

    move-object/from16 v19, p19

    move-object/from16 v20, p20

    move/from16 v21, p21

    move/from16 v22, p22

    move/from16 v23, p23

    move/from16 v24, p24

    move-object/from16 v26, p25

    move/from16 v27, p26

    move-object/from16 v28, p27

    move/from16 v29, p28

    const/16 v25, -0x1

    invoke-direct/range {v0 .. v29}, Lcom/android/server/am/BroadcastRecord;-><init>(Lcom/android/server/am/BroadcastQueue;Landroid/content/Intent;Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;IIZLjava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILandroid/app/BroadcastOptions;Ljava/util/List;Lcom/android/server/am/ProcessRecord;Landroid/content/IIntentReceiver;ILjava/lang/String;Landroid/os/Bundle;ZZZIILandroid/app/BackgroundStartPrivileges;ZLjava/util/function/BiFunction;I)V

    .line 426
    return-void
.end method

.method private constructor <init>(Lcom/android/server/am/BroadcastRecord;Landroid/content/Intent;)V
    .registers 5
    .param p1, "from"    # Lcom/android/server/am/BroadcastRecord;
    .param p2, "newIntent"    # Landroid/content/Intent;

    .line 498
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 499
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p2

    check-cast v0, Landroid/content/Intent;

    iput-object p2, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    .line 500
    invoke-virtual {p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->targetComp:Landroid/content/ComponentName;

    .line 502
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->callerApp:Lcom/android/server/am/ProcessRecord;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->callerApp:Lcom/android/server/am/ProcessRecord;

    .line 503
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->callerPackage:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->callerPackage:Ljava/lang/String;

    .line 504
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->callerFeatureId:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->callerFeatureId:Ljava/lang/String;

    .line 505
    iget v0, p1, Lcom/android/server/am/BroadcastRecord;->callingPid:I

    iput v0, p0, Lcom/android/server/am/BroadcastRecord;->callingPid:I

    .line 506
    iget v0, p1, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    iput v0, p0, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    .line 507
    iget v0, p1, Lcom/android/server/am/BroadcastRecord;->callerProcState:I

    iput v0, p0, Lcom/android/server/am/BroadcastRecord;->callerProcState:I

    .line 508
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->callerInstantApp:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->callerInstantApp:Z

    .line 509
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->callerInstrumented:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->callerInstrumented:Z

    .line 510
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->ordered:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->ordered:Z

    .line 511
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->sticky:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->sticky:Z

    .line 512
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->initialSticky:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->initialSticky:Z

    .line 513
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->prioritized:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->prioritized:Z

    .line 514
    iget v0, p1, Lcom/android/server/am/BroadcastRecord;->userId:I

    iput v0, p0, Lcom/android/server/am/BroadcastRecord;->userId:I

    .line 515
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->resolvedType:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->resolvedType:Ljava/lang/String;

    .line 516
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->requiredPermissions:[Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->requiredPermissions:[Ljava/lang/String;

    .line 517
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->excludedPermissions:[Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->excludedPermissions:[Ljava/lang/String;

    .line 518
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->excludedPackages:[Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->excludedPackages:[Ljava/lang/String;

    .line 519
    iget v0, p1, Lcom/android/server/am/BroadcastRecord;->appOp:I

    iput v0, p0, Lcom/android/server/am/BroadcastRecord;->appOp:I

    .line 520
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    .line 521
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    .line 522
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->delivery:[I

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->delivery:[I

    .line 523
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->deliveryReasons:[Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->deliveryReasons:[Ljava/lang/String;

    .line 524
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->deferUntilActive:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->deferUntilActive:Z

    .line 525
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->blockedUntilBeyondCount:[I

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->blockedUntilBeyondCount:[I

    .line 526
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->scheduledTime:[J

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->scheduledTime:[J

    .line 527
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->terminalTime:[J

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->terminalTime:[J

    .line 528
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->resultToApp:Lcom/android/server/am/ProcessRecord;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->resultToApp:Lcom/android/server/am/ProcessRecord;

    .line 529
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->resultTo:Landroid/content/IIntentReceiver;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->resultTo:Landroid/content/IIntentReceiver;

    .line 530
    iget-wide v0, p1, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    iput-wide v0, p0, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    .line 531
    iget-wide v0, p1, Lcom/android/server/am/BroadcastRecord;->enqueueRealTime:J

    iput-wide v0, p0, Lcom/android/server/am/BroadcastRecord;->enqueueRealTime:J

    .line 532
    iget-wide v0, p1, Lcom/android/server/am/BroadcastRecord;->enqueueClockTime:J

    iput-wide v0, p0, Lcom/android/server/am/BroadcastRecord;->enqueueClockTime:J

    .line 533
    iget-wide v0, p1, Lcom/android/server/am/BroadcastRecord;->dispatchTime:J

    iput-wide v0, p0, Lcom/android/server/am/BroadcastRecord;->dispatchTime:J

    .line 534
    iget-wide v0, p1, Lcom/android/server/am/BroadcastRecord;->dispatchRealTime:J

    iput-wide v0, p0, Lcom/android/server/am/BroadcastRecord;->dispatchRealTime:J

    .line 535
    iget-wide v0, p1, Lcom/android/server/am/BroadcastRecord;->dispatchClockTime:J

    iput-wide v0, p0, Lcom/android/server/am/BroadcastRecord;->dispatchClockTime:J

    .line 536
    iget-wide v0, p1, Lcom/android/server/am/BroadcastRecord;->receiverTime:J

    iput-wide v0, p0, Lcom/android/server/am/BroadcastRecord;->receiverTime:J

    .line 537
    iget-wide v0, p1, Lcom/android/server/am/BroadcastRecord;->finishTime:J

    iput-wide v0, p0, Lcom/android/server/am/BroadcastRecord;->finishTime:J

    .line 538
    iget v0, p1, Lcom/android/server/am/BroadcastRecord;->resultCode:I

    iput v0, p0, Lcom/android/server/am/BroadcastRecord;->resultCode:I

    .line 539
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->resultData:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->resultData:Ljava/lang/String;

    .line 540
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->resultExtras:Landroid/os/Bundle;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->resultExtras:Landroid/os/Bundle;

    .line 541
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->resultAbort:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->resultAbort:Z

    .line 542
    iget v0, p1, Lcom/android/server/am/BroadcastRecord;->nextReceiver:I

    iput v0, p0, Lcom/android/server/am/BroadcastRecord;->nextReceiver:I

    .line 543
    iget v0, p1, Lcom/android/server/am/BroadcastRecord;->state:I

    iput v0, p0, Lcom/android/server/am/BroadcastRecord;->state:I

    .line 544
    iget v0, p1, Lcom/android/server/am/BroadcastRecord;->anrCount:I

    iput v0, p0, Lcom/android/server/am/BroadcastRecord;->anrCount:I

    .line 545
    iget v0, p1, Lcom/android/server/am/BroadcastRecord;->manifestCount:I

    iput v0, p0, Lcom/android/server/am/BroadcastRecord;->manifestCount:I

    .line 546
    iget v0, p1, Lcom/android/server/am/BroadcastRecord;->manifestSkipCount:I

    iput v0, p0, Lcom/android/server/am/BroadcastRecord;->manifestSkipCount:I

    .line 547
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->queue:Lcom/android/server/am/BroadcastQueue;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->queue:Lcom/android/server/am/BroadcastQueue;

    .line 548
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->mBackgroundStartPrivileges:Landroid/app/BackgroundStartPrivileges;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->mBackgroundStartPrivileges:Landroid/app/BackgroundStartPrivileges;

    .line 549
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->timeoutExempt:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->timeoutExempt:Z

    .line 550
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->alarm:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->alarm:Z

    .line 551
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->pushMessage:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->pushMessage:Z

    .line 552
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->pushMessageOverQuota:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->pushMessageOverQuota:Z

    .line 553
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->interactive:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->interactive:Z

    .line 554
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->shareIdentity:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->shareIdentity:Z

    .line 555
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->urgent:Z

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->urgent:Z

    .line 556
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->filterExtrasForReceiver:Ljava/util/function/BiFunction;

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->filterExtrasForReceiver:Ljava/util/function/BiFunction;

    .line 557
    iget v0, p1, Lcom/android/server/am/BroadcastRecord;->originalStickyCallingUid:I

    iput v0, p0, Lcom/android/server/am/BroadcastRecord;->originalStickyCallingUid:I

    .line 558
    return-void
.end method

.method private static areMatchingKeysEqual(Lcom/android/server/am/BroadcastRecord;Lcom/android/server/am/BroadcastRecord;)Z
    .registers 7
    .param p0, "newRecord"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "oldRecord"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1072
    invoke-static {p0}, Lcom/android/server/am/BroadcastRecord;->getDeliveryGroupMatchingNamespaceFragment(Lcom/android/server/am/BroadcastRecord;)Ljava/lang/String;

    move-result-object v0

    .line 1073
    .local v0, "newNamespaceFragment":Ljava/lang/String;
    invoke-static {p1}, Lcom/android/server/am/BroadcastRecord;->getDeliveryGroupMatchingNamespaceFragment(Lcom/android/server/am/BroadcastRecord;)Ljava/lang/String;

    move-result-object v1

    .line 1074
    .local v1, "oldNamespaceFragment":Ljava/lang/String;
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    .line 1075
    const/4 v2, 0x0

    return v2

    .line 1078
    :cond_10
    invoke-static {p0}, Lcom/android/server/am/BroadcastRecord;->getDeliveryGroupMatchingKeyFragment(Lcom/android/server/am/BroadcastRecord;)Ljava/lang/String;

    move-result-object v2

    .line 1079
    .local v2, "newKeyFragment":Ljava/lang/String;
    invoke-static {p1}, Lcom/android/server/am/BroadcastRecord;->getDeliveryGroupMatchingKeyFragment(Lcom/android/server/am/BroadcastRecord;)Ljava/lang/String;

    move-result-object v3

    .line 1080
    .local v3, "oldKeyFragment":Ljava/lang/String;
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    return v4
.end method

.method static calculateBlockedUntilBeyondCount(Ljava/util/List;Z)[I
    .registers 8
    .param p0    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "ordered"    # Z
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;Z)[I"
        }
    .end annotation

    .line 757
    .local p0, "receivers":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    .line 758
    .local v0, "N":I
    new-array v1, v0, [I

    .line 759
    .local v1, "blockedUntilBeyondCount":[I
    const/4 v2, 0x0

    .line 760
    .local v2, "lastPriority":I
    const/4 v3, 0x0

    .line 761
    .local v3, "lastPriorityIndex":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_9
    if-ge v4, v0, :cond_27

    .line 762
    if-eqz p1, :cond_10

    .line 765
    aput v4, v1, v4

    goto :goto_24

    .line 769
    :cond_10
    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/android/server/am/BroadcastRecord;->getReceiverPriority(Ljava/lang/Object;)I

    move-result v5

    .line 770
    .local v5, "thisPriority":I
    if-eqz v4, :cond_1c

    if-eq v5, v2, :cond_1d

    :cond_1c
    goto :goto_20

    .line 775
    :cond_1d
    aput v3, v1, v4

    goto :goto_24

    .line 771
    :goto_20
    move v2, v5

    .line 772
    move v3, v4

    .line 773
    aput v4, v1, v4

    .line 761
    .end local v5    # "thisPriority":I
    :goto_24
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    :cond_27
    nop

    .line 781
    .end local v4    # "i":I
    if-lez v0, :cond_34

    add-int/lit8 v4, v0, -0x1

    aget v4, v1, v4

    if-nez v4, :cond_34

    .line 782
    const/4 v4, -0x1

    invoke-static {v1, v4}, Ljava/util/Arrays;->fill([II)V

    .line 784
    :cond_34
    return-object v1
.end method

.method static calculateDeferUntilActive(ILandroid/app/BroadcastOptions;Landroid/content/IIntentReceiver;ZZ)Z
    .registers 8
    .param p0, "callingUid"    # I
    .param p1, "options"    # Landroid/app/BroadcastOptions;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "resultTo"    # Landroid/content/IIntentReceiver;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "ordered"    # Z
    .param p4, "urgent"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 870
    const/4 v0, 0x0

    if-eqz p3, :cond_4

    .line 871
    return v0

    .line 875
    :cond_4
    const/4 v1, 0x1

    if-nez p3, :cond_a

    if-eqz p2, :cond_a

    .line 876
    return v1

    .line 881
    :cond_a
    if-eqz p1, :cond_16

    .line 882
    invoke-virtual {p1}, Landroid/app/BroadcastOptions;->getDeferralPolicy()I

    move-result v2

    packed-switch v2, :pswitch_data_26

    goto :goto_16

    .line 884
    :pswitch_14
    return v1

    .line 886
    :pswitch_15
    return v0

    .line 891
    :cond_16
    :goto_16
    if-eqz p4, :cond_19

    .line 892
    return v0

    .line 896
    :cond_19
    sget-boolean v2, Lcom/android/server/am/BroadcastRecord;->CORE_DEFER_UNTIL_ACTIVE:Z

    if-eqz v2, :cond_24

    invoke-static {p0}, Landroid/os/UserHandle;->isCore(I)Z

    move-result v2

    if-eqz v2, :cond_24

    .line 897
    return v1

    .line 899
    :cond_24
    return v0

    nop

    :pswitch_data_26
    .packed-switch 0x1
        :pswitch_15
        :pswitch_14
    .end packed-switch
.end method

.method static calculateUrgent(Landroid/content/Intent;Landroid/app/BroadcastOptions;)Z
    .registers 4
    .param p0, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "options"    # Landroid/app/BroadcastOptions;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 847
    invoke-virtual {p0}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, 0x10000000

    and-int/2addr v0, v1

    const/4 v1, 0x1

    if-eqz v0, :cond_b

    .line 848
    return v1

    .line 850
    :cond_b
    if-eqz p1, :cond_1b

    .line 851
    invoke-virtual {p1}, Landroid/app/BroadcastOptions;->isInteractive()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 852
    return v1

    .line 854
    :cond_14
    invoke-virtual {p1}, Landroid/app/BroadcastOptions;->isAlarmBroadcast()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 855
    return v1

    .line 858
    :cond_1b
    const/4 v0, 0x0

    return v0
.end method

.method static deliveryStateToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "deliveryState"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 205
    packed-switch p0, :pswitch_data_1e

    .line 213
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 212
    :pswitch_8
    const-string v0, "DEFERRED"

    return-object v0

    .line 211
    :pswitch_b
    const-string v0, "FAILURE"

    return-object v0

    .line 210
    :pswitch_e
    const-string v0, "SCHEDULED"

    return-object v0

    .line 209
    :pswitch_11
    const-string v0, "TIMEOUT"

    return-object v0

    .line 208
    :pswitch_14
    const-string v0, "SKIPPED"

    return-object v0

    .line 207
    :pswitch_17
    const-string v0, "DELIVERED"

    return-object v0

    .line 206
    :pswitch_1a
    const-string v0, "PENDING"

    return-object v0

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method

.method private static getDeliveryGroupMatchingFilter(Lcom/android/server/am/BroadcastRecord;)Landroid/content/IntentFilter;
    .registers 2
    .param p0, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1098
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    invoke-virtual {v0}, Landroid/app/BroadcastOptions;->getDeliveryGroupMatchingFilter()Landroid/content/IntentFilter;

    move-result-object v0

    :goto_c
    return-object v0
.end method

.method private static getDeliveryGroupMatchingKeyFragment(Lcom/android/server/am/BroadcastRecord;)Ljava/lang/String;
    .registers 2
    .param p0, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1092
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    if-nez v0, :cond_6

    .line 1093
    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    invoke-virtual {v0}, Landroid/app/BroadcastOptions;->getDeliveryGroupMatchingKeyFragment()Ljava/lang/String;

    move-result-object v0

    .line 1092
    :goto_c
    return-object v0
.end method

.method private static getDeliveryGroupMatchingNamespaceFragment(Lcom/android/server/am/BroadcastRecord;)Ljava/lang/String;
    .registers 2
    .param p0, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1086
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    if-nez v0, :cond_6

    .line 1087
    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    invoke-virtual {v0}, Landroid/app/BroadcastOptions;->getDeliveryGroupMatchingNamespaceFragment()Ljava/lang/String;

    move-result-object v0

    .line 1086
    :goto_c
    return-object v0
.end method

.method static getReceiverClassName(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2
    .param p0, "receiver"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 812
    instance-of v0, p0, Lcom/android/server/am/BroadcastFilter;

    if-eqz v0, :cond_c

    .line 813
    move-object v0, p0

    check-cast v0, Lcom/android/server/am/BroadcastFilter;

    invoke-virtual {v0}, Lcom/android/server/am/BroadcastFilter;->getReceiverClassName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 815
    :cond_c
    move-object v0, p0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method static getReceiverPackageName(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2
    .param p0, "receiver"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 804
    instance-of v0, p0, Lcom/android/server/am/BroadcastFilter;

    if-eqz v0, :cond_10

    .line 805
    move-object v0, p0

    check-cast v0, Lcom/android/server/am/BroadcastFilter;

    iget-object v0, v0, Lcom/android/server/am/BroadcastFilter;->receiverList:Lcom/android/server/am/ReceiverList;

    iget-object v0, v0, Lcom/android/server/am/ReceiverList;->app:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    return-object v0

    .line 807
    :cond_10
    move-object v0, p0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method static getReceiverPriority(Ljava/lang/Object;)I
    .registers 2
    .param p0, "receiver"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 820
    instance-of v0, p0, Lcom/android/server/am/BroadcastFilter;

    if-eqz v0, :cond_c

    .line 821
    move-object v0, p0

    check-cast v0, Lcom/android/server/am/BroadcastFilter;

    invoke-virtual {v0}, Landroid/content/IntentFilter;->getPriority()I

    move-result v0

    return v0

    .line 823
    :cond_c
    move-object v0, p0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget v0, v0, Landroid/content/pm/ResolveInfo;->priority:I

    return v0
.end method

.method static getReceiverProcessName(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2
    .param p0, "receiver"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 796
    instance-of v0, p0, Lcom/android/server/am/BroadcastFilter;

    if-eqz v0, :cond_e

    .line 797
    move-object v0, p0

    check-cast v0, Lcom/android/server/am/BroadcastFilter;

    iget-object v0, v0, Lcom/android/server/am/BroadcastFilter;->receiverList:Lcom/android/server/am/ReceiverList;

    iget-object v0, v0, Lcom/android/server/am/ReceiverList;->app:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    return-object v0

    .line 799
    :cond_e
    move-object v0, p0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->processName:Ljava/lang/String;

    return-object v0
.end method

.method static getReceiverUid(Ljava/lang/Object;)I
    .registers 2
    .param p0, "receiver"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 788
    instance-of v0, p0, Lcom/android/server/am/BroadcastFilter;

    if-eqz v0, :cond_a

    .line 789
    move-object v0, p0

    check-cast v0, Lcom/android/server/am/BroadcastFilter;

    iget v0, v0, Lcom/android/server/am/BroadcastFilter;->owningUid:I

    return v0

    .line 791
    :cond_a
    move-object v0, p0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    return v0
.end method

.method static isCallerInstrumented(Lcom/android/server/am/ProcessRecord;I)Z
    .registers 5
    .param p0, "callerApp"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p1, "callingUid"    # I

    .line 721
    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    const/4 v1, 0x1

    sparse-switch v0, :sswitch_data_16

    .line 728
    const/4 v0, 0x0

    if-eqz p0, :cond_12

    invoke-virtual {p0}, Lcom/android/server/am/ProcessRecord;->getActiveInstrumentation()Lcom/android/server/am/ActiveInstrumentation;

    move-result-object v2

    if-eqz v2, :cond_12

    goto :goto_13

    :cond_12
    move v1, v0

    :goto_13
    return v1

    .line 726
    :sswitch_14
    return v1

    nop

    :sswitch_data_16
    .sparse-switch
        0x0 -> :sswitch_14
        0x7d0 -> :sswitch_14
    .end sparse-switch
.end method

.method static isDeliveryStateBeyond(I)Z
    .registers 2
    .param p0, "deliveryState"    # I

    .line 238
    packed-switch p0, :pswitch_data_8

    .line 246
    :pswitch_3
    const/4 v0, 0x0

    return v0

    .line 244
    :pswitch_5
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_8
    .packed-switch 0x1
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_3
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

.method static isDeliveryStateTerminal(I)Z
    .registers 2
    .param p0, "deliveryState"    # I

    .line 222
    packed-switch p0, :pswitch_data_8

    .line 229
    :pswitch_3
    const/4 v0, 0x0

    return v0

    .line 227
    :pswitch_5
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_8
    .packed-switch 0x1
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_3
        :pswitch_5
    .end packed-switch
.end method

.method private static isMatchingKeyNull(Lcom/android/server/am/BroadcastRecord;)Z
    .registers 4
    .param p0, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1064
    invoke-static {p0}, Lcom/android/server/am/BroadcastRecord;->getDeliveryGroupMatchingNamespaceFragment(Lcom/android/server/am/BroadcastRecord;)Ljava/lang/String;

    move-result-object v0

    .line 1065
    .local v0, "namespace":Ljava/lang/String;
    invoke-static {p0}, Lcom/android/server/am/BroadcastRecord;->getDeliveryGroupMatchingKeyFragment(Lcom/android/server/am/BroadcastRecord;)Ljava/lang/String;

    move-result-object v1

    .line 1067
    .local v1, "key":Ljava/lang/String;
    if-eqz v0, :cond_c

    if-nez v1, :cond_d

    :cond_c
    goto :goto_f

    :cond_d
    const/4 v2, 0x0

    goto :goto_10

    :goto_f
    const/4 v2, 0x1

    :goto_10
    return v2
.end method

.method static isPrioritized([IZ)Z
    .registers 5
    .param p0, "blockedUntilBeyondCount"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "ordered"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 738
    const/4 v0, 0x0

    if-nez p1, :cond_c

    array-length v1, p0

    if-lez v1, :cond_c

    aget v1, p0, v0

    const/4 v2, -0x1

    if-eq v1, v2, :cond_c

    const/4 v0, 0x1

    :cond_c
    return v0
.end method

.method static isReceiverEquals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 8
    .param p0, "a"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "b"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 828
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 829
    return v0

    .line 830
    :cond_4
    instance-of v1, p0, Landroid/content/pm/ResolveInfo;

    const/4 v2, 0x0

    if-eqz v1, :cond_33

    instance-of v1, p1, Landroid/content/pm/ResolveInfo;

    if-eqz v1, :cond_33

    .line 831
    move-object v1, p0

    check-cast v1, Landroid/content/pm/ResolveInfo;

    .line 832
    .local v1, "infoA":Landroid/content/pm/ResolveInfo;
    move-object v3, p1

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 833
    .local v3, "infoB":Landroid/content/pm/ResolveInfo;
    iget-object v4, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v5, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    nop

    if-eqz v4, :cond_31

    iget-object v4, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    iget-object v5, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 834
    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_31

    goto :goto_32

    :cond_31
    move v0, v2

    .line 833
    :goto_32
    return v0

    .line 836
    .end local v1    # "infoA":Landroid/content/pm/ResolveInfo;
    .end local v3    # "infoB":Landroid/content/pm/ResolveInfo;
    :cond_33
    return v2
.end method

.method private static matchesDeliveryGroup(Lcom/android/server/am/BroadcastRecord;Lcom/android/server/am/BroadcastRecord;)Z
    .registers 5
    .param p0, "newRecord"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "oldRecord"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1050
    invoke-static {p0}, Lcom/android/server/am/BroadcastRecord;->getDeliveryGroupMatchingFilter(Lcom/android/server/am/BroadcastRecord;)Landroid/content/IntentFilter;

    move-result-object v0

    .line 1053
    .local v0, "newMatchingFilter":Landroid/content/IntentFilter;
    invoke-static {p0}, Lcom/android/server/am/BroadcastRecord;->isMatchingKeyNull(Lcom/android/server/am/BroadcastRecord;)Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-static {p1}, Lcom/android/server/am/BroadcastRecord;->isMatchingKeyNull(Lcom/android/server/am/BroadcastRecord;)Z

    move-result v1

    if-eqz v1, :cond_1b

    if-nez v0, :cond_1b

    .line 1055
    iget-object v1, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    iget-object v2, p1, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v1, v2}, Landroid/content/Intent;->filterEquals(Landroid/content/Intent;)Z

    move-result v1

    return v1

    .line 1057
    :cond_1b
    if-eqz v0, :cond_2b

    invoke-virtual {v0}, Landroid/content/IntentFilter;->asPredicate()Ljava/util/function/Predicate;

    move-result-object v1

    iget-object v2, p1, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-interface {v1, v2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 1058
    const/4 v1, 0x0

    return v1

    .line 1060
    :cond_2b
    invoke-static {p0, p1}, Lcom/android/server/am/BroadcastRecord;->areMatchingKeysEqual(Lcom/android/server/am/BroadcastRecord;Lcom/android/server/am/BroadcastRecord;)Z

    move-result v1

    return v1
.end method


# virtual methods
.method allReceiversPending()Z
    .registers 5

    .line 1109
    iget v0, p0, Lcom/android/server/am/BroadcastRecord;->terminalCount:I

    if-nez v0, :cond_e

    iget-wide v0, p0, Lcom/android/server/am/BroadcastRecord;->dispatchTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method applySingletonPolicy(Lcom/android/server/am/ActivityManagerService;)V
    .registers 10
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 997
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    if-nez v0, :cond_5

    return-void

    .line 998
    :cond_5
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_6
    iget-object v1, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5c

    .line 999
    iget-object v1, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 1000
    .local v1, "receiver":Ljava/lang/Object;
    instance-of v2, v1, Landroid/content/pm/ResolveInfo;

    if-eqz v2, :cond_59

    .line 1001
    move-object v2, v1

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 1002
    .local v2, "info":Landroid/content/pm/ResolveInfo;
    const/4 v3, 0x0

    .line 1004
    .local v3, "isSingleton":Z
    :try_start_1c
    iget-object v4, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->processName:Ljava/lang/String;

    iget-object v5, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v6, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    iget-object v7, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget v7, v7, Landroid/content/pm/ActivityInfo;->flags:I

    invoke-virtual {p1, v4, v5, v6, v7}, Lcom/android/server/am/ActivityManagerService;->isSingleton(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;I)Z

    move-result v4
    :try_end_30
    .catch Ljava/lang/SecurityException; {:try_start_1c .. :try_end_30} :catch_32

    move v3, v4

    .line 1009
    goto :goto_3a

    .line 1007
    :catch_32
    move-exception v4

    .line 1008
    .local v4, "e":Ljava/lang/SecurityException;
    invoke-virtual {v4}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/android/server/am/BroadcastQueue;->logw(Ljava/lang/String;)V

    .line 1010
    .end local v4    # "e":Ljava/lang/SecurityException;
    :goto_3a
    iget-object v4, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 1011
    .local v4, "receiverUid":I
    iget v5, p0, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    const/16 v6, 0x3e8

    if-eq v5, v6, :cond_59

    if-eqz v3, :cond_59

    iget v5, p0, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    .line 1012
    invoke-virtual {p1, v5, v4}, Lcom/android/server/am/ActivityManagerService;->isValidSingletonCall(II)Z

    move-result v5

    if-eqz v5, :cond_59

    .line 1013
    iget-object v5, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    const/4 v6, 0x0

    invoke-virtual {p1, v5, v6}, Lcom/android/server/am/ActivityManagerService;->getActivityInfoForUser(Landroid/content/pm/ActivityInfo;I)Landroid/content/pm/ActivityInfo;

    move-result-object v5

    iput-object v5, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 998
    .end local v1    # "receiver":Ljava/lang/Object;
    .end local v2    # "info":Landroid/content/pm/ResolveInfo;
    .end local v3    # "isSingleton":Z
    .end local v4    # "receiverUid":I
    :cond_59
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_5c
    nop

    .line 1018
    .end local v0    # "i":I
    return-void
.end method

.method calculateTypeForLogging()I
    .registers 3

    .line 904
    const/4 v0, 0x0

    .line 905
    .local v0, "type":I
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastRecord;->isForeground()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 906
    or-int/lit8 v0, v0, 0x2

    goto :goto_c

    .line 908
    :cond_a
    or-int/lit8 v0, v0, 0x1

    .line 910
    :goto_c
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastRecord;->alarm:Z

    if-eqz v1, :cond_12

    .line 911
    or-int/lit8 v0, v0, 0x4

    .line 913
    :cond_12
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastRecord;->interactive:Z

    if-eqz v1, :cond_18

    .line 914
    or-int/lit8 v0, v0, 0x8

    .line 916
    :cond_18
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastRecord;->ordered:Z

    if-eqz v1, :cond_1e

    .line 917
    or-int/lit8 v0, v0, 0x10

    .line 919
    :cond_1e
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastRecord;->prioritized:Z

    if-eqz v1, :cond_24

    .line 920
    or-int/lit8 v0, v0, 0x20

    .line 922
    :cond_24
    iget-object v1, p0, Lcom/android/server/am/BroadcastRecord;->resultTo:Landroid/content/IIntentReceiver;

    if-eqz v1, :cond_2a

    .line 923
    or-int/lit8 v0, v0, 0x40

    .line 925
    :cond_2a
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastRecord;->deferUntilActive:Z

    if-eqz v1, :cond_30

    .line 926
    or-int/lit16 v0, v0, 0x80

    .line 928
    :cond_30
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastRecord;->pushMessage:Z

    if-eqz v1, :cond_36

    .line 929
    or-int/lit16 v0, v0, 0x100

    .line 931
    :cond_36
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastRecord;->pushMessageOverQuota:Z

    if-eqz v1, :cond_3c

    .line 932
    or-int/lit16 v0, v0, 0x200

    .line 934
    :cond_3c
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastRecord;->sticky:Z

    if-eqz v1, :cond_42

    .line 935
    or-int/lit16 v0, v0, 0x400

    .line 937
    :cond_42
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastRecord;->initialSticky:Z

    if-eqz v1, :cond_48

    .line 938
    or-int/lit16 v0, v0, 0x800

    .line 940
    :cond_48
    return v0
.end method

.method cleanupDisabledPackageReceiversLocked(Ljava/lang/String;Ljava/util/Set;IZ)Z
    .registers 15
    .param p1, "packageName"    # Ljava/lang/String;
    .param p3, "userId"    # I
    .param p4, "doit"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;IZ)Z"
        }
    .end annotation

    .line 953
    .local p2, "filterByClasses":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 954
    return v1

    .line 957
    :cond_6
    const/4 v0, -0x1

    const/4 v2, 0x1

    if-ne p3, v0, :cond_c

    move v3, v2

    goto :goto_d

    :cond_c
    move v3, v1

    .line 958
    .local v3, "cleanupAllUsers":Z
    :goto_d
    iget v4, p0, Lcom/android/server/am/BroadcastRecord;->userId:I

    if-ne v4, v0, :cond_13

    move v0, v2

    goto :goto_14

    :cond_13
    move v0, v1

    .line 959
    .local v0, "sendToAllUsers":Z
    :goto_14
    iget v4, p0, Lcom/android/server/am/BroadcastRecord;->userId:I

    if-eq v4, p3, :cond_1d

    if-nez v3, :cond_1d

    if-nez v0, :cond_1d

    .line 960
    return v1

    .line 963
    :cond_1d
    const/4 v4, 0x0

    .line 965
    .local v4, "didSomething":Z
    iget-object v5, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v2

    .local v5, "i":I
    :goto_25
    if-ltz v5, :cond_7c

    .line 966
    iget-object v6, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 967
    .local v6, "o":Ljava/lang/Object;
    instance-of v7, v6, Landroid/content/pm/ResolveInfo;

    if-nez v7, :cond_32

    .line 968
    goto :goto_79

    .line 970
    :cond_32
    move-object v7, v6

    check-cast v7, Landroid/content/pm/ResolveInfo;

    iget-object v7, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 972
    .local v7, "info":Landroid/content/pm/ActivityInfo;
    nop

    nop

    if-eqz p1, :cond_54

    iget-object v8, v7, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v8, v8, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 973
    invoke-virtual {v8, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    nop

    if-eqz v8, :cond_52

    nop

    if-eqz p2, :cond_54

    iget-object v8, v7, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 974
    invoke-interface {p2, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_52

    goto :goto_54

    :cond_52
    move v8, v1

    goto :goto_55

    :cond_54
    :goto_54
    move v8, v2

    :goto_55
    nop

    .line 975
    .local v8, "sameComponent":Z
    nop

    nop

    if-eqz v8, :cond_79

    nop

    if-nez v3, :cond_67

    iget-object v9, v7, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v9, v9, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 976
    invoke-static {v9}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v9

    if-ne v9, p3, :cond_79

    .line 977
    :cond_67
    if-nez p4, :cond_6a

    .line 978
    return v2

    .line 980
    :cond_6a
    const/4 v4, 0x1

    .line 981
    iget-object v9, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v9, v5}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 982
    iget v9, p0, Lcom/android/server/am/BroadcastRecord;->nextReceiver:I

    if-ge v5, v9, :cond_79

    .line 983
    iget v9, p0, Lcom/android/server/am/BroadcastRecord;->nextReceiver:I

    sub-int/2addr v9, v2

    iput v9, p0, Lcom/android/server/am/BroadcastRecord;->nextReceiver:I

    .line 965
    .end local v7    # "info":Landroid/content/pm/ActivityInfo;
    .end local v8    # "sameComponent":Z
    :cond_79
    :goto_79
    add-int/lit8 v5, v5, -0x1

    goto :goto_25

    .end local v6    # "o":Ljava/lang/Object;
    :cond_7c
    nop

    .line 987
    .end local v5    # "i":I
    iget v1, p0, Lcom/android/server/am/BroadcastRecord;->nextReceiver:I

    iget-object v2, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Lcom/android/server/am/BroadcastRecord;->nextReceiver:I

    .line 989
    return v4
.end method

.method clearMatchingRecordsCache()V
    .registers 2

    .line 1136
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/am/BroadcastRecord;->mMatchingRecordsCache:Landroid/util/ArrayMap;

    .line 1137
    return-void
.end method

.method containsAllReceivers(Ljava/util/List;)Z
    .registers 5
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    .line 1030
    .local p1, "otherReceivers":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_6
    if-ltz v0, :cond_17

    .line 1031
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/am/BroadcastRecord;->containsReceiver(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_14

    .line 1032
    const/4 v1, 0x0

    return v1

    .line 1030
    :cond_14
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_17
    nop

    .line 1035
    .end local v0    # "i":I
    return v1
.end method

.method containsReceiver(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "receiver"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1021
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_1a

    .line 1022
    iget-object v2, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/android/server/am/BroadcastRecord;->isReceiverEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 1023
    return v1

    .line 1021
    :cond_17
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_1a
    nop

    .line 1026
    .end local v0    # "i":I
    const/4 v0, 0x0

    return v0
.end method

.method copyEnqueueTimeFrom(Lcom/android/server/am/BroadcastRecord;)V
    .registers 4
    .param p1, "replacedBroadcast"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 645
    iget-wide v0, p0, Lcom/android/server/am/BroadcastRecord;->enqueueClockTime:J

    iput-wide v0, p0, Lcom/android/server/am/BroadcastRecord;->originalEnqueueClockTime:J

    .line 646
    iget-wide v0, p1, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    iput-wide v0, p0, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    .line 647
    iget-wide v0, p1, Lcom/android/server/am/BroadcastRecord;->enqueueRealTime:J

    iput-wide v0, p0, Lcom/android/server/am/BroadcastRecord;->enqueueRealTime:J

    .line 648
    iget-wide v0, p1, Lcom/android/server/am/BroadcastRecord;->enqueueClockTime:J

    iput-wide v0, p0, Lcom/android/server/am/BroadcastRecord;->enqueueClockTime:J

    .line 649
    return-void
.end method

.method dump(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/text/SimpleDateFormat;)V
    .registers 24
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;
    .param p3, "sdf"    # Ljava/text/SimpleDateFormat;
    .annotation build Ldalvik/annotation/optimization/NeverCompile;
    .end annotation

    .line 266
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 268
    .local v3, "now":J
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    const-string v5, " to user "

    invoke-virtual {v1, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v5, v0, Lcom/android/server/am/BroadcastRecord;->userId:I

    invoke-virtual {v1, v5}, Ljava/io/PrintWriter;->println(I)V

    .line 269
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v5, v0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v5}, Landroid/content/Intent;->toInsecureString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 270
    iget-object v5, v0, Lcom/android/server/am/BroadcastRecord;->targetComp:Landroid/content/ComponentName;

    if-eqz v5, :cond_45

    iget-object v5, v0, Lcom/android/server/am/BroadcastRecord;->targetComp:Landroid/content/ComponentName;

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v6}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v6

    if-eq v5, v6, :cond_45

    .line 271
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v5, "  targetComp: "

    invoke-virtual {v1, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v5, v0, Lcom/android/server/am/BroadcastRecord;->targetComp:Landroid/content/ComponentName;

    invoke-virtual {v5}, Landroid/content/ComponentName;->toShortString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 273
    :cond_45
    iget-object v5, v0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v5}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    .line 274
    .local v5, "bundle":Landroid/os/Bundle;
    if-eqz v5, :cond_5c

    .line 275
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, "  extras: "

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 277
    :cond_5c
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, "caller="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->callerPackage:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, " "

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 278
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->callerApp:Lcom/android/server/am/ProcessRecord;

    if-eqz v6, :cond_79

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->callerApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v6}, Lcom/android/server/am/ProcessRecord;->toShortString()Ljava/lang/String;

    move-result-object v6

    goto :goto_7c

    :cond_79
    const-string/jumbo v6, "null"

    :goto_7c
    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 279
    const-string v6, " pid="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->callingPid:I

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(I)V

    .line 280
    const-string v6, " uid="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(I)V

    .line 281
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->requiredPermissions:[Ljava/lang/String;

    const/4 v7, -0x1

    if-eqz v6, :cond_9d

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->requiredPermissions:[Ljava/lang/String;

    array-length v6, v6

    if-gtz v6, :cond_a1

    :cond_9d
    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->appOp:I

    if-eq v6, v7, :cond_bd

    .line 283
    :cond_a1
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v6, "requiredPermissions="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 284
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->requiredPermissions:[Ljava/lang/String;

    invoke-static {v6}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 285
    const-string v6, "  appOp="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->appOp:I

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(I)V

    .line 287
    :cond_bd
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->excludedPermissions:[Ljava/lang/String;

    if-eqz v6, :cond_d7

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->excludedPermissions:[Ljava/lang/String;

    array-length v6, v6

    if-lez v6, :cond_d7

    .line 288
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, "excludedPermissions="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 289
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->excludedPermissions:[Ljava/lang/String;

    invoke-static {v6}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 291
    :cond_d7
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->excludedPackages:[Ljava/lang/String;

    if-eqz v6, :cond_f1

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->excludedPackages:[Ljava/lang/String;

    array-length v6, v6

    if-lez v6, :cond_f1

    .line 292
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, "excludedPackages="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 293
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->excludedPackages:[Ljava/lang/String;

    invoke-static {v6}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 295
    :cond_f1
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    if-eqz v6, :cond_107

    .line 296
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v6, "options="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    invoke-virtual {v6}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 298
    :cond_107
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, "enqueueClockTime="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 299
    new-instance v6, Ljava/util/Date;

    iget-wide v8, v0, Lcom/android/server/am/BroadcastRecord;->enqueueClockTime:J

    invoke-direct {v6, v8, v9}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 300
    const-string v6, " dispatchClockTime="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 301
    new-instance v6, Ljava/util/Date;

    iget-wide v8, v0, Lcom/android/server/am/BroadcastRecord;->dispatchClockTime:J

    invoke-direct {v6, v8, v9}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 302
    iget-wide v8, v0, Lcom/android/server/am/BroadcastRecord;->originalEnqueueClockTime:J

    const-wide/16 v10, 0x0

    cmp-long v6, v8, v10

    if-lez v6, :cond_14b

    .line 303
    const-string v6, " originalEnqueueClockTime="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 304
    new-instance v6, Ljava/util/Date;

    iget-wide v8, v0, Lcom/android/server/am/BroadcastRecord;->originalEnqueueClockTime:J

    invoke-direct {v6, v8, v9}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 306
    :cond_14b
    invoke-virtual/range {p1 .. p1}, Ljava/io/PrintWriter;->println()V

    .line 307
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, "dispatchTime="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 308
    iget-wide v8, v0, Lcom/android/server/am/BroadcastRecord;->dispatchTime:J

    invoke-static {v8, v9, v3, v4, v1}, Landroid/util/TimeUtils;->formatDuration(JJLjava/io/PrintWriter;)V

    .line 309
    const-string v6, " ("

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 310
    iget-wide v8, v0, Lcom/android/server/am/BroadcastRecord;->dispatchTime:J

    iget-wide v12, v0, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    sub-long/2addr v8, v12

    invoke-static {v8, v9, v1}, Landroid/util/TimeUtils;->formatDuration(JLjava/io/PrintWriter;)V

    .line 311
    const-string v8, " since enq)"

    invoke-virtual {v1, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 312
    iget-wide v8, v0, Lcom/android/server/am/BroadcastRecord;->finishTime:J

    cmp-long v8, v8, v10

    if-eqz v8, :cond_18e

    .line 313
    const-string v8, " finishTime="

    invoke-virtual {v1, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-wide v8, v0, Lcom/android/server/am/BroadcastRecord;->finishTime:J

    invoke-static {v8, v9, v3, v4, v1}, Landroid/util/TimeUtils;->formatDuration(JJLjava/io/PrintWriter;)V

    .line 314
    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 315
    iget-wide v8, v0, Lcom/android/server/am/BroadcastRecord;->finishTime:J

    iget-wide v12, v0, Lcom/android/server/am/BroadcastRecord;->dispatchTime:J

    sub-long/2addr v8, v12

    invoke-static {v8, v9, v1}, Landroid/util/TimeUtils;->formatDuration(JLjava/io/PrintWriter;)V

    .line 316
    const-string v6, " since disp)"

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    goto :goto_198

    .line 318
    :cond_18e
    const-string v6, " receiverTime="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-wide v8, v0, Lcom/android/server/am/BroadcastRecord;->receiverTime:J

    invoke-static {v8, v9, v3, v4, v1}, Landroid/util/TimeUtils;->formatDuration(JJLjava/io/PrintWriter;)V

    .line 320
    :goto_198
    const-string v6, ""

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 321
    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->anrCount:I

    if-eqz v6, :cond_1ae

    .line 322
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, "anrCount="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->anrCount:I

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(I)V

    .line 324
    :cond_1ae
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->resultTo:Landroid/content/IIntentReceiver;

    if-nez v6, :cond_1ba

    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->resultCode:I

    if-ne v6, v7, :cond_1ba

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->resultData:Ljava/lang/String;

    if-eqz v6, :cond_1dc

    .line 325
    :cond_1ba
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v6, "resultTo="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->resultTo:Landroid/content/IIntentReceiver;

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 326
    const-string v6, " resultCode="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->resultCode:I

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(I)V

    .line 327
    const-string v6, " resultData="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->resultData:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 329
    :cond_1dc
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->resultExtras:Landroid/os/Bundle;

    if-eqz v6, :cond_1ee

    .line 330
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v6, "resultExtras="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->resultExtras:Landroid/os/Bundle;

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 332
    :cond_1ee
    iget-boolean v6, v0, Lcom/android/server/am/BroadcastRecord;->resultAbort:Z

    if-nez v6, :cond_1fe

    iget-boolean v6, v0, Lcom/android/server/am/BroadcastRecord;->ordered:Z

    if-nez v6, :cond_1fe

    iget-boolean v6, v0, Lcom/android/server/am/BroadcastRecord;->sticky:Z

    if-nez v6, :cond_1fe

    iget-boolean v6, v0, Lcom/android/server/am/BroadcastRecord;->initialSticky:Z

    if-eqz v6, :cond_234

    .line 333
    :cond_1fe
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v6, "resultAbort="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v6, v0, Lcom/android/server/am/BroadcastRecord;->resultAbort:Z

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Z)V

    .line 334
    const-string v6, " ordered="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v6, v0, Lcom/android/server/am/BroadcastRecord;->ordered:Z

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Z)V

    .line 335
    const-string v6, " sticky="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v6, v0, Lcom/android/server/am/BroadcastRecord;->sticky:Z

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Z)V

    .line 336
    const-string v6, " initialSticky="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v6, v0, Lcom/android/server/am/BroadcastRecord;->initialSticky:Z

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Z)V

    .line 337
    const-string v6, " originalStickyCallingUid="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->originalStickyCallingUid:I

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(I)V

    .line 339
    :cond_234
    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->nextReceiver:I

    if-eqz v6, :cond_246

    .line 340
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v6, "nextReceiver="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->nextReceiver:I

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(I)V

    .line 342
    :cond_246
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->curFilter:Lcom/android/server/am/BroadcastFilter;

    if-eqz v6, :cond_257

    .line 343
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, "curFilter="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->curFilter:Lcom/android/server/am/BroadcastFilter;

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 345
    :cond_257
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->curReceiver:Landroid/content/pm/ActivityInfo;

    if-eqz v6, :cond_268

    .line 346
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, "curReceiver="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->curReceiver:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 348
    :cond_268
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->curApp:Lcom/android/server/am/ProcessRecord;

    if-eqz v6, :cond_2ac

    .line 349
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, "curApp="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->curApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 350
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, "curComponent="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 351
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->curComponent:Landroid/content/ComponentName;

    if-eqz v6, :cond_28c

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->curComponent:Landroid/content/ComponentName;

    invoke-virtual {v6}, Landroid/content/ComponentName;->toShortString()Ljava/lang/String;

    move-result-object v6

    goto :goto_28e

    :cond_28c
    const-string v6, "--"

    :goto_28e
    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 352
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->curReceiver:Landroid/content/pm/ActivityInfo;

    if-eqz v6, :cond_2ac

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->curReceiver:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v6, :cond_2ac

    .line 353
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v6, "curSourceDir="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 354
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->curReceiver:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 357
    :cond_2ac
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->curFilteredExtras:Landroid/os/Bundle;

    if-eqz v6, :cond_2ba

    .line 358
    const-string v6, " filtered extras: "

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->curFilteredExtras:Landroid/os/Bundle;

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 360
    :cond_2ba
    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->state:I

    if-eqz v6, :cond_2e2

    .line 361
    const-string v6, " (?)"

    .line 362
    .local v6, "stateStr":Ljava/lang/String;
    iget v7, v0, Lcom/android/server/am/BroadcastRecord;->state:I

    packed-switch v7, :pswitch_data_3cc

    goto :goto_2d1

    .line 366
    :pswitch_2c6
    const-string v6, " (WAITING_SERVICES)"

    goto :goto_2d1

    .line 365
    :pswitch_2c9
    const-string v6, " (CALL_DONE_RECEIVE)"

    goto :goto_2d1

    .line 364
    :pswitch_2cc
    const-string v6, " (CALL_IN_RECEIVE)"

    goto :goto_2d1

    .line 363
    :pswitch_2cf
    const-string v6, " (APP_RECEIVE)"

    .line 368
    :goto_2d1
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v7, "state="

    invoke-virtual {v1, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v7, v0, Lcom/android/server/am/BroadcastRecord;->state:I

    invoke-virtual {v1, v7}, Ljava/io/PrintWriter;->print(I)V

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 370
    .end local v6    # "stateStr":Ljava/lang/String;
    :cond_2e2
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v6, "terminalCount="

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->terminalCount:I

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(I)V

    .line 371
    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    if-eqz v6, :cond_2fb

    iget-object v6, v0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    goto :goto_2fc

    :cond_2fb
    const/4 v6, 0x0

    .line 372
    .local v6, "N":I
    :goto_2fc
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v9, p2

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "  "

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 373
    .local v8, "p2":Ljava/lang/String;
    new-instance v12, Landroid/util/PrintWriterPrinter;

    invoke-direct {v12, v1}, Landroid/util/PrintWriterPrinter;-><init>(Ljava/io/PrintWriter;)V

    .line 374
    .local v12, "printer":Landroid/util/PrintWriterPrinter;
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_315
    if-ge v13, v6, :cond_3ca

    .line 375
    iget-object v14, v0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v14, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    .line 376
    .local v14, "o":Ljava/lang/Object;
    invoke-virtual/range {p1 .. p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 377
    iget-object v15, v0, Lcom/android/server/am/BroadcastRecord;->delivery:[I

    aget v15, v15, v13

    invoke-static {v15}, Lcom/android/server/am/BroadcastRecord;->deliveryStateToString(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v1, v15}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 378
    const/16 v15, 0x20

    invoke-virtual {v1, v15}, Ljava/io/PrintWriter;->print(C)V

    .line 379
    iget-object v7, v0, Lcom/android/server/am/BroadcastRecord;->scheduledTime:[J

    aget-wide v16, v7, v13

    cmp-long v7, v16, v10

    if-eqz v7, :cond_34c

    .line 380
    const-string/jumbo v7, "scheduled "

    invoke-virtual {v1, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 381
    iget-object v7, v0, Lcom/android/server/am/BroadcastRecord;->scheduledTime:[J

    aget-wide v16, v7, v13

    iget-wide v10, v0, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    sub-long v10, v16, v10

    invoke-static {v10, v11, v1}, Landroid/util/TimeUtils;->formatDuration(JLjava/io/PrintWriter;)V

    .line 382
    invoke-virtual {v1, v15}, Ljava/io/PrintWriter;->print(C)V

    .line 384
    :cond_34c
    iget-object v7, v0, Lcom/android/server/am/BroadcastRecord;->terminalTime:[J

    aget-wide v10, v7, v13

    const-wide/16 v16, 0x0

    cmp-long v7, v10, v16

    if-eqz v7, :cond_36c

    .line 385
    const-string/jumbo v7, "terminal "

    invoke-virtual {v1, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 386
    iget-object v7, v0, Lcom/android/server/am/BroadcastRecord;->terminalTime:[J

    aget-wide v10, v7, v13

    iget-object v7, v0, Lcom/android/server/am/BroadcastRecord;->scheduledTime:[J

    aget-wide v18, v7, v13

    sub-long v10, v10, v18

    invoke-static {v10, v11, v1}, Landroid/util/TimeUtils;->formatDuration(JLjava/io/PrintWriter;)V

    .line 387
    invoke-virtual {v1, v15}, Ljava/io/PrintWriter;->print(C)V

    .line 389
    :cond_36c
    const-string v7, "("

    invoke-virtual {v1, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v7, v0, Lcom/android/server/am/BroadcastRecord;->blockedUntilBeyondCount:[I

    aget v7, v7, v13

    invoke-virtual {v1, v7}, Ljava/io/PrintWriter;->print(I)V

    const-string v7, ") "

    invoke-virtual {v1, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 390
    const-string v7, "#"

    invoke-virtual {v1, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v1, v13}, Ljava/io/PrintWriter;->print(I)V

    const-string v7, ": "

    invoke-virtual {v1, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 391
    instance-of v7, v14, Lcom/android/server/am/BroadcastFilter;

    if-eqz v7, :cond_399

    .line 392
    invoke-virtual {v1, v14}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 393
    move-object v7, v14

    check-cast v7, Lcom/android/server/am/BroadcastFilter;

    invoke-virtual {v7, v1, v8}, Lcom/android/server/am/BroadcastFilter;->dumpBrief(Ljava/io/PrintWriter;Ljava/lang/String;)V

    const/4 v10, 0x0

    goto :goto_3ae

    .line 394
    :cond_399
    instance-of v7, v14, Landroid/content/pm/ResolveInfo;

    if-eqz v7, :cond_3aa

    .line 395
    const-string v7, "(manifest)"

    invoke-virtual {v1, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 396
    move-object v7, v14

    check-cast v7, Landroid/content/pm/ResolveInfo;

    const/4 v10, 0x0

    invoke-virtual {v7, v12, v8, v10}, Landroid/content/pm/ResolveInfo;->dump(Landroid/util/Printer;Ljava/lang/String;I)V

    goto :goto_3ae

    .line 398
    :cond_3aa
    const/4 v10, 0x0

    invoke-virtual {v1, v14}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 400
    :goto_3ae
    iget-object v7, v0, Lcom/android/server/am/BroadcastRecord;->deliveryReasons:[Ljava/lang/String;

    aget-object v7, v7, v13

    if-eqz v7, :cond_3c4

    .line 401
    invoke-virtual {v1, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v7, "reason: "

    invoke-virtual {v1, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v7, v0, Lcom/android/server/am/BroadcastRecord;->deliveryReasons:[Ljava/lang/String;

    aget-object v7, v7, v13

    invoke-virtual {v1, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 374
    .end local v14    # "o":Ljava/lang/Object;
    :cond_3c4
    add-int/lit8 v13, v13, 0x1

    move-wide/from16 v10, v16

    goto/16 :goto_315

    :cond_3ca
    nop

    .line 404
    .end local v13    # "i":I
    return-void

    :pswitch_data_3cc
    .packed-switch 0x1
        :pswitch_2cf
        :pswitch_2cc
        :pswitch_2c9
        :pswitch_2c6
    .end packed-switch
.end method

.method public dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V
    .registers 9
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .param p2, "fieldId"    # J
    .annotation build Ldalvik/annotation/optimization/NeverCompile;
    .end annotation

    .line 1165
    invoke-virtual {p1, p2, p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v0

    .line 1166
    .local v0, "token":J
    const-wide v2, 0x10500000001L

    iget v4, p0, Lcom/android/server/am/BroadcastRecord;->userId:I

    invoke-virtual {p1, v2, v3, v4}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 1167
    iget-object v2, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x10900000002L

    invoke-virtual {p1, v3, v4, v2}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 1168
    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 1169
    return-void
.end method

.method getDeliveryGroupPolicy()I
    .registers 2

    .line 1040
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    invoke-virtual {v0}, Landroid/app/BroadcastOptions;->getDeliveryGroupPolicy()I

    move-result v0

    goto :goto_c

    .line 1041
    :cond_b
    const/4 v0, 0x0

    .line 1040
    :goto_c
    return v0
.end method

.method getDeliveryState(I)I
    .registers 3
    .param p1, "index"    # I

    .line 621
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->delivery:[I

    aget v0, v0, p1

    return v0
.end method

.method getHostingRecordTriggerType()Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 676
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->alarm:Z

    if-eqz v0, :cond_7

    .line 677
    const-string v0, "alarm"

    return-object v0

    .line 678
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->pushMessage:Z

    if-eqz v0, :cond_f

    .line 679
    const-string/jumbo v0, "push_message"

    return-object v0

    .line 680
    :cond_f
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->pushMessageOverQuota:Z

    if-eqz v0, :cond_17

    .line 681
    const-string/jumbo v0, "push_message_over_quota"

    return-object v0

    .line 683
    :cond_17
    const-string/jumbo v0, "unknown"

    return-object v0
.end method

.method getReceiverIntent(Ljava/lang/Object;)Landroid/content/Intent;
    .registers 8
    .param p1, "receiver"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 696
    const/4 v0, 0x0

    .line 697
    .local v0, "newIntent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/android/server/am/BroadcastRecord;->filterExtrasForReceiver:Ljava/util/function/BiFunction;

    if-eqz v1, :cond_2c

    .line 698
    iget-object v1, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 699
    .local v1, "extras":Landroid/os/Bundle;
    if-eqz v1, :cond_2c

    .line 700
    invoke-static {p1}, Lcom/android/server/am/BroadcastRecord;->getReceiverUid(Ljava/lang/Object;)I

    move-result v2

    .line 701
    .local v2, "receiverUid":I
    iget-object v3, p0, Lcom/android/server/am/BroadcastRecord;->filterExtrasForReceiver:Ljava/util/function/BiFunction;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v1}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    .line 702
    .local v3, "filteredExtras":Landroid/os/Bundle;
    if-nez v3, :cond_21

    .line 704
    const/4 v4, 0x0

    return-object v4

    .line 706
    :cond_21
    new-instance v4, Landroid/content/Intent;

    iget-object v5, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    move-object v0, v4

    .line 707
    invoke-virtual {v0, v3}, Landroid/content/Intent;->replaceExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 711
    .end local v1    # "extras":Landroid/os/Bundle;
    .end local v2    # "receiverUid":I
    .end local v3    # "filteredExtras":Landroid/os/Bundle;
    :cond_2c
    instance-of v1, p1, Landroid/content/pm/ResolveInfo;

    if-eqz v1, :cond_46

    .line 712
    if-nez v0, :cond_3a

    .line 713
    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    move-object v0, v1

    .line 715
    :cond_3a
    move-object v1, p1

    check-cast v1, Landroid/content/pm/ResolveInfo;

    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v1}, Landroid/content/pm/ActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 717
    :cond_46
    if-eqz v0, :cond_4a

    move-object v1, v0

    goto :goto_4c

    :cond_4a
    iget-object v1, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    :goto_4c
    return-object v1
.end method

.method isAssumedDelivered(I)Z
    .registers 3
    .param p1, "index"    # I

    .line 254
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/android/server/am/BroadcastFilter;

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->ordered:Z

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->resultTo:Landroid/content/IIntentReceiver;

    if-nez v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method isBlocked(I)Z
    .registers 4
    .param p1, "index"    # I

    .line 629
    iget v0, p0, Lcom/android/server/am/BroadcastRecord;->beyondCount:I

    iget-object v1, p0, Lcom/android/server/am/BroadcastRecord;->blockedUntilBeyondCount:[I

    aget v1, v1, p1

    if-ge v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method isDeferUntilActive()Z
    .registers 2

    .line 668
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->deferUntilActive:Z

    return v0
.end method

.method isForeground()Z
    .registers 3

    .line 652
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, 0x10000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return v0
.end method

.method isMatchingRecord(Lcom/android/server/am/BroadcastRecord;)Z
    .registers 7
    .param p1, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1113
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->mMatchingRecordsCache:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->indexOfKey(Ljava/lang/Object;)I

    move-result v0

    .line 1114
    .local v0, "idx":I
    if-lez v0, :cond_15

    .line 1115
    iget-object v1, p0, Lcom/android/server/am/BroadcastRecord;->mMatchingRecordsCache:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1

    .line 1118
    :cond_15
    iget-object v1, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_26

    move v1, v3

    goto :goto_27

    :cond_26
    const/4 v1, 0x0

    .line 1119
    .local v1, "matches":Z
    :goto_27
    if-eqz v1, :cond_49

    .line 1120
    iget-object v2, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v3

    .local v2, "i":I
    :goto_30
    if-ltz v2, :cond_49

    .line 1121
    iget-object v3, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    iget-object v4, p1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/android/server/am/BroadcastRecord;->isReceiverEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_46

    .line 1122
    const/4 v1, 0x0

    .line 1123
    goto :goto_49

    .line 1120
    :cond_46
    add-int/lit8 v2, v2, -0x1

    goto :goto_30

    .line 1127
    .end local v2    # "i":I
    :cond_49
    :goto_49
    iget-object v2, p0, Lcom/android/server/am/BroadcastRecord;->mMatchingRecordsCache:Landroid/util/ArrayMap;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1128
    return v1
.end method

.method isNoAbort()Z
    .registers 3

    .line 660
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, 0x8000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return v0
.end method

.method isOffload()Z
    .registers 3

    .line 664
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, -0x80000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return v0
.end method

.method isReplacePending()Z
    .registers 3

    .line 656
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, 0x20000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return v0
.end method

.method isUrgent()Z
    .registers 2

    .line 672
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastRecord;->urgent:Z

    return v0
.end method

.method matchesDeliveryGroup(Lcom/android/server/am/BroadcastRecord;)Z
    .registers 3
    .param p1, "other"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1045
    invoke-static {p0, p1}, Lcom/android/server/am/BroadcastRecord;->matchesDeliveryGroup(Lcom/android/server/am/BroadcastRecord;Lcom/android/server/am/BroadcastRecord;)Z

    move-result v0

    return v0
.end method

.method public maybeStripForHistory()Lcom/android/server/am/BroadcastRecord;
    .registers 3

    .line 944
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->canStripForHistory()Z

    move-result v0

    if-nez v0, :cond_9

    .line 945
    return-object p0

    .line 947
    :cond_9
    new-instance v0, Lcom/android/server/am/BroadcastRecord;

    iget-object v1, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->maybeStripForHistory()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/server/am/BroadcastRecord;-><init>(Lcom/android/server/am/BroadcastRecord;Landroid/content/Intent;)V

    return-object v0
.end method

.method setDeliveryState(IILjava/lang/String;)Z
    .registers 10
    .param p1, "index"    # I
    .param p2, "newDeliveryState"    # I
    .param p3, "reason"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 570
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->delivery:[I

    aget v0, v0, p1

    .line 571
    .local v0, "oldDeliveryState":I
    invoke-static {v0}, Lcom/android/server/am/BroadcastRecord;->isDeliveryStateTerminal(I)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_d

    if-ne p2, v0, :cond_e

    :cond_d
    goto :goto_6c

    .line 578
    :cond_e
    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_6e

    goto :goto_18

    .line 580
    :pswitch_13
    iget v3, p0, Lcom/android/server/am/BroadcastRecord;->deferredCount:I

    sub-int/2addr v3, v1

    iput v3, p0, Lcom/android/server/am/BroadcastRecord;->deferredCount:I

    .line 583
    :goto_18
    packed-switch p2, :pswitch_data_74

    goto :goto_40

    .line 591
    :pswitch_1c
    iget v3, p0, Lcom/android/server/am/BroadcastRecord;->deferredCount:I

    add-int/2addr v3, v1

    iput v3, p0, Lcom/android/server/am/BroadcastRecord;->deferredCount:I

    .line 592
    goto :goto_40

    .line 588
    :pswitch_22
    iget-object v3, p0, Lcom/android/server/am/BroadcastRecord;->scheduledTime:[J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    aput-wide v4, v3, p1

    .line 589
    goto :goto_40

    .line 597
    :pswitch_2b
    iget-object v3, p0, Lcom/android/server/am/BroadcastRecord;->terminalTime:[J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    aput-wide v4, v3, p1

    .line 598
    iget v3, p0, Lcom/android/server/am/BroadcastRecord;->terminalCount:I

    add-int/2addr v3, v1

    iput v3, p0, Lcom/android/server/am/BroadcastRecord;->terminalCount:I

    goto :goto_40

    .line 585
    :pswitch_39
    iget-object v3, p0, Lcom/android/server/am/BroadcastRecord;->scheduledTime:[J

    const-wide/16 v4, 0x0

    aput-wide v4, v3, p1

    .line 586
    nop

    .line 602
    :goto_40
    iget-object v3, p0, Lcom/android/server/am/BroadcastRecord;->delivery:[I

    aput p2, v3, p1

    .line 603
    iget-object v3, p0, Lcom/android/server/am/BroadcastRecord;->deliveryReasons:[Ljava/lang/String;

    aput-object p3, v3, p1

    .line 607
    iget v3, p0, Lcom/android/server/am/BroadcastRecord;->beyondCount:I

    .line 608
    .local v3, "oldBeyondCount":I
    iget v4, p0, Lcom/android/server/am/BroadcastRecord;->beyondCount:I

    if-lt p1, v4, :cond_66

    .line 609
    iget v4, p0, Lcom/android/server/am/BroadcastRecord;->beyondCount:I

    .local v4, "i":I
    :goto_50
    iget-object v5, p0, Lcom/android/server/am/BroadcastRecord;->delivery:[I

    array-length v5, v5

    if-ge v4, v5, :cond_66

    .line 610
    invoke-virtual {p0, v4}, Lcom/android/server/am/BroadcastRecord;->getDeliveryState(I)I

    move-result v5

    invoke-static {v5}, Lcom/android/server/am/BroadcastRecord;->isDeliveryStateBeyond(I)Z

    move-result v5

    if-eqz v5, :cond_66

    .line 611
    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/android/server/am/BroadcastRecord;->beyondCount:I

    .line 609
    add-int/lit8 v4, v4, 0x1

    goto :goto_50

    .line 617
    .end local v4    # "i":I
    :cond_66
    iget v4, p0, Lcom/android/server/am/BroadcastRecord;->beyondCount:I

    if-eq v4, v3, :cond_6b

    move v2, v1

    :cond_6b
    return v2

    .line 575
    .end local v3    # "oldBeyondCount":I
    :goto_6c
    return v2

    nop

    :pswitch_data_6e
    .packed-switch 0x6
        :pswitch_13
    .end packed-switch

    :pswitch_data_74
    .packed-switch 0x0
        :pswitch_39
        :pswitch_2b
        :pswitch_2b
        :pswitch_2b
        :pswitch_22
        :pswitch_2b
        :pswitch_1c
    .end packed-switch
.end method

.method setMatchingRecordsCache(Landroid/util/ArrayMap;)V
    .registers 2
    .param p1    # Landroid/util/ArrayMap;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Lcom/android/server/am/BroadcastRecord;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 1132
    .local p1, "matchingRecordsCache":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Lcom/android/server/am/BroadcastRecord;Ljava/lang/Boolean;>;"
    iput-object p1, p0, Lcom/android/server/am/BroadcastRecord;->mMatchingRecordsCache:Landroid/util/ArrayMap;

    .line 1133
    return-void
.end method

.method public toShortString()Ljava/lang/String;
    .registers 4

    .line 1152
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->mCachedToShortString:Ljava/lang/String;

    if-nez v0, :cond_3a

    .line 1153
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 1154
    .local v0, "label":Ljava/lang/String;
    if-nez v0, :cond_12

    .line 1155
    iget-object v1, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1157
    :cond_12
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/u"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/am/BroadcastRecord;->userId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/am/BroadcastRecord;->mCachedToShortString:Ljava/lang/String;

    .line 1160
    .end local v0    # "label":Ljava/lang/String;
    :cond_3a
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->mCachedToShortString:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1141
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->mCachedToString:Ljava/lang/String;

    if-nez v0, :cond_2f

    .line 1142
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 1143
    .local v0, "label":Ljava/lang/String;
    if-nez v0, :cond_12

    .line 1144
    iget-object v1, p0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1146
    :cond_12
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BroadcastRecord{"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/am/BroadcastRecord;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/am/BroadcastRecord;->mCachedToString:Ljava/lang/String;

    .line 1148
    .end local v0    # "label":Ljava/lang/String;
    :cond_2f
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->mCachedToString:Ljava/lang/String;

    return-object v0
.end method

.method wasDeliveryAttempted(I)Z
    .registers 4
    .param p1, "index"    # I

    .line 633
    invoke-virtual {p0, p1}, Lcom/android/server/am/BroadcastRecord;->getDeliveryState(I)I

    move-result v0

    .line 634
    .local v0, "deliveryState":I
    packed-switch v0, :pswitch_data_c

    .line 640
    :pswitch_7
    const/4 v1, 0x0

    return v1

    .line 638
    :pswitch_9
    const/4 v1, 0x1

    return v1

    nop

    :pswitch_data_c
    .packed-switch 0x1
        :pswitch_9
        :pswitch_7
        :pswitch_9
        :pswitch_7
        :pswitch_9
    .end packed-switch
.end method
