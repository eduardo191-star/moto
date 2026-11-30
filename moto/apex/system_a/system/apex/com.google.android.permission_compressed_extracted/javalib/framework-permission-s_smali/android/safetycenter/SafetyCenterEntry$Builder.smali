.class public final Landroid/safetycenter/SafetyCenterEntry$Builder;
.super Ljava/lang/Object;
.source "SafetyCenterEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/safetycenter/SafetyCenterEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mEnabled:Z

.field private blacklist mHasError:Z

.field private blacklist mIconAction:Landroid/safetycenter/SafetyCenterEntry$IconAction;

.field private blacklist mId:Ljava/lang/String;

.field private blacklist mPendingIntent:Landroid/app/PendingIntent;

.field private blacklist mSafetySourceId:Ljava/lang/String;

.field private blacklist mSeverityLevel:I

.field private blacklist mSeverityUnspecifiedIconType:I

.field private blacklist mSummary:Ljava/lang/CharSequence;

.field private blacklist mTitle:Ljava/lang/CharSequence;

.field private blacklist mUser:Landroid/os/UserHandle;


# direct methods
.method public constructor whitelist <init>(Landroid/safetycenter/SafetyCenterEntry;)V
    .registers 4
    .param p1, "safetyCenterEntry"    # Landroid/safetycenter/SafetyCenterEntry;

    .line 446
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 379
    const/16 v0, 0xbb8

    iput v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSeverityLevel:I

    .line 381
    const/4 v0, 0x0

    iput v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSeverityUnspecifiedIconType:I

    .line 384
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mEnabled:Z

    .line 385
    iput-boolean v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mHasError:Z

    .line 447
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterEntry;->-$$Nest$fgetmId(Landroid/safetycenter/SafetyCenterEntry;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mId:Ljava/lang/String;

    .line 448
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterEntry;->-$$Nest$fgetmTitle(Landroid/safetycenter/SafetyCenterEntry;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mTitle:Ljava/lang/CharSequence;

    .line 449
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterEntry;->-$$Nest$fgetmSummary(Landroid/safetycenter/SafetyCenterEntry;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSummary:Ljava/lang/CharSequence;

    .line 450
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterEntry;->-$$Nest$fgetmSeverityLevel(Landroid/safetycenter/SafetyCenterEntry;)I

    move-result v0

    iput v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSeverityLevel:I

    .line 451
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterEntry;->-$$Nest$fgetmSeverityUnspecifiedIconType(Landroid/safetycenter/SafetyCenterEntry;)I

    move-result v0

    iput v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSeverityUnspecifiedIconType:I

    .line 452
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterEntry;->-$$Nest$fgetmEnabled(Landroid/safetycenter/SafetyCenterEntry;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mEnabled:Z

    .line 453
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterEntry;->-$$Nest$fgetmHasError(Landroid/safetycenter/SafetyCenterEntry;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mHasError:Z

    .line 454
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterEntry;->-$$Nest$fgetmUser(Landroid/safetycenter/SafetyCenterEntry;)Landroid/os/UserHandle;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mUser:Landroid/os/UserHandle;

    .line 455
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterEntry;->-$$Nest$fgetmSafetySourceId(Landroid/safetycenter/SafetyCenterEntry;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSafetySourceId:Ljava/lang/String;

    .line 456
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterEntry;->-$$Nest$fgetmPendingIntent(Landroid/safetycenter/SafetyCenterEntry;)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mPendingIntent:Landroid/app/PendingIntent;

    .line 457
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterEntry;->-$$Nest$fgetmIconAction(Landroid/safetycenter/SafetyCenterEntry;)Landroid/safetycenter/SafetyCenterEntry$IconAction;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mIconAction:Landroid/safetycenter/SafetyCenterEntry$IconAction;

    .line 458
    return-void
.end method

.method public constructor whitelist <init>(Ljava/lang/String;Ljava/lang/CharSequence;)V
    .registers 4
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "title"    # Ljava/lang/CharSequence;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 403
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroid/safetycenter/SafetyCenterEntry$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Z)V

    .line 404
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/lang/String;)V
    .registers 7
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "title"    # Ljava/lang/CharSequence;
    .param p3, "user"    # Landroid/os/UserHandle;
    .param p4, "safetySourceId"    # Ljava/lang/String;

    .line 438
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 379
    const/16 v0, 0xbb8

    iput v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSeverityLevel:I

    .line 381
    const/4 v0, 0x0

    iput v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSeverityUnspecifiedIconType:I

    .line 384
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mEnabled:Z

    .line 385
    iput-boolean v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mHasError:Z

    .line 439
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mId:Ljava/lang/String;

    .line 440
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mTitle:Ljava/lang/CharSequence;

    .line 441
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserHandle;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mUser:Landroid/os/UserHandle;

    .line 442
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSafetySourceId:Ljava/lang/String;

    .line 443
    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;Ljava/lang/CharSequence;Z)V
    .registers 6
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "title"    # Ljava/lang/CharSequence;
    .param p3, "checkTargetSdk"    # Z

    .line 413
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 379
    const/16 v0, 0xbb8

    iput v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSeverityLevel:I

    .line 381
    const/4 v0, 0x0

    iput v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSeverityUnspecifiedIconType:I

    .line 384
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mEnabled:Z

    .line 385
    iput-boolean v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mHasError:Z

    .line 414
    if-eqz p3, :cond_29

    .line 415
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 416
    const-wide/32 v0, 0x1947258b

    invoke-static {v0, v1}, Landroid/app/compat/CompatChanges;->isChangeEnabled(J)Z

    move-result v0

    if-nez v0, :cond_21

    goto :goto_29

    .line 418
    :cond_21
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Deprecated constructor no longer accessible."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 421
    :cond_29
    :goto_29
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mId:Ljava/lang/String;

    .line 422
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mTitle:Ljava/lang/CharSequence;

    .line 423
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/String;Ljava/lang/CharSequence;ZLandroid/safetycenter/SafetyCenterEntry-IA;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/safetycenter/SafetyCenterEntry$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Z)V

    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/safetycenter/SafetyCenterEntry;
    .registers 14

    .line 571
    new-instance v0, Landroid/safetycenter/SafetyCenterEntry;

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mId:Ljava/lang/String;

    iget-object v2, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mTitle:Ljava/lang/CharSequence;

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSummary:Ljava/lang/CharSequence;

    iget v4, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSeverityLevel:I

    iget v5, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSeverityUnspecifiedIconType:I

    iget-boolean v6, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mEnabled:Z

    iget-object v7, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mPendingIntent:Landroid/app/PendingIntent;

    iget-object v8, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mIconAction:Landroid/safetycenter/SafetyCenterEntry$IconAction;

    iget-boolean v9, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mHasError:Z

    iget-object v10, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mUser:Landroid/os/UserHandle;

    iget-object v11, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSafetySourceId:Ljava/lang/String;

    const/4 v12, 0x0

    invoke-direct/range {v0 .. v12}, Landroid/safetycenter/SafetyCenterEntry;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;IIZLandroid/app/PendingIntent;Landroid/safetycenter/SafetyCenterEntry$IconAction;ZLandroid/os/UserHandle;Ljava/lang/String;Landroid/safetycenter/SafetyCenterEntry-IA;)V

    return-object v0
.end method

.method public whitelist setEnabled(Z)Landroid/safetycenter/SafetyCenterEntry$Builder;
    .registers 2
    .param p1, "enabled"    # Z

    .line 506
    iput-boolean p1, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mEnabled:Z

    .line 507
    return-object p0
.end method

.method public blacklist setHasError(Z)Landroid/safetycenter/SafetyCenterEntry$Builder;
    .registers 2
    .param p1, "hasError"    # Z

    .line 530
    iput-boolean p1, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mHasError:Z

    .line 531
    return-object p0
.end method

.method public whitelist setIconAction(ILandroid/app/PendingIntent;)Landroid/safetycenter/SafetyCenterEntry$Builder;
    .registers 4
    .param p1, "type"    # I
    .param p2, "pendingIntent"    # Landroid/app/PendingIntent;

    .line 564
    new-instance v0, Landroid/safetycenter/SafetyCenterEntry$IconAction;

    invoke-direct {v0, p1, p2}, Landroid/safetycenter/SafetyCenterEntry$IconAction;-><init>(ILandroid/app/PendingIntent;)V

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mIconAction:Landroid/safetycenter/SafetyCenterEntry$IconAction;

    .line 565
    return-object p0
.end method

.method public whitelist setIconAction(Landroid/safetycenter/SafetyCenterEntry$IconAction;)Landroid/safetycenter/SafetyCenterEntry$Builder;
    .registers 2
    .param p1, "iconAction"    # Landroid/safetycenter/SafetyCenterEntry$IconAction;

    .line 556
    iput-object p1, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mIconAction:Landroid/safetycenter/SafetyCenterEntry$IconAction;

    .line 557
    return-object p0
.end method

.method public whitelist setId(Ljava/lang/String;)Landroid/safetycenter/SafetyCenterEntry$Builder;
    .registers 3
    .param p1, "id"    # Ljava/lang/String;

    .line 463
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mId:Ljava/lang/String;

    .line 464
    return-object p0
.end method

.method public whitelist setPendingIntent(Landroid/app/PendingIntent;)Landroid/safetycenter/SafetyCenterEntry$Builder;
    .registers 2
    .param p1, "pendingIntent"    # Landroid/app/PendingIntent;

    .line 549
    iput-object p1, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mPendingIntent:Landroid/app/PendingIntent;

    .line 550
    return-object p0
.end method

.method public blacklist setSafetySourceId(Ljava/lang/String;)Landroid/safetycenter/SafetyCenterEntry$Builder;
    .registers 3
    .param p1, "safetySourceId"    # Ljava/lang/String;

    .line 518
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSafetySourceId:Ljava/lang/String;

    .line 519
    return-object p0
.end method

.method public whitelist setSeverityLevel(I)Landroid/safetycenter/SafetyCenterEntry$Builder;
    .registers 3
    .param p1, "severityLevel"    # I

    .line 487
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterEntry;->-$$Nest$smvalidateEntrySeverityLevel(I)I

    move-result v0

    iput v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSeverityLevel:I

    .line 488
    return-object p0
.end method

.method public whitelist setSeverityUnspecifiedIconType(I)Landroid/safetycenter/SafetyCenterEntry$Builder;
    .registers 3
    .param p1, "severityUnspecifiedIconType"    # I

    .line 498
    nop

    .line 499
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterEntry;->-$$Nest$smvalidateSeverityUnspecifiedIconType(I)I

    move-result v0

    iput v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSeverityUnspecifiedIconType:I

    .line 500
    return-object p0
.end method

.method public whitelist setSummary(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterEntry$Builder;
    .registers 2
    .param p1, "summary"    # Ljava/lang/CharSequence;

    .line 477
    iput-object p1, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mSummary:Ljava/lang/CharSequence;

    .line 478
    return-object p0
.end method

.method public whitelist setTitle(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterEntry$Builder;
    .registers 3
    .param p1, "title"    # Ljava/lang/CharSequence;

    .line 470
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mTitle:Ljava/lang/CharSequence;

    .line 471
    return-object p0
.end method

.method public blacklist setUser(Landroid/os/UserHandle;)Landroid/safetycenter/SafetyCenterEntry$Builder;
    .registers 3
    .param p1, "user"    # Landroid/os/UserHandle;

    .line 542
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserHandle;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterEntry$Builder;->mUser:Landroid/os/UserHandle;

    .line 543
    return-object p0
.end method
