.class public Lcom/mediatek/cta/CtaManager;
.super Ljava/lang/Object;
.source "CtaManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/cta/CtaManager$ActionType;,
        Lcom/mediatek/cta/CtaManager$KeywordType;
    }
.end annotation


# static fields
.field private static blacklist PLATFORM_PACKAGE_NAME:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 56
    const-string v0, "android"

    sput-object v0, Lcom/mediatek/cta/CtaManager;->PLATFORM_PACKAGE_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist addAutoBootService(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 535
    return-void
.end method

.method public blacklist changeAppAutoBootStatus(Landroid/content/Context;Ljava/lang/String;ZI)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "status"    # Z
    .param p4, "userId"    # I

    .line 513
    return-void
.end method

.method public blacklist checkAutoBootPermission(Landroid/content/Context;Ljava/lang/String;I)Z
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "userId"    # I

    .line 484
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist createCtaPermsController(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 64
    return-void
.end method

.method public blacklist enforceCheckPermission(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4
    .param p1, "permission"    # Ljava/lang/String;
    .param p2, "action"    # Ljava/lang/String;

    .line 241
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist enforceCheckPermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "permission"    # Ljava/lang/String;
    .param p3, "action"    # Ljava/lang/String;

    .line 246
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist filterReceiver(Landroid/content/Context;Landroid/content/Intent;Ljava/util/List;I)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p4, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/Intent;",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;I)V"
        }
    .end annotation

    .line 169
    .local p3, "receivers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    return-void
.end method

.method public blacklist getCtaAddedPermissionGroups()[Ljava/lang/String;
    .registers 2

    .line 237
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getCtaOnlyPermissions()[Ljava/lang/String;
    .registers 2

    .line 293
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getCtaPlatformPerms()Landroid/util/ArrayMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 302
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getOpNum()I
    .registers 2

    .line 480
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getOpStrs()[Ljava/lang/String;
    .registers 2

    .line 458
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getPermRecordPerms(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 119
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getPermRecordPkgs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 108
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getRequestTimes(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 131
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getsOpToString(I)Ljava/lang/String;
    .registers 3
    .param p1, "op"    # I

    .line 450
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist isCtaAddedPermGroup(Ljava/lang/String;)Z
    .registers 3
    .param p1, "group"    # Ljava/lang/String;

    .line 207
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isCtaMonitoredPerms(Ljava/lang/String;)Z
    .registers 3
    .param p1, "perm"    # Ljava/lang/String;

    .line 217
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isCtaOnlyPermission(Ljava/lang/String;)Z
    .registers 3
    .param p1, "perm"    # Ljava/lang/String;

    .line 197
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isCtaSupported()Z
    .registers 2

    .line 178
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isPermissionReviewRequired(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IZ)Z
    .registers 7
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "sharedUserId"    # Ljava/lang/String;
    .param p4, "userId"    # I
    .param p5, "reviewRequiredByCache"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IZ)Z"
        }
    .end annotation

    .line 98
    .local p3, "requestedPermissions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isPlatformPermission(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "permName"    # Ljava/lang/String;

    .line 258
    if-eqz p1, :cond_c

    sget-object v0, Lcom/mediatek/cta/CtaManager;->PLATFORM_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 259
    const/4 v0, 0x1

    return v0

    .line 261
    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isPlatformPermissionGroup(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "groupName"    # Ljava/lang/String;

    .line 229
    if-eqz p1, :cond_c

    sget-object v0, Lcom/mediatek/cta/CtaManager;->PLATFORM_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 230
    const/4 v0, 0x1

    return v0

    .line 232
    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isSystemApp(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pkgName"    # Ljava/lang/String;

    .line 273
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist needClearReviewFlagAfterUpgrade(ZLjava/lang/String;Ljava/lang/String;)Z
    .registers 5
    .param p1, "updatedPkgReviewRequired"    # Z
    .param p2, "pkg"    # Ljava/lang/String;
    .param p3, "name"    # Ljava/lang/String;

    .line 471
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist needGrantCtaRuntimePerm(ZI)Z
    .registers 4
    .param p1, "isUpdated"    # Z
    .param p2, "targetSdkVersion"    # I

    .line 284
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist needShowMtkPermDialog(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Z
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "uid"    # I
    .param p3, "pkgName"    # Ljava/lang/String;
    .param p4, "exceptionMsg"    # Ljava/lang/String;

    .line 154
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist opAllowSystemBypassRestriction(I)Landroid/app/AppOpsManager$RestrictionBypass;
    .registers 3
    .param p1, "op"    # I

    .line 386
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist opAllowsReset(I)Z
    .registers 3
    .param p1, "op"    # I

    .line 406
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist opRestrictsRead(I)Z
    .registers 3
    .param p1, "op"    # I

    .line 416
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist opToDefaultMode(I)I
    .registers 3
    .param p1, "op"    # I

    .line 396
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist opToName(I)Ljava/lang/String;
    .registers 3
    .param p1, "op"    # I

    .line 322
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist opToPermission(I)Ljava/lang/String;
    .registers 3
    .param p1, "op"    # I

    .line 351
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist opToPublicName(I)Ljava/lang/String;
    .registers 3
    .param p1, "op"    # I

    .line 331
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist opToRestriction(I)Ljava/lang/String;
    .registers 3
    .param p1, "op"    # I

    .line 361
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist opToSwitch(I)I
    .registers 3
    .param p1, "op"    # I

    .line 312
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist permissionToOp(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p1, "permission"    # Ljava/lang/String;

    .line 430
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist permissionToOpCode(Ljava/lang/String;)I
    .registers 3
    .param p1, "permission"    # Ljava/lang/String;

    .line 373
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist printCtaInfor(IILcom/mediatek/cta/CtaManager$KeywordType;Ljava/lang/String;Lcom/mediatek/cta/CtaManager$ActionType;Ljava/lang/String;)V
    .registers 7
    .param p1, "callingPid"    # I
    .param p2, "callingUid"    # I
    .param p3, "keyWordType"    # Lcom/mediatek/cta/CtaManager$KeywordType;
    .param p4, "functionName"    # Ljava/lang/String;
    .param p5, "actionType"    # Lcom/mediatek/cta/CtaManager$ActionType;
    .param p6, "parameter"    # Ljava/lang/String;

    .line 551
    return-void
.end method

.method public blacklist printCtaInfor(ILcom/mediatek/cta/CtaManager$KeywordType;Ljava/lang/String;Lcom/mediatek/cta/CtaManager$ActionType;Ljava/lang/String;)V
    .registers 6
    .param p1, "appUid"    # I
    .param p2, "keyWordType"    # Lcom/mediatek/cta/CtaManager$KeywordType;
    .param p3, "functionName"    # Ljava/lang/String;
    .param p4, "actionType"    # Lcom/mediatek/cta/CtaManager$ActionType;
    .param p5, "parameter"    # Ljava/lang/String;

    .line 565
    return-void
.end method

.method public blacklist printCtaInfor(Landroid/content/Context;Lcom/mediatek/cta/CtaManager$KeywordType;Ljava/lang/String;Lcom/mediatek/cta/CtaManager$ActionType;Ljava/lang/String;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "keyWordType"    # Lcom/mediatek/cta/CtaManager$KeywordType;
    .param p3, "functionName"    # Ljava/lang/String;
    .param p4, "actionType"    # Lcom/mediatek/cta/CtaManager$ActionType;
    .param p5, "parameter"    # Ljava/lang/String;

    .line 500
    return-void
.end method

.method public blacklist queryAutoBootRecords(Landroid/content/Context;I)Ljava/util/Map;
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 524
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist reportPermRequestUsage(Ljava/lang/String;I)V
    .registers 3
    .param p1, "permName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 73
    return-void
.end method

.method public blacklist setCtaSupported(Z)V
    .registers 2
    .param p1, "enable"    # Z

    .line 188
    return-void
.end method

.method public blacklist shouldForceCollectNoteForOp(I)Z
    .registers 3
    .param p1, "op"    # I

    .line 573
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist showPermErrorDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "processName"    # Ljava/lang/String;
    .param p3, "pkgName"    # Ljava/lang/String;

    .line 142
    return-void
.end method

.method public blacklist shutdown()V
    .registers 1

    .line 79
    return-void
.end method

.method public blacklist strDebugOpToOp(Ljava/lang/String;)I
    .registers 3
    .param p1, "op"    # Ljava/lang/String;

    .line 341
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist strOpToOp(Ljava/lang/String;)I
    .registers 3
    .param p1, "op"    # Ljava/lang/String;

    .line 440
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist systemReady()V
    .registers 1

    .line 85
    return-void
.end method
