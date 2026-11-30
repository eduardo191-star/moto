.class final Lcom/android/safetycenter/SafetyCenterService$Stub;
.super Landroid/safetycenter/ISafetyCenterManager$Stub;
.source "SafetyCenterService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/SafetyCenterService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Stub"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/safetycenter/SafetyCenterService;


# direct methods
.method private constructor <init>(Lcom/android/safetycenter/SafetyCenterService;)V
    .registers 2

    .line 293
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-direct {p0}, Landroid/safetycenter/ISafetyCenterManager$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/safetycenter/SafetyCenterService;Lcom/android/safetycenter/SafetyCenterService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterService$Stub;-><init>(Lcom/android/safetycenter/SafetyCenterService;)V

    return-void
.end method

.method private checkApiEnabled(Ljava/lang/String;)Z
    .registers 3

    .line 786
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->isApiEnabled()Z

    move-result p0

    if-nez p0, :cond_20

    .line 787
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Called "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", but Safety Center is disabled"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SafetyCenterService"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_20
    const/4 p0, 0x1

    return p0
.end method

.method private checkDumpPermission(Ljava/io/PrintWriter;)Z
    .registers 3

    .line 860
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "android.permission.DUMP"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_36

    .line 862
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Permission Denial: can\'t dump safety_center from from pid="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 866
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", uid="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 868
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " due to missing android.permission.DUMP permission"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 862
    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_36
    const/4 p0, 0x1

    return p0
.end method

.method private varargs enforceAnyCallingOrSelfPermissions(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 6

    .line 707
    array-length v0, p2

    if-eqz v0, :cond_3c

    const/4 v0, 0x0

    .line 710
    :goto_4
    array-length v1, p2

    if-ge v0, v1, :cond_19

    .line 711
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    aget-object v2, p2, v0

    invoke-virtual {v1, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_16

    return-void

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 716
    :cond_19
    new-instance p0, Ljava/lang/SecurityException;

    .line 719
    invoke-static {p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 716
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " requires any of: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 719
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", but none were granted"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 708
    :cond_3c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Must check at least one permission"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private enforceCrossUserPermission(Ljava/lang/String;I)Z
    .registers 8

    .line 725
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    .line 727
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 725
    invoke-static {p2, v1, v1, p1, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 728
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    const-string v2, " with user id: "

    const-string v3, "Called "

    const-string v4, "SafetyCenterService"

    if-nez v0, :cond_37

    .line 729
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", which does not correspond to an existing user"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 738
    :cond_37
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/android/safetycenter/UserProfileGroup;->isSupported(ILandroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_5e

    .line 739
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", which is an unsupported user"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_5e
    const/4 p0, 0x1

    return p0
.end method

.method private enforcePackage(ILjava/lang/String;I)Z
    .registers 7

    .line 759
    const-string v0, "Package: "

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_66

    .line 763
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-wide/16 v1, 0x0

    .line 767
    :try_start_14
    invoke-static {v1, v2}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    move-result-object v1

    .line 766
    invoke-virtual {p0, p2, v1, p3}, Landroid/content/pm/PackageManager;->getPackageUidAsUser(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;I)I

    move-result p0
    :try_end_1c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_14 .. :try_end_1c} :catch_4a

    const/4 p3, 0x1

    if-eqz p1, :cond_49

    const/16 v1, 0x3e8

    if-ne p1, v1, :cond_24

    goto :goto_49

    .line 775
    :cond_24
    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v1

    invoke-static {p0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result p0

    if-ne v1, p0, :cond_2f

    return p3

    .line 776
    :cond_2f
    new-instance p0, Ljava/lang/SecurityException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", does not belong to calling uid: "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_49
    :goto_49
    return p3

    :catch_4a
    move-exception p0

    .line 769
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", not found for user id: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SafetyCenterService"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0

    .line 760
    :cond_66
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "packageName may not be empty"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private enforceSameUserProfileGroup(Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;I)V
    .registers 5

    .line 795
    invoke-virtual {p2, p3}, Lcom/android/safetycenter/UserProfileGroup;->contains(I)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 796
    :cond_7
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " requires target user id "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " to be within the same profile group of the caller: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private executeSafetyCenterIssueActionWithOptionalTaskId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;I)V
    .registers 8

    .line 608
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 609
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 610
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 611
    const-string v1, "android.permission.MANAGE_SAFETY_CENTER"

    const-string v2, "executeSafetyCenterIssueAction"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 613
    invoke-direct {p0, v2, p4}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforceCrossUserPermission(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_89

    .line 614
    invoke-direct {p0, v2}, Lcom/android/safetycenter/SafetyCenterService$Stub;->checkApiEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_20

    goto :goto_89

    .line 618
    :cond_20
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->issueIdFromString(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    move-result-object p1

    .line 620
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v0

    .line 622
    invoke-static {p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->issueActionIdFromString(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    move-result-object p2

    .line 623
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_62

    .line 630
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p4}, Lcom/android/safetycenter/UserProfileGroup;->fromUser(Landroid/content/Context;I)Lcom/android/safetycenter/UserProfileGroup;

    move-result-object p4

    .line 634
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v0

    .line 631
    invoke-direct {p0, v2, p4, v0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforceSameUserProfileGroup(Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;I)V

    if-eqz p3, :cond_4a

    goto :goto_5c

    .line 640
    :cond_4a
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->hasTaskId()Z

    move-result p3

    if-eqz p3, :cond_5a

    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->getTaskId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_58
    move-object p3, p1

    goto :goto_5c

    :cond_5a
    const/4 p1, 0x0

    goto :goto_58

    .line 642
    :goto_5c
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0, p2, p4, p3}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mexecuteIssueActionInternal(Lcom/android/safetycenter/SafetyCenterService;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Lcom/android/safetycenter/UserProfileGroup;Ljava/lang/Integer;)V

    return-void

    .line 624
    :cond_62
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 625
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;)Ljava/lang/String;

    move-result-object p1

    .line 627
    invoke-static {p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Ljava/lang/String;

    move-result-object p2

    .line 624
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    .line 625
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " and "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 627
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " do not match"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_89
    :goto_89
    return-void
.end method

.method private isApiEnabled()Z
    .registers 1

    .line 703
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mcanUseSafetyCenter(Lcom/android/safetycenter/SafetyCenterService;)Z

    move-result p0

    if-eqz p0, :cond_10

    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getSafetyCenterEnabled()Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public addOnSafetyCenterDataChangedListener(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;Ljava/lang/String;I)V
    .registers 7

    .line 487
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 488
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 489
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_SAFETY_CENTER"

    const-string v2, "addOnSafetyCenterDataChangedListener"

    .line 490
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 492
    const-string v0, "addOnSafetyCenterDataChangedListener"

    invoke-direct {p0, v0, p3}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforceCrossUserPermission(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_60

    .line 493
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-direct {p0, v0, p2, p3}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforcePackage(ILjava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_60

    const-string v0, "addOnSafetyCenterDataChangedListener"

    .line 494
    invoke-direct {p0, v0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->checkApiEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    goto :goto_60

    .line 498
    :cond_2e
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p3}, Lcom/android/safetycenter/UserProfileGroup;->fromUser(Landroid/content/Context;I)Lcom/android/safetycenter/UserProfileGroup;

    move-result-object v0

    .line 499
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v1

    monitor-enter v1

    .line 500
    :try_start_3f
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterListeners(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterListeners;

    move-result-object v2

    .line 501
    invoke-virtual {v2, p1, p2, p3}, Lcom/android/safetycenter/SafetyCenterListeners;->addListener(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;Ljava/lang/String;I)Landroid/safetycenter/IOnSafetyCenterDataChangedListener;

    move-result-object p1

    if-nez p1, :cond_4f

    .line 503
    monitor-exit v1

    return-void

    :catchall_4d
    move-exception p0

    goto :goto_5e

    .line 505
    :cond_4f
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataFactory(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterDataFactory;

    move-result-object p0

    .line 507
    invoke-virtual {p0, p2, v0}, Lcom/android/safetycenter/SafetyCenterDataFactory;->assembleSafetyCenterData(Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;)Landroid/safetycenter/SafetyCenterData;

    move-result-object p0

    .line 505
    invoke-static {p1, p0}, Lcom/android/safetycenter/SafetyCenterListeners;->deliverDataForListener(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;Landroid/safetycenter/SafetyCenterData;)V

    .line 509
    monitor-exit v1

    return-void

    :goto_5e
    monitor-exit v1
    :try_end_5f
    .catchall {:try_start_3f .. :try_end_5f} :catchall_4d

    throw p0

    :cond_60
    :goto_60
    return-void
.end method

.method public clearAllSafetySourceDataForTests()V
    .registers 4

    .line 647
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_SAFETY_CENTER"

    const-string v2, "clearAllSafetySourceDataForTests"

    .line 648
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 650
    const-string v0, "clearAllSafetySourceDataForTests"

    invoke-direct {p0, v0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->checkApiEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    return-void

    .line 654
    :cond_16
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    .line 655
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/safetycenter/UserProfileGroup;->getAllUserProfileGroups(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 656
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v1

    monitor-enter v1

    .line 658
    :try_start_27
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mclearDataLocked(Lcom/android/safetycenter/SafetyCenterService;)V

    .line 659
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataChangeNotifier(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->updateDataConsumers(Ljava/util/List;)V

    .line 660
    monitor-exit v1

    return-void

    :catchall_37
    move-exception p0

    monitor-exit v1
    :try_end_39
    .catchall {:try_start_27 .. :try_end_39} :catchall_37

    throw p0
.end method

.method public clearSafetyCenterConfigForTests()V
    .registers 4

    .line 685
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_SAFETY_CENTER"

    const-string v2, "clearSafetyCenterConfigForTests"

    .line 686
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 688
    const-string v0, "clearSafetyCenterConfigForTests"

    invoke-direct {p0, v0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->checkApiEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    return-void

    .line 692
    :cond_16
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    .line 693
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/safetycenter/UserProfileGroup;->getAllUserProfileGroups(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 694
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v1

    monitor-enter v1

    .line 695
    :try_start_27
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterConfigReader(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterConfigReader;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/safetycenter/SafetyCenterConfigReader;->clearConfigOverrideForTests()V

    .line 697
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mclearDataLocked(Lcom/android/safetycenter/SafetyCenterService;)V

    .line 698
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataChangeNotifier(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->updateDataConsumers(Ljava/util/List;)V

    .line 699
    monitor-exit v1

    return-void

    :catchall_40
    move-exception p0

    monitor-exit v1
    :try_end_42
    .catchall {:try_start_27 .. :try_end_42} :catchall_40

    throw p0
.end method

.method public dismissSafetyCenterIssue(Ljava/lang/String;I)V
    .registers 9

    .line 531
    const-string v0, "Error dispatching dismissal for issue: "

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 532
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "android.permission.MANAGE_SAFETY_CENTER"

    const-string v3, "dismissSafetyCenterIssue"

    .line 533
    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 535
    const-string v1, "dismissSafetyCenterIssue"

    invoke-direct {p0, v1, p2}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforceCrossUserPermission(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_bb

    const-string v1, "dismissSafetyCenterIssue"

    .line 536
    invoke-direct {p0, v1}, Lcom/android/safetycenter/SafetyCenterService$Stub;->checkApiEnabled(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_24

    goto/16 :goto_bb

    .line 540
    :cond_24
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->issueIdFromString(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    move-result-object p1

    .line 542
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object p1

    .line 543
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p2}, Lcom/android/safetycenter/UserProfileGroup;->fromUser(Landroid/content/Context;I)Lcom/android/safetycenter/UserProfileGroup;

    move-result-object v1

    .line 544
    const-string v2, "dismissSafetyCenterIssue"

    .line 545
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v3

    .line 544
    invoke-direct {p0, v2, v1, v3}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforceSameUserProfileGroup(Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;I)V

    .line 546
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v2

    monitor-enter v2

    .line 547
    :try_start_46
    iget-object v3, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v3}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataManager(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/data/SafetyCenterDataManager;

    move-result-object v3

    .line 548
    invoke-virtual {v3, p1}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getSafetySourceIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/safetycenter/SafetySourceIssue;

    move-result-object v3

    if-nez v3, :cond_5d

    .line 550
    const-string p0, "SafetyCenterService"

    const-string p1, "Attempt to dismiss an issue that is not provided by the source"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    monitor-exit v2

    return-void

    :catchall_5b
    move-exception p0

    goto :goto_b9

    .line 556
    :cond_5d
    iget-object v4, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v4}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataManager(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/data/SafetyCenterDataManager;

    move-result-object v4

    .line 557
    invoke-virtual {v3}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v5

    .line 556
    invoke-virtual {v4, p1, v5}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->isIssueDismissed(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)Z

    move-result v4

    if-eqz v4, :cond_76

    .line 558
    const-string p0, "SafetyCenterService"

    const-string p1, "Attempt to dismiss an issue that is already dismissed"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    monitor-exit v2

    return-void

    .line 563
    :cond_76
    iget-object v4, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v4}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataManager(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/data/SafetyCenterDataManager;

    move-result-object v4

    invoke-virtual {v4, p1}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->dismissSafetyCenterIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V

    .line 565
    invoke-virtual {v3}, Landroid/safetycenter/SafetySourceIssue;->getOnDismissPendingIntent()Landroid/app/PendingIntent;

    move-result-object v3

    if-eqz v3, :cond_ae

    .line 566
    iget-object v4, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    .line 567
    invoke-static {v4, v3}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mdispatchPendingIntent(Lcom/android/safetycenter/SafetyCenterService;Landroid/app/PendingIntent;)Z

    move-result v3

    if-nez v3, :cond_ae

    .line 568
    const-string v3, "SafetyCenterService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 571
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceIssueId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", of source: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 573
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 568
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    :cond_ae
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataChangeNotifier(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    move-result-object p0

    invoke-virtual {p0, v1, p2}, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->updateDataConsumers(Lcom/android/safetycenter/UserProfileGroup;I)V

    .line 579
    monitor-exit v2

    return-void

    :goto_b9
    monitor-exit v2
    :try_end_ba
    .catchall {:try_start_46 .. :try_end_ba} :catchall_5b

    throw p0

    :cond_bb
    :goto_bb
    return-void
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7

    .line 826
    invoke-direct {p0, p2}, Lcom/android/safetycenter/SafetyCenterService$Stub;->checkDumpPermission(Ljava/io/PrintWriter;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 829
    :cond_7
    invoke-static {p3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    .line 830
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    .line 831
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v1

    monitor-enter v1

    if-nez v0, :cond_24

    .line 832
    :try_start_18
    const-string v2, "service"

    invoke-interface {p3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    goto :goto_24

    :catchall_21
    move-exception p0

    goto/16 :goto_aa

    .line 833
    :cond_24
    :goto_24
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2, p2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mdumpLocked(Lcom/android/safetycenter/SafetyCenterService;Ljava/io/PrintWriter;)V

    :cond_29
    if-nez v0, :cond_33

    .line 835
    const-string v2, "flags"

    invoke-interface {p3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 836
    :cond_33
    invoke-static {p2}, Lcom/android/safetycenter/SafetyCenterFlags;->dump(Ljava/io/PrintWriter;)V

    :cond_36
    if-nez v0, :cond_40

    .line 838
    const-string v2, "config"

    invoke-interface {p3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_49

    .line 839
    :cond_40
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterConfigReader(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterConfigReader;

    move-result-object v2

    invoke-virtual {v2, p2}, Lcom/android/safetycenter/SafetyCenterConfigReader;->dump(Ljava/io/PrintWriter;)V

    :cond_49
    if-nez v0, :cond_53

    .line 841
    const-string v2, "data"

    invoke-interface {p3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5c

    .line 842
    :cond_53
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataManager(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/data/SafetyCenterDataManager;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;)V

    :cond_5c
    if-nez v0, :cond_66

    .line 844
    const-string p1, "refresh"

    invoke-interface {p3, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6f

    .line 845
    :cond_66
    iget-object p1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterRefreshTracker(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->dump(Ljava/io/PrintWriter;)V

    :cond_6f
    if-nez v0, :cond_79

    .line 847
    const-string p1, "timeouts"

    invoke-interface {p3, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_82

    .line 848
    :cond_79
    iget-object p1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterTimeouts(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterTimeouts;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/safetycenter/SafetyCenterTimeouts;->dump(Ljava/io/PrintWriter;)V

    :cond_82
    if-nez v0, :cond_8c

    .line 850
    const-string p1, "listeners"

    invoke-interface {p3, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_95

    .line 851
    :cond_8c
    iget-object p1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterListeners(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterListeners;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/safetycenter/SafetyCenterListeners;->dump(Ljava/io/PrintWriter;)V

    :cond_95
    if-nez v0, :cond_9f

    .line 853
    const-string p1, "notifications"

    invoke-interface {p3, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a8

    .line 854
    :cond_9f
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmNotificationSender(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->dump(Ljava/io/PrintWriter;)V

    .line 856
    :cond_a8
    monitor-exit v1

    return-void

    :goto_aa
    monitor-exit v1
    :try_end_ab
    .catchall {:try_start_18 .. :try_end_ab} :catchall_21

    throw p0
.end method

.method public executeSafetyCenterIssueAction(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    const/4 v0, 0x0

    .line 585
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/safetycenter/SafetyCenterService$Stub;->executeSafetyCenterIssueActionWithOptionalTaskId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;I)V

    return-void
.end method

.method public executeSafetyCenterIssueActionWithTaskId(Ljava/lang/String;Ljava/lang/String;II)V
    .registers 5

    .line 599
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    .line 596
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/safetycenter/SafetyCenterService$Stub;->executeSafetyCenterIssueActionWithOptionalTaskId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;I)V

    return-void
.end method

.method public getSafetyCenterConfig()Landroid/safetycenter/config/SafetyCenterConfig;
    .registers 4

    .line 449
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_SAFETY_CENTER"

    const-string v2, "getSafetyCenterConfig"

    .line 450
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mcanUseSafetyCenter(Lcom/android/safetycenter/SafetyCenterService;)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 455
    const-string p0, "SafetyCenterService"

    const-string v0, "Called getSafetyCenterConfig, but Safety Center is not supported"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 459
    :cond_1e
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v0

    monitor-enter v0

    .line 460
    :try_start_25
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterConfigReader(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterConfigReader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader;->getSafetyCenterConfig()Landroid/safetycenter/config/SafetyCenterConfig;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_31
    move-exception p0

    .line 461
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_25 .. :try_end_33} :catchall_31

    throw p0
.end method

.method public getSafetyCenterData(Ljava/lang/String;I)Landroid/safetycenter/SafetyCenterData;
    .registers 6

    .line 466
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 467
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_SAFETY_CENTER"

    const-string v2, "getSafetyCenterData"

    .line 468
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    const-string v0, "getSafetyCenterData"

    invoke-direct {p0, v0, p2}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforceCrossUserPermission(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 470
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-direct {p0, v0, p1, p2}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforcePackage(ILjava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_4b

    const-string v0, "getSafetyCenterData"

    .line 471
    invoke-direct {p0, v0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->checkApiEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2b

    goto :goto_4b

    .line 475
    :cond_2b
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/android/safetycenter/UserProfileGroup;->fromUser(Landroid/content/Context;I)Lcom/android/safetycenter/UserProfileGroup;

    move-result-object p2

    .line 476
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v0

    monitor-enter v0

    .line 477
    :try_start_3c
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataFactory(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterDataFactory;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/safetycenter/SafetyCenterDataFactory;->assembleSafetyCenterData(Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;)Landroid/safetycenter/SafetyCenterData;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_48
    move-exception p0

    .line 479
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_3c .. :try_end_4a} :catchall_48

    throw p0

    .line 472
    :cond_4b
    :goto_4b
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getDefaultSafetyCenterData()Landroid/safetycenter/SafetyCenterData;

    move-result-object p0

    return-object p0
.end method

.method public getSafetySourceData(Ljava/lang/String;Ljava/lang/String;I)Landroid/safetycenter/SafetySourceData;
    .registers 7

    .line 354
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 356
    const-string v0, "getSafetySourceData"

    const-string v1, "android.permission.SEND_SAFETY_CENTER_UPDATE"

    const-string v2, "android.permission.MANAGE_SAFETY_CENTER"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforceAnyCallingOrSelfPermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 358
    const-string v0, "getSafetySourceData"

    invoke-direct {p0, v0, p3}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforceCrossUserPermission(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 359
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-direct {p0, v0, p2, p3}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforcePackage(ILjava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_44

    const-string v0, "getSafetySourceData"

    .line 360
    invoke-direct {p0, v0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->checkApiEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    goto :goto_44

    .line 364
    :cond_2e
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v0

    monitor-enter v0

    .line 365
    :try_start_35
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataManager(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/data/SafetyCenterDataManager;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getSafetySourceData(Ljava/lang/String;Ljava/lang/String;I)Landroid/safetycenter/SafetySourceData;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_41
    move-exception p0

    .line 367
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_35 .. :try_end_43} :catchall_41

    throw p0

    :cond_44
    :goto_44
    const/4 p0, 0x0

    return-object p0
.end method

.method public handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I
    .registers 11

    .line 811
    new-instance v0, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    .line 812
    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmDeviceSupportsSafetyCenter(Lcom/android/safetycenter/SafetyCenterService;)Z

    move-result v2

    invoke-direct {v0, v1, p0, v2}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;-><init>(Landroid/content/Context;Landroid/safetycenter/ISafetyCenterManager;Z)V

    .line 817
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    .line 818
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    .line 819
    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    move-object v1, p0

    move-object v5, p4

    .line 815
    invoke-virtual/range {v0 .. v5}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public isSafetyCenterEnabled()Z
    .registers 3

    .line 296
    const-string v0, "android.permission.READ_SAFETY_CENTER_STATUS"

    const-string v1, "android.permission.SEND_SAFETY_CENTER_UPDATE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "isSafetyCenterEnabled"

    invoke-direct {p0, v1, v0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforceAnyCallingOrSelfPermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 299
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->isApiEnabled()Z

    move-result p0

    return p0
.end method

.method public refreshSafetySources(II)V
    .registers 6

    .line 414
    invoke-static {p1}, Lcom/android/safetycenter/RefreshReasons;->validate(I)V

    .line 415
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_SAFETY_CENTER"

    const-string v2, "refreshSafetySources"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    const-string v0, "refreshSafetySources"

    invoke-direct {p0, v0, p2}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforceCrossUserPermission(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_32

    const-string v0, "refreshSafetySources"

    .line 417
    invoke-direct {p0, v0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->checkApiEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    goto :goto_32

    .line 421
    :cond_21
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v0

    monitor-enter v0

    .line 422
    :try_start_28
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0, p1, p2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mstartRefreshingSafetySourcesLocked(Lcom/android/safetycenter/SafetyCenterService;II)V

    .line 423
    monitor-exit v0

    return-void

    :catchall_2f
    move-exception p0

    monitor-exit v0
    :try_end_31
    .catchall {:try_start_28 .. :try_end_31} :catchall_2f

    throw p0

    :cond_32
    :goto_32
    return-void
.end method

.method public refreshSpecificSafetySources(IILjava/util/List;)V
    .registers 7

    .line 432
    const-string v0, "safetySourceIds cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 433
    invoke-static {p1}, Lcom/android/safetycenter/RefreshReasons;->validate(I)V

    .line 434
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_SAFETY_CENTER"

    const-string v2, "refreshSpecificSafetySources"

    .line 435
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 436
    const-string v0, "refreshSpecificSafetySources"

    invoke-direct {p0, v0, p2}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforceCrossUserPermission(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_37

    const-string v0, "refreshSpecificSafetySources"

    .line 437
    invoke-direct {p0, v0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->checkApiEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_26

    goto :goto_37

    .line 441
    :cond_26
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v0

    monitor-enter v0

    .line 442
    :try_start_2d
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0, p1, p2, p3}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mstartRefreshingSafetySourcesLocked(Lcom/android/safetycenter/SafetyCenterService;IILjava/util/List;)V

    .line 443
    monitor-exit v0

    return-void

    :catchall_34
    move-exception p0

    monitor-exit v0
    :try_end_36
    .catchall {:try_start_2d .. :try_end_36} :catchall_34

    throw p0

    :cond_37
    :goto_37
    return-void
.end method

.method public removeOnSafetyCenterDataChangedListener(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;I)V
    .registers 6

    .line 515
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 516
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_SAFETY_CENTER"

    const-string v2, "removeOnSafetyCenterDataChangedListener"

    .line 517
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 519
    const-string v0, "removeOnSafetyCenterDataChangedListener"

    invoke-direct {p0, v0, p2}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforceCrossUserPermission(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_36

    const-string v0, "removeOnSafetyCenterDataChangedListener"

    .line 520
    invoke-direct {p0, v0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->checkApiEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    goto :goto_36

    .line 524
    :cond_21
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v0

    monitor-enter v0

    .line 525
    :try_start_28
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterListeners(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterListeners;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/safetycenter/SafetyCenterListeners;->removeListener(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;I)Z

    .line 526
    monitor-exit v0

    return-void

    :catchall_33
    move-exception p0

    monitor-exit v0
    :try_end_35
    .catchall {:try_start_28 .. :try_end_35} :catchall_33

    throw p0

    :cond_36
    :goto_36
    return-void
.end method

.method public reportSafetySourceError(Ljava/lang/String;Landroid/safetycenter/SafetySourceErrorDetails;Ljava/lang/String;I)V
    .registers 8

    .line 376
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 379
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.SEND_SAFETY_CENTER_UPDATE"

    const-string v2, "reportSafetySourceError"

    .line 380
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    const-string v0, "reportSafetySourceError"

    invoke-direct {p0, v0, p4}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforceCrossUserPermission(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_89

    .line 383
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-direct {p0, v0, p3, p4}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforcePackage(ILjava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_89

    const-string v0, "reportSafetySourceError"

    .line 384
    invoke-direct {p0, v0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->checkApiEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_31

    goto :goto_89

    .line 388
    :cond_31
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p4}, Lcom/android/safetycenter/UserProfileGroup;->fromUser(Landroid/content/Context;I)Lcom/android/safetycenter/UserProfileGroup;

    move-result-object v0

    .line 389
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v1

    monitor-enter v1

    .line 390
    :try_start_42
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataManager(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/data/SafetyCenterDataManager;

    move-result-object v2

    .line 391
    invoke-virtual {v2, p2, p1, p3, p4}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->reportSafetySourceError(Landroid/safetycenter/SafetySourceErrorDetails;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_6e

    .line 395
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceErrorDetails;->getSafetyEvent()Landroid/safetycenter/SafetyEvent;

    move-result-object p2

    invoke-virtual {p2}, Landroid/safetycenter/SafetyEvent;->getType()I

    move-result p2

    const/16 p3, 0x190

    if-ne p2, p3, :cond_6e

    .line 397
    new-instance p2, Landroid/safetycenter/SafetyCenterErrorDetails;

    iget-object p3, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p3}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterResourcesApk(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    move-result-object p3

    const-string v2, "resolving_action_error"

    .line 399
    invoke-virtual {p3, v2}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/safetycenter/SafetyCenterErrorDetails;-><init>(Ljava/lang/CharSequence;)V

    goto :goto_6f

    :catchall_6c
    move-exception p0

    goto :goto_87

    :cond_6e
    const/4 p2, 0x0

    :goto_6f
    if-eqz p1, :cond_7a

    .line 403
    iget-object p1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataChangeNotifier(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    move-result-object p1

    invoke-virtual {p1, v0, p4}, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->updateDataConsumers(Lcom/android/safetycenter/UserProfileGroup;I)V

    :cond_7a
    if-eqz p2, :cond_85

    .line 406
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterListeners(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterListeners;

    move-result-object p0

    invoke-virtual {p0, v0, p2}, Lcom/android/safetycenter/SafetyCenterListeners;->deliverErrorForUserProfileGroup(Lcom/android/safetycenter/UserProfileGroup;Landroid/safetycenter/SafetyCenterErrorDetails;)V

    .line 409
    :cond_85
    monitor-exit v1

    return-void

    :goto_87
    monitor-exit v1
    :try_end_88
    .catchall {:try_start_42 .. :try_end_88} :catchall_6c

    throw p0

    :cond_89
    :goto_89
    return-void
.end method

.method public setSafetyCenterConfigForTests(Landroid/safetycenter/config/SafetyCenterConfig;)V
    .registers 5

    .line 665
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 666
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_SAFETY_CENTER"

    const-string v2, "setSafetyCenterConfigForTests"

    .line 667
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 669
    const-string v0, "setSafetyCenterConfigForTests"

    invoke-direct {p0, v0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->checkApiEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    return-void

    .line 673
    :cond_19
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    .line 674
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/safetycenter/UserProfileGroup;->getAllUserProfileGroups(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 675
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v1

    monitor-enter v1

    .line 676
    :try_start_2a
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterConfigReader(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterConfigReader;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/android/safetycenter/SafetyCenterConfigReader;->setConfigOverrideForTests(Landroid/safetycenter/config/SafetyCenterConfig;)V

    .line 678
    iget-object p1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mclearDataLocked(Lcom/android/safetycenter/SafetyCenterService;)V

    .line 679
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataChangeNotifier(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->updateDataConsumers(Ljava/util/List;)V

    .line 680
    monitor-exit v1

    return-void

    :catchall_43
    move-exception p0

    monitor-exit v1
    :try_end_45
    .catchall {:try_start_2a .. :try_end_45} :catchall_43

    throw p0
.end method

.method public setSafetySourceData(Ljava/lang/String;Landroid/safetycenter/SafetySourceData;Landroid/safetycenter/SafetyEvent;Ljava/lang/String;I)V
    .registers 15

    .line 309
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 310
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 311
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 312
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.SEND_SAFETY_CENTER_UPDATE"

    const-string v2, "setSafetySourceData"

    .line 313
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    const-string v0, "setSafetySourceData"

    invoke-direct {p0, v0, p5}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforceCrossUserPermission(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_87

    .line 316
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-direct {p0, v0, p4, p5}, Lcom/android/safetycenter/SafetyCenterService$Stub;->enforcePackage(ILjava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_87

    const-string v0, "setSafetySourceData"

    .line 317
    invoke-direct {p0, v0}, Lcom/android/safetycenter/SafetyCenterService$Stub;->checkApiEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_31

    goto :goto_87

    .line 321
    :cond_31
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p5}, Lcom/android/safetycenter/UserProfileGroup;->fromUser(Landroid/content/Context;I)Lcom/android/safetycenter/UserProfileGroup;

    move-result-object v0

    .line 322
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v1

    monitor-enter v1

    .line 323
    :try_start_42
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetySourceDataFix(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/data/SafetySourceDataFix;

    move-result-object v2

    .line 324
    invoke-virtual {v2, p1, p2, p4, p5}, Lcom/android/safetycenter/data/SafetySourceDataFix;->maybeOverrideSafetySourceData(Ljava/lang/String;Landroid/safetycenter/SafetySourceData;Ljava/lang/String;I)Landroid/safetycenter/SafetySourceData;

    move-result-object v4

    .line 326
    iget-object p2, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataManager(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/data/SafetyCenterDataManager;

    move-result-object p2

    .line 327
    invoke-static {p2, p1, v4, p3, p5}, Lcom/android/safetycenter/data/SafetyEventFix;->maybeOverrideSafetyEvent(Lcom/android/safetycenter/data/SafetyCenterDataManager;Ljava/lang/String;Landroid/safetycenter/SafetySourceData;Landroid/safetycenter/SafetyEvent;I)Landroid/safetycenter/SafetyEvent;

    move-result-object v6

    .line 333
    iget-object p2, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataManager(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/data/SafetyCenterDataManager;

    move-result-object v3

    move-object v5, p1

    move-object v7, p4

    move v8, p5

    .line 334
    invoke-virtual/range {v3 .. v8}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->setSafetySourceData(Landroid/safetycenter/SafetySourceData;Ljava/lang/String;Landroid/safetycenter/SafetyEvent;Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_83

    .line 341
    invoke-virtual {v6}, Landroid/safetycenter/SafetyEvent;->getType()I

    move-result p1

    const/16 p2, 0x12c

    if-ne p1, p2, :cond_7a

    .line 342
    iget-object p1, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmNotificationSender(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;

    move-result-object p1

    invoke-virtual {p1, v5, v6, v8}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->notifyActionSuccess(Ljava/lang/String;Landroid/safetycenter/SafetyEvent;I)V

    goto :goto_7a

    :catchall_77
    move-exception v0

    move-object p0, v0

    goto :goto_85

    .line 345
    :cond_7a
    :goto_7a
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$Stub;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataChangeNotifier(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    move-result-object p0

    invoke-virtual {p0, v0, v8}, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->updateDataConsumers(Lcom/android/safetycenter/UserProfileGroup;I)V

    .line 347
    :cond_83
    monitor-exit v1

    return-void

    :goto_85
    monitor-exit v1
    :try_end_86
    .catchall {:try_start_42 .. :try_end_86} :catchall_77

    throw p0

    :cond_87
    :goto_87
    return-void
.end method
