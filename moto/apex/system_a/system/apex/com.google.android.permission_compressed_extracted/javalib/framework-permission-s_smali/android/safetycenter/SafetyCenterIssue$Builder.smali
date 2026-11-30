.class public final Landroid/safetycenter/SafetyCenterIssue$Builder;
.super Ljava/lang/Object;
.source "SafetyCenterIssue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/safetycenter/SafetyCenterIssue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mActions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/safetycenter/SafetyCenterIssue$Action;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mAttributionTitle:Ljava/lang/CharSequence;

.field private blacklist mDismissible:Z

.field private blacklist mGroupId:Ljava/lang/String;

.field private blacklist mId:Ljava/lang/String;

.field private blacklist mIssueTypeId:Ljava/lang/String;

.field private blacklist mSafetySourceIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mSafetySourceIssueId:Ljava/lang/String;

.field private blacklist mSeverityLevel:I

.field private blacklist mShouldConfirmDismissal:Z

.field private blacklist mSubtitle:Ljava/lang/CharSequence;

.field private blacklist mSummary:Ljava/lang/CharSequence;

.field private blacklist mTitle:Ljava/lang/CharSequence;

.field private blacklist mUser:Landroid/os/UserHandle;


# direct methods
.method public constructor whitelist <init>(Landroid/safetycenter/SafetyCenterIssue;)V
    .registers 4
    .param p1, "issue"    # Landroid/safetycenter/SafetyCenterIssue;

    .line 520
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 432
    const/16 v0, 0x834

    iput v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSeverityLevel:I

    .line 433
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mDismissible:Z

    .line 434
    iput-boolean v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mShouldConfirmDismissal:Z

    .line 435
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mActions:Ljava/util/List;

    .line 439
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSafetySourceIds:Ljava/util/Set;

    .line 521
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$fgetmId(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mId:Ljava/lang/String;

    .line 522
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$fgetmTitle(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mTitle:Ljava/lang/CharSequence;

    .line 523
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$fgetmSubtitle(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSubtitle:Ljava/lang/CharSequence;

    .line 524
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$fgetmSummary(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSummary:Ljava/lang/CharSequence;

    .line 525
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$fgetmSeverityLevel(Landroid/safetycenter/SafetyCenterIssue;)I

    move-result v0

    iput v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSeverityLevel:I

    .line 526
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$fgetmDismissible(Landroid/safetycenter/SafetyCenterIssue;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mDismissible:Z

    .line 527
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$fgetmShouldConfirmDismissal(Landroid/safetycenter/SafetyCenterIssue;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mShouldConfirmDismissal:Z

    .line 528
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$fgetmActions(Landroid/safetycenter/SafetyCenterIssue;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mActions:Ljava/util/List;

    .line 529
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$fgetmAttributionTitle(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mAttributionTitle:Ljava/lang/CharSequence;

    .line 530
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$fgetmGroupId(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mGroupId:Ljava/lang/String;

    .line 531
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$fgetmUser(Landroid/safetycenter/SafetyCenterIssue;)Landroid/os/UserHandle;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mUser:Landroid/os/UserHandle;

    .line 532
    new-instance v0, Landroid/util/ArraySet;

    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$fgetmSafetySourceIds(Landroid/safetycenter/SafetyCenterIssue;)Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSafetySourceIds:Ljava/util/Set;

    .line 533
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$fgetmIssueTypeId(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mIssueTypeId:Ljava/lang/String;

    .line 534
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$fgetmSafetySourceIssueId(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSafetySourceIssueId:Ljava/lang/String;

    .line 535
    return-void
.end method

.method public constructor whitelist <init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .registers 5
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "title"    # Ljava/lang/CharSequence;
    .param p3, "summary"    # Ljava/lang/CharSequence;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 458
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, p3, v0}, Landroid/safetycenter/SafetyCenterIssue$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)V

    .line 459
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "title"    # Ljava/lang/CharSequence;
    .param p3, "summary"    # Ljava/lang/CharSequence;
    .param p4, "user"    # Landroid/os/UserHandle;
    .param p6, "issueTypeId"    # Ljava/lang/String;
    .param p7, "safetySourceIssueId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "Landroid/os/UserHandle;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 504
    .local p5, "safetySourceIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 432
    const/16 v0, 0x834

    iput v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSeverityLevel:I

    .line 433
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mDismissible:Z

    .line 434
    iput-boolean v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mShouldConfirmDismissal:Z

    .line 435
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mActions:Ljava/util/List;

    .line 439
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSafetySourceIds:Ljava/util/Set;

    .line 505
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mId:Ljava/lang/String;

    .line 506
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mTitle:Ljava/lang/CharSequence;

    .line 507
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSummary:Ljava/lang/CharSequence;

    .line 508
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserHandle;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mUser:Landroid/os/UserHandle;

    .line 509
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSafetySourceIds:Ljava/util/Set;

    .line 510
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSafetySourceIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5b

    .line 515
    invoke-static {p6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mIssueTypeId:Ljava/lang/String;

    .line 516
    invoke-static {p7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSafetySourceIssueId:Ljava/lang/String;

    .line 517
    return-void

    .line 511
    :cond_5b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "At least one safety source ID must be provided when open_safety_center_apis is enabled"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private constructor blacklist <init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)V
    .registers 7
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "title"    # Ljava/lang/CharSequence;
    .param p3, "summary"    # Ljava/lang/CharSequence;
    .param p4, "checkTargetSdk"    # Z

    .line 472
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 432
    const/16 v0, 0x834

    iput v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSeverityLevel:I

    .line 433
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mDismissible:Z

    .line 434
    iput-boolean v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mShouldConfirmDismissal:Z

    .line 435
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mActions:Ljava/util/List;

    .line 439
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSafetySourceIds:Ljava/util/Set;

    .line 473
    if-eqz p4, :cond_34

    .line 474
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 475
    const-wide/32 v0, 0x1947258b

    invoke-static {v0, v1}, Landroid/app/compat/CompatChanges;->isChangeEnabled(J)Z

    move-result v0

    if-nez v0, :cond_2c

    goto :goto_34

    .line 477
    :cond_2c
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Deprecated constructor no longer accessible."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 480
    :cond_34
    :goto_34
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mId:Ljava/lang/String;

    .line 481
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mTitle:Ljava/lang/CharSequence;

    .line 482
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSummary:Ljava/lang/CharSequence;

    .line 483
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLandroid/safetycenter/SafetyCenterIssue-IA;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/safetycenter/SafetyCenterIssue$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)V

    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/safetycenter/SafetyCenterIssue;
    .registers 18

    .line 705
    move-object/from16 v0, p0

    new-instance v1, Landroid/safetycenter/SafetyCenterIssue;

    iget-object v2, v0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mId:Ljava/lang/String;

    iget-object v3, v0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mTitle:Ljava/lang/CharSequence;

    iget-object v4, v0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSubtitle:Ljava/lang/CharSequence;

    iget-object v5, v0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSummary:Ljava/lang/CharSequence;

    iget v6, v0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSeverityLevel:I

    iget-boolean v7, v0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mDismissible:Z

    iget-boolean v8, v0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mShouldConfirmDismissal:Z

    new-instance v9, Ljava/util/ArrayList;

    iget-object v10, v0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mActions:Ljava/util/List;

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 713
    invoke-static {v9}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v9

    iget-object v10, v0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mAttributionTitle:Ljava/lang/CharSequence;

    iget-object v11, v0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mGroupId:Ljava/lang/String;

    iget-object v12, v0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mUser:Landroid/os/UserHandle;

    new-instance v13, Landroid/util/ArraySet;

    iget-object v14, v0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSafetySourceIds:Ljava/util/Set;

    invoke-direct {v13, v14}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 717
    invoke-static {v13}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v13

    iget-object v14, v0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mIssueTypeId:Ljava/lang/String;

    iget-object v15, v0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSafetySourceIssueId:Ljava/lang/String;

    const/16 v16, 0x0

    invoke-direct/range {v1 .. v16}, Landroid/safetycenter/SafetyCenterIssue;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;IZZLjava/util/List;Ljava/lang/CharSequence;Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;Landroid/safetycenter/SafetyCenterIssue-IA;)V

    .line 705
    return-object v1
.end method

.method public whitelist setActions(Ljava/util/List;)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/safetycenter/SafetyCenterIssue$Action;",
            ">;)",
            "Landroid/safetycenter/SafetyCenterIssue$Builder;"
        }
    .end annotation

    .line 619
    .local p1, "actions":Ljava/util/List;, "Ljava/util/List<Landroid/safetycenter/SafetyCenterIssue$Action;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mActions:Ljava/util/List;

    .line 620
    return-object p0
.end method

.method public whitelist setAttributionTitle(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 4
    .param p1, "attributionTitle"    # Ljava/lang/CharSequence;

    .line 579
    invoke-static {}, Landroid/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 583
    iput-object p1, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mAttributionTitle:Ljava/lang/CharSequence;

    .line 584
    return-object p0

    .line 580
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Method not supported on versions lower than UPSIDE_DOWN_CAKE"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setDismissible(Z)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 2
    .param p1, "dismissible"    # Z

    .line 600
    iput-boolean p1, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mDismissible:Z

    .line 601
    return-object p0
.end method

.method public whitelist setGroupId(Ljava/lang/String;)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 4
    .param p1, "groupId"    # Ljava/lang/String;

    .line 636
    invoke-static {}, Landroid/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 640
    iput-object p1, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mGroupId:Ljava/lang/String;

    .line 641
    return-object p0

    .line 637
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Method not supported on versions lower than UPSIDE_DOWN_CAKE"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setId(Ljava/lang/String;)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 3
    .param p1, "id"    # Ljava/lang/String;

    .line 540
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mId:Ljava/lang/String;

    .line 541
    return-object p0
.end method

.method public blacklist setIssueTypeId(Ljava/lang/String;)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 3
    .param p1, "issueTypeId"    # Ljava/lang/String;

    .line 684
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mIssueTypeId:Ljava/lang/String;

    .line 685
    return-object p0
.end method

.method public blacklist setSafetySourceIds(Ljava/util/Set;)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/safetycenter/SafetyCenterIssue$Builder;"
        }
    .end annotation

    .line 665
    .local p1, "safetySourceIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSafetySourceIds:Ljava/util/Set;

    .line 666
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSafetySourceIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    .line 671
    return-object p0

    .line 667
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "At least one safety source ID must be provided when open_safety_center_apis is enabled"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setSafetySourceIssueId(Ljava/lang/String;)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 3
    .param p1, "safetySourceIssueId"    # Ljava/lang/String;

    .line 698
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSafetySourceIssueId:Ljava/lang/String;

    .line 699
    return-object p0
.end method

.method public whitelist setSeverityLevel(I)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 3
    .param p1, "severityLevel"    # I

    .line 593
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterIssue;->-$$Nest$smvalidateIssueSeverityLevel(I)I

    move-result v0

    iput v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSeverityLevel:I

    .line 594
    return-object p0
.end method

.method public whitelist setShouldConfirmDismissal(Z)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 2
    .param p1, "confirmDismissal"    # Z

    .line 609
    iput-boolean p1, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mShouldConfirmDismissal:Z

    .line 610
    return-object p0
.end method

.method public whitelist setSubtitle(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 2
    .param p1, "subtitle"    # Ljava/lang/CharSequence;

    .line 554
    iput-object p1, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSubtitle:Ljava/lang/CharSequence;

    .line 555
    return-object p0
.end method

.method public whitelist setSummary(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 3
    .param p1, "summary"    # Ljava/lang/CharSequence;

    .line 561
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mSummary:Ljava/lang/CharSequence;

    .line 562
    return-object p0
.end method

.method public whitelist setTitle(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 3
    .param p1, "title"    # Ljava/lang/CharSequence;

    .line 547
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mTitle:Ljava/lang/CharSequence;

    .line 548
    return-object p0
.end method

.method public blacklist setUser(Landroid/os/UserHandle;)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 3
    .param p1, "user"    # Landroid/os/UserHandle;

    .line 652
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserHandle;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterIssue$Builder;->mUser:Landroid/os/UserHandle;

    .line 653
    return-object p0
.end method
