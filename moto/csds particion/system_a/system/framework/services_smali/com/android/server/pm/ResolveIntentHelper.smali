.class final Lcom/android/server/pm/ResolveIntentHelper;
.super Ljava/lang/Object;
.source "ResolveIntentHelper.java"


# instance fields
.field private final mContext:Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mInstantAppInstallerActivitySupplier:Ljava/util/function/Supplier;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Landroid/content/pm/ActivityInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mPlatformCompat:Lcom/android/server/compat/PlatformCompat;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mPreferredActivityHelper:Lcom/android/server/pm/PreferredActivityHelper;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mResolveInfoSupplier:Ljava/util/function/Supplier;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mUserManager:Lcom/android/server/pm/UserManagerService;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mUserNeedsBadging:Lcom/android/server/pm/UserNeedsBadgingCache;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/server/pm/PreferredActivityHelper;Lcom/android/server/compat/PlatformCompat;Lcom/android/server/pm/UserManagerService;Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;Lcom/android/server/pm/UserNeedsBadgingCache;Ljava/util/function/Supplier;Ljava/util/function/Supplier;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "preferredActivityHelper"    # Lcom/android/server/pm/PreferredActivityHelper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "platformCompat"    # Lcom/android/server/compat/PlatformCompat;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "userManager"    # Lcom/android/server/pm/UserManagerService;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "domainVerificationManager"    # Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6, "userNeedsBadgingCache"    # Lcom/android/server/pm/UserNeedsBadgingCache;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p7    # Ljava/util/function/Supplier;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p8    # Ljava/util/function/Supplier;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/server/pm/PreferredActivityHelper;",
            "Lcom/android/server/compat/PlatformCompat;",
            "Lcom/android/server/pm/UserManagerService;",
            "Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;",
            "Lcom/android/server/pm/UserNeedsBadgingCache;",
            "Ljava/util/function/Supplier<",
            "Landroid/content/pm/ResolveInfo;",
            ">;",
            "Ljava/util/function/Supplier<",
            "Landroid/content/pm/ActivityInfo;",
            ">;)V"
        }
    .end annotation

    .line 92
    .local p7, "resolveInfoSupplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Landroid/content/pm/ResolveInfo;>;"
    .local p8, "instantAppInstallerActivitySupplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Landroid/content/pm/ActivityInfo;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    iput-object p1, p0, Lcom/android/server/pm/ResolveIntentHelper;->mContext:Landroid/content/Context;

    .line 94
    iput-object p2, p0, Lcom/android/server/pm/ResolveIntentHelper;->mPreferredActivityHelper:Lcom/android/server/pm/PreferredActivityHelper;

    .line 95
    iput-object p3, p0, Lcom/android/server/pm/ResolveIntentHelper;->mPlatformCompat:Lcom/android/server/compat/PlatformCompat;

    .line 96
    iput-object p4, p0, Lcom/android/server/pm/ResolveIntentHelper;->mUserManager:Lcom/android/server/pm/UserManagerService;

    .line 97
    iput-object p5, p0, Lcom/android/server/pm/ResolveIntentHelper;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    .line 98
    iput-object p6, p0, Lcom/android/server/pm/ResolveIntentHelper;->mUserNeedsBadging:Lcom/android/server/pm/UserNeedsBadgingCache;

    .line 99
    iput-object p7, p0, Lcom/android/server/pm/ResolveIntentHelper;->mResolveInfoSupplier:Ljava/util/function/Supplier;

    .line 100
    iput-object p8, p0, Lcom/android/server/pm/ResolveIntentHelper;->mInstantAppInstallerActivitySupplier:Ljava/util/function/Supplier;

    .line 101
    return-void
.end method

.method private allHavePackage(Ljava/util/List;Ljava/lang/String;)Z
    .registers 9
    .param p2, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 253
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-static {p1}, Lcom/android/internal/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 254
    return v1

    .line 256
    :cond_8
    const/4 v0, 0x0

    .local v0, "i":I
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    .local v2, "n":I
    :goto_d
    if-ge v0, v2, :cond_2a

    .line 257
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 258
    .local v3, "ri":Landroid/content/pm/ResolveInfo;
    if-eqz v3, :cond_1a

    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    goto :goto_1b

    :cond_1a
    const/4 v4, 0x0

    .line 259
    .local v4, "ai":Landroid/content/pm/ActivityInfo;
    :goto_1b
    if-eqz v4, :cond_25

    iget-object v5, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_26

    :cond_25
    goto :goto_29

    .line 256
    .end local v3    # "ri":Landroid/content/pm/ResolveInfo;
    .end local v4    # "ai":Landroid/content/pm/ActivityInfo;
    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 260
    .restart local v3    # "ri":Landroid/content/pm/ResolveInfo;
    .restart local v4    # "ai":Landroid/content/pm/ActivityInfo;
    :goto_29
    return v1

    .line 256
    .end local v3    # "ri":Landroid/content/pm/ResolveInfo;
    .end local v4    # "ai":Landroid/content/pm/ActivityInfo;
    :cond_2a
    nop

    .line 263
    .end local v0    # "i":I
    .end local v2    # "n":I
    const/4 v0, 0x1

    return v0
.end method

.method private applyPostContentProviderResolutionFilter(Lcom/android/server/pm/Computer;Ljava/util/List;Ljava/lang/String;II)Ljava/util/List;
    .registers 24
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "instantAppPkgName"    # Ljava/lang/String;
    .param p4, "userId"    # I
    .param p5, "callingUid"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 541
    .local p2, "resolveInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .local v3, "i":I
    :goto_c
    if-ltz v3, :cond_d5

    .line 542
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 544
    .local v4, "info":Landroid/content/pm/ResolveInfo;
    if-nez v2, :cond_2d

    .line 545
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    iget-object v5, v5, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-interface {v0, v5, v6}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;I)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v5

    .line 547
    .local v5, "resolvedSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    move/from16 v6, p4

    move/from16 v7, p5

    invoke-interface {v0, v5, v7, v6}, Lcom/android/server/pm/Computer;->shouldFilterApplication(Lcom/android/server/pm/pkg/PackageStateInternal;II)Z

    move-result v8

    if-nez v8, :cond_31

    .line 548
    move-object/from16 v8, p0

    goto/16 :goto_cf

    .line 544
    .end local v5    # "resolvedSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    :cond_2d
    move/from16 v6, p4

    move/from16 v7, p5

    .line 552
    :cond_31
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    iget-object v5, v5, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v5}, Landroid/content/pm/ApplicationInfo;->isInstantApp()Z

    move-result v5

    .line 554
    .local v5, "isEphemeralApp":Z
    if-eqz v5, :cond_be

    iget-object v8, v4, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    iget-object v8, v8, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_be

    .line 555
    iget-object v8, v4, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    iget-object v8, v8, Landroid/content/pm/ProviderInfo;->splitName:Ljava/lang/String;

    if-eqz v8, :cond_bb

    iget-object v8, v4, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    iget-object v8, v8, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v8, v8, Landroid/content/pm/ApplicationInfo;->splitNames:[Ljava/lang/String;

    iget-object v9, v4, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    iget-object v9, v9, Landroid/content/pm/ProviderInfo;->splitName:Ljava/lang/String;

    .line 556
    invoke-static {v8, v9}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_b8

    .line 558
    move-object/from16 v8, p0

    iget-object v9, v8, Lcom/android/server/pm/ResolveIntentHelper;->mInstantAppInstallerActivitySupplier:Ljava/util/function/Supplier;

    invoke-interface {v9}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v9

    const-string v10, "PackageManager"

    if-nez v9, :cond_74

    .line 559
    sget-boolean v9, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTANT:Z

    if-eqz v9, :cond_70

    .line 560
    const-string v9, "No installer - not adding it to the ResolveInfo list"

    invoke-static {v10, v9}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 562
    :cond_70
    invoke-interface {v1, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 563
    goto :goto_cf

    .line 567
    :cond_74
    sget-boolean v9, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTANT:Z

    if-eqz v9, :cond_7d

    .line 568
    const-string v9, "Adding ephemeral installer to the ResolveInfo list"

    invoke-static {v10, v9}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 570
    :cond_7d
    new-instance v9, Landroid/content/pm/ResolveInfo;

    .line 571
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/Computer;->getInstantAppInstallerInfo()Landroid/content/pm/ResolveInfo;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/content/pm/ResolveInfo;-><init>(Landroid/content/pm/ResolveInfo;)V

    .line 572
    .local v9, "installerInfo":Landroid/content/pm/ResolveInfo;
    new-instance v15, Landroid/content/pm/AuxiliaryResolveInfo;

    iget-object v10, v4, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    iget-object v12, v10, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    iget-object v10, v4, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    iget-object v10, v10, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-wide v13, v10, Landroid/content/pm/ApplicationInfo;->longVersionCode:J

    iget-object v10, v4, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    iget-object v11, v10, Landroid/content/pm/ProviderInfo;->splitName:Ljava/lang/String;

    const/16 v16, 0x0

    move-object v10, v15

    move-object/from16 v17, v11

    move-object/from16 v11, v16

    move-object v0, v15

    move-object/from16 v15, v17

    invoke-direct/range {v10 .. v15}, Landroid/content/pm/AuxiliaryResolveInfo;-><init>(Landroid/content/ComponentName;Ljava/lang/String;JLjava/lang/String;)V

    iput-object v0, v9, Landroid/content/pm/ResolveInfo;->auxiliaryInfo:Landroid/content/pm/AuxiliaryResolveInfo;

    .line 578
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    iput-object v0, v9, Landroid/content/pm/ResolveInfo;->filter:Landroid/content/IntentFilter;

    .line 580
    invoke-virtual {v4}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ComponentInfo;->packageName:Ljava/lang/String;

    iput-object v0, v9, Landroid/content/pm/ResolveInfo;->resolvePackageName:Ljava/lang/String;

    .line 581
    invoke-interface {v1, v3, v9}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 582
    .end local v9    # "installerInfo":Landroid/content/pm/ResolveInfo;
    goto :goto_cf

    .line 556
    :cond_b8
    move-object/from16 v8, p0

    goto :goto_cf

    .line 555
    :cond_bb
    move-object/from16 v8, p0

    goto :goto_cf

    .line 554
    :cond_be
    move-object/from16 v8, p0

    .line 586
    if-nez v5, :cond_cc

    iget-object v0, v4, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    iget v0, v0, Landroid/content/pm/ProviderInfo;->flags:I

    const/high16 v9, 0x100000

    and-int/2addr v0, v9

    if-eqz v0, :cond_cc

    .line 588
    goto :goto_cf

    .line 590
    :cond_cc
    invoke-interface {v1, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 541
    .end local v4    # "info":Landroid/content/pm/ResolveInfo;
    .end local v5    # "isEphemeralApp":Z
    :goto_cf
    add-int/lit8 v3, v3, -0x1

    move-object/from16 v0, p1

    goto/16 :goto_c

    :cond_d5
    move-object/from16 v8, p0

    move/from16 v6, p4

    move/from16 v7, p5

    .line 592
    .end local v3    # "i":I
    return-object v1
.end method

.method private chooseBestActivity(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JJLjava/util/List;IZ)Landroid/content/pm/ResolveInfo;
    .registers 31
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "resolvedType"    # Ljava/lang/String;
    .param p4, "flags"    # J
    .param p6, "privateResolveFlags"    # J
    .param p9, "userId"    # I
    .param p10, "queryMayBeFiltered"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "Landroid/content/Intent;",
            "Ljava/lang/String;",
            "JJ",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;IZ)",
            "Landroid/content/pm/ResolveInfo;"
        }
    .end annotation

    .line 157
    .local p8, "query":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    move-object/from16 v0, p0

    move-object/from16 v13, p8

    move/from16 v14, p9

    if-eqz v13, :cond_1bb

    .line 158
    invoke-interface/range {p8 .. p8}, Ljava/util/List;->size()I

    move-result v12

    .line 159
    .local v12, "n":I
    const/4 v11, 0x0

    const/4 v10, 0x1

    if-ne v12, v10, :cond_17

    .line 160
    invoke-interface {v13, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ResolveInfo;

    return-object v1

    .line 161
    :cond_17
    if-le v12, v10, :cond_1b7

    .line 162
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getFlags()I

    move-result v1

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_23

    move v1, v10

    goto :goto_24

    :cond_23
    move v1, v11

    :goto_24
    move/from16 v16, v1

    .line 165
    .local v16, "debug":Z
    invoke-interface {v13, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/content/pm/ResolveInfo;

    .line 166
    .local v9, "r0":Landroid/content/pm/ResolveInfo;
    invoke-interface {v13, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/content/pm/ResolveInfo;

    .line 167
    .local v8, "r1":Landroid/content/pm/ResolveInfo;
    sget-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_INTENT_MATCHING:Z

    if-nez v1, :cond_3a

    if-eqz v16, :cond_6d

    .line 168
    :cond_3a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v9, Landroid/content/pm/ResolveInfo;->priority:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " vs "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v8, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v8, Landroid/content/pm/ResolveInfo;->priority:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PackageManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    :cond_6d
    iget v1, v9, Landroid/content/pm/ResolveInfo;->priority:I

    iget v2, v8, Landroid/content/pm/ResolveInfo;->priority:I

    if-ne v1, v2, :cond_1a8

    iget v1, v9, Landroid/content/pm/ResolveInfo;->preferredOrder:I

    iget v2, v8, Landroid/content/pm/ResolveInfo;->preferredOrder:I

    if-ne v1, v2, :cond_1a8

    iget-boolean v1, v9, Landroid/content/pm/ResolveInfo;->isDefault:Z

    iget-boolean v2, v8, Landroid/content/pm/ResolveInfo;->isDefault:Z

    if-eq v1, v2, :cond_89

    move-object/from16 v19, v8

    move-object/from16 v17, v9

    move v4, v11

    move v15, v12

    move-object/from16 v11, p1

    goto/16 :goto_1b0

    .line 180
    :cond_89
    iget-object v1, v0, Lcom/android/server/pm/ResolveIntentHelper;->mPreferredActivityHelper:Lcom/android/server/pm/PreferredActivityHelper;

    const/16 v17, 0x1

    const/16 v18, 0x0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-wide/from16 v5, p4

    move-object/from16 v7, p8

    move-object/from16 v19, v8

    .end local v8    # "r1":Landroid/content/pm/ResolveInfo;
    .local v19, "r1":Landroid/content/pm/ResolveInfo;
    move/from16 v8, v17

    move-object/from16 v17, v9

    .end local v9    # "r0":Landroid/content/pm/ResolveInfo;
    .local v17, "r0":Landroid/content/pm/ResolveInfo;
    move/from16 v9, v18

    move/from16 v10, v16

    move/from16 v11, p9

    move v15, v12

    .end local v12    # "n":I
    .local v15, "n":I
    move/from16 v12, p10

    invoke-virtual/range {v1 .. v12}, Lcom/android/server/pm/PreferredActivityHelper;->findPreferredActivityNotLocked(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JLjava/util/List;ZZZIZ)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    .line 183
    .local v1, "ri":Landroid/content/pm/ResolveInfo;
    if-eqz v1, :cond_af

    .line 184
    return-object v1

    .line 186
    :cond_af
    const/4 v2, 0x0

    .line 187
    .local v2, "browserCount":I
    const/4 v3, 0x0

    move v7, v3

    .local v7, "i":I
    :goto_b2
    if-ge v7, v15, :cond_f2

    .line 188
    invoke-interface {v13, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Landroid/content/pm/ResolveInfo;

    .line 189
    .end local v1    # "ri":Landroid/content/pm/ResolveInfo;
    .local v8, "ri":Landroid/content/pm/ResolveInfo;
    iget-boolean v1, v8, Landroid/content/pm/ResolveInfo;->handleAllWebDataURI:Z

    if-eqz v1, :cond_c3

    .line 190
    add-int/lit8 v2, v2, 0x1

    move v9, v2

    goto :goto_c4

    .line 189
    :cond_c3
    move v9, v2

    .line 193
    .end local v2    # "browserCount":I
    .local v9, "browserCount":I
    :goto_c4
    iget-object v1, v8, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v1}, Landroid/content/pm/ApplicationInfo;->isInstantApp()Z

    move-result v1

    if-eqz v1, :cond_eb

    .line 194
    iget-object v1, v8, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v10, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 195
    .local v10, "packageName":Ljava/lang/String;
    nop

    .line 196
    move-object/from16 v11, p1

    invoke-interface {v11, v10}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v12

    .line 197
    .local v12, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-eqz v12, :cond_ed

    iget-object v1, v0, Lcom/android/server/pm/ResolveIntentHelper;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    move-object v2, v12

    move-object/from16 v3, p2

    move-wide/from16 v4, p4

    move/from16 v6, p9

    invoke-static/range {v1 .. v6}, Lcom/android/server/pm/PackageManagerServiceUtils;->hasAnyDomainApproval(Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;Lcom/android/server/pm/pkg/PackageStateInternal;Landroid/content/Intent;JI)Z

    move-result v1

    if-eqz v1, :cond_ed

    .line 199
    return-object v8

    .line 193
    .end local v10    # "packageName":Ljava/lang/String;
    .end local v12    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    :cond_eb
    move-object/from16 v11, p1

    .line 187
    :cond_ed
    add-int/lit8 v7, v7, 0x1

    move-object v1, v8

    move v2, v9

    goto :goto_b2

    .end local v8    # "ri":Landroid/content/pm/ResolveInfo;
    .end local v9    # "browserCount":I
    .restart local v1    # "ri":Landroid/content/pm/ResolveInfo;
    .restart local v2    # "browserCount":I
    :cond_f2
    move-object/from16 v11, p1

    .line 203
    .end local v7    # "i":I
    const-wide/16 v3, 0x2

    and-long v3, p6, v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_100

    .line 205
    const/4 v3, 0x0

    return-object v3

    .line 207
    :cond_100
    new-instance v3, Landroid/content/pm/ResolveInfo;

    iget-object v4, v0, Lcom/android/server/pm/ResolveIntentHelper;->mResolveInfoSupplier:Ljava/util/function/Supplier;

    invoke-interface {v4}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    invoke-direct {v3, v4}, Landroid/content/pm/ResolveInfo;-><init>(Landroid/content/pm/ResolveInfo;)V

    move-object v1, v3

    .line 210
    if-ne v2, v15, :cond_112

    const/4 v3, 0x1

    goto :goto_113

    :cond_112
    const/4 v3, 0x0

    :goto_113
    iput-boolean v3, v1, Landroid/content/pm/ResolveInfo;->handleAllWebDataURI:Z

    .line 211
    new-instance v3, Landroid/content/pm/ActivityInfo;

    iget-object v4, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-direct {v3, v4}, Landroid/content/pm/ActivityInfo;-><init>(Landroid/content/pm/ActivityInfo;)V

    iput-object v3, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 212
    iget-object v3, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/android/internal/app/ResolverActivity;->getLabelRes(Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Landroid/content/pm/ActivityInfo;->labelRes:I

    .line 213
    iget-object v3, v1, Landroid/content/pm/ResolveInfo;->userHandle:Landroid/os/UserHandle;

    if-nez v3, :cond_134

    invoke-static/range {p9 .. p9}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v3

    iput-object v3, v1, Landroid/content/pm/ResolveInfo;->userHandle:Landroid/os/UserHandle;

    .line 221
    :cond_134
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v3

    .line 222
    .local v3, "intentPackage":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_16b

    invoke-direct {v0, v13, v3}, Lcom/android/server/pm/ResolveIntentHelper;->allHavePackage(Ljava/util/List;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_16b

    .line 223
    const/4 v4, 0x0

    invoke-interface {v13, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    iget-object v4, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 224
    .local v4, "appi":Landroid/content/pm/ApplicationInfo;
    iput-object v3, v1, Landroid/content/pm/ResolveInfo;->resolvePackageName:Ljava/lang/String;

    .line 225
    iget-object v5, v0, Lcom/android/server/pm/ResolveIntentHelper;->mUserNeedsBadging:Lcom/android/server/pm/UserNeedsBadgingCache;

    invoke-virtual {v5, v14}, Lcom/android/server/pm/UserNeedsBadgingCache;->get(I)Z

    move-result v5

    if-eqz v5, :cond_15d

    .line 226
    const/4 v5, 0x1

    iput-boolean v5, v1, Landroid/content/pm/ResolveInfo;->noResourceId:Z

    goto :goto_162

    .line 228
    :cond_15d
    const/4 v5, 0x1

    iget v6, v4, Landroid/content/pm/ApplicationInfo;->icon:I

    iput v6, v1, Landroid/content/pm/ResolveInfo;->icon:I

    .line 230
    :goto_162
    iget v6, v4, Landroid/content/pm/ApplicationInfo;->icon:I

    iput v6, v1, Landroid/content/pm/ResolveInfo;->iconResourceId:I

    .line 231
    iget v6, v4, Landroid/content/pm/ApplicationInfo;->labelRes:I

    iput v6, v1, Landroid/content/pm/ResolveInfo;->labelRes:I

    goto :goto_16c

    .line 222
    .end local v4    # "appi":Landroid/content/pm/ApplicationInfo;
    :cond_16b
    const/4 v5, 0x1

    .line 233
    :goto_16c
    iget-object v4, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    new-instance v6, Landroid/content/pm/ApplicationInfo;

    iget-object v7, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-direct {v6, v7}, Landroid/content/pm/ApplicationInfo;-><init>(Landroid/content/pm/ApplicationInfo;)V

    iput-object v6, v4, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 235
    if-eqz v14, :cond_18f

    .line 236
    iget-object v4, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v6, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 237
    invoke-static {v6}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v6

    .line 236
    invoke-static {v14, v6}, Landroid/os/UserHandle;->getUid(II)I

    move-result v6

    iput v6, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 240
    :cond_18f
    iget-object v4, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;

    if-nez v4, :cond_19e

    iget-object v4, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    iput-object v6, v4, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;

    .line 241
    :cond_19e
    iget-object v4, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;

    const-string v6, "android.dock_home"

    invoke-virtual {v4, v6, v5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 242
    return-object v1

    .line 173
    .end local v1    # "ri":Landroid/content/pm/ResolveInfo;
    .end local v2    # "browserCount":I
    .end local v3    # "intentPackage":Ljava/lang/String;
    .end local v15    # "n":I
    .end local v17    # "r0":Landroid/content/pm/ResolveInfo;
    .end local v19    # "r1":Landroid/content/pm/ResolveInfo;
    .local v8, "r1":Landroid/content/pm/ResolveInfo;
    .local v9, "r0":Landroid/content/pm/ResolveInfo;
    .local v12, "n":I
    :cond_1a8
    move-object/from16 v19, v8

    move-object/from16 v17, v9

    move v4, v11

    move v15, v12

    move-object/from16 v11, p1

    .line 176
    .end local v8    # "r1":Landroid/content/pm/ResolveInfo;
    .end local v9    # "r0":Landroid/content/pm/ResolveInfo;
    .end local v12    # "n":I
    .restart local v15    # "n":I
    .restart local v17    # "r0":Landroid/content/pm/ResolveInfo;
    .restart local v19    # "r1":Landroid/content/pm/ResolveInfo;
    :goto_1b0
    invoke-interface {v13, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ResolveInfo;

    return-object v1

    .line 161
    .end local v15    # "n":I
    .end local v16    # "debug":Z
    .end local v17    # "r0":Landroid/content/pm/ResolveInfo;
    .end local v19    # "r1":Landroid/content/pm/ResolveInfo;
    .restart local v12    # "n":I
    :cond_1b7
    move-object/from16 v11, p1

    move v15, v12

    .end local v12    # "n":I
    .restart local v15    # "n":I
    goto :goto_1bd

    .line 157
    .end local v15    # "n":I
    :cond_1bb
    move-object/from16 v11, p1

    .line 245
    :goto_1bd
    const/4 v1, 0x0

    return-object v1
.end method


# virtual methods
.method public getLaunchIntentSenderForPackage(Lcom/android/server/pm/Computer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/content/IntentSender;
    .registers 30
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "callingPackage"    # Ljava/lang/String;
    .param p4, "featureId"    # Ljava/lang/String;
    .param p5, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 269
    move-object/from16 v0, p2

    move-object/from16 v13, p3

    invoke-static/range {p2 .. p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v14

    .line 271
    .local v14, "callingUid":I
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v15

    .line 272
    .local v15, "callingPid":I
    const/4 v5, 0x0

    const-string v6, "get launch intent sender for package"

    const/4 v4, 0x0

    move-object/from16 v1, p1

    move v2, v14

    move/from16 v3, p5

    invoke-interface/range {v1 .. v6}, Lcom/android/server/pm/Computer;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 274
    const-wide/16 v1, 0x0

    move-object/from16 v12, p1

    move/from16 v11, p5

    invoke-interface {v12, v13, v1, v2, v11}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v10

    .line 275
    .local v10, "packageUid":I
    invoke-static {v14, v10}, Landroid/os/UserHandle;->isSameApp(II)Z

    move-result v1

    if-eqz v1, :cond_107

    .line 282
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v9, v1

    .line 283
    .local v9, "intentToResolve":Landroid/content/Intent;
    const-string v8, "android.intent.category.INFO"

    invoke-virtual {v9, v8}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 284
    invoke-virtual {v9, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 285
    move-object/from16 v6, p0

    iget-object v1, v6, Lcom/android/server/pm/ResolveIntentHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    .line 286
    .local v7, "contentResolver":Landroid/content/ContentResolver;
    invoke-virtual {v9, v7}, Landroid/content/Intent;->resolveTypeIfNeeded(Landroid/content/ContentResolver;)Ljava/lang/String;

    move-result-object v16

    .line 287
    .local v16, "resolvedType":Ljava/lang/String;
    const/16 v17, 0x1

    const/16 v18, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v19, 0x0

    move-object/from16 v1, p1

    move-object v2, v9

    move-object/from16 v3, v16

    move-object/from16 v21, v7

    .end local v7    # "contentResolver":Landroid/content/ContentResolver;
    .local v21, "contentResolver":Landroid/content/ContentResolver;
    move-wide/from16 v6, v19

    move-object/from16 v22, v8

    move v8, v14

    move-object/from16 v23, v9

    .end local v9    # "intentToResolve":Landroid/content/Intent;
    .local v23, "intentToResolve":Landroid/content/Intent;
    move v9, v15

    move/from16 v19, v10

    .end local v10    # "packageUid":I
    .local v19, "packageUid":I
    move/from16 v10, p5

    move/from16 v11, v17

    move/from16 v12, v18

    invoke-interface/range {v1 .. v12}, Lcom/android/server/pm/Computer;->queryIntentActivitiesInternal(Landroid/content/Intent;Ljava/lang/String;JJIIIZZ)Ljava/util/List;

    move-result-object v17

    .line 290
    .local v17, "ris":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v17, :cond_72

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v1

    if-gtz v1, :cond_73

    :cond_72
    goto :goto_78

    :cond_73
    move-object/from16 v12, v17

    move-object/from16 v0, v23

    goto :goto_a9

    .line 291
    :goto_78
    move-object/from16 v1, v22

    move-object/from16 v12, v23

    .end local v23    # "intentToResolve":Landroid/content/Intent;
    .local v12, "intentToResolve":Landroid/content/Intent;
    invoke-virtual {v12, v1}, Landroid/content/Intent;->removeCategory(Ljava/lang/String;)V

    .line 292
    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v12, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 293
    invoke-virtual {v12, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 294
    move-object/from16 v11, v21

    .end local v21    # "contentResolver":Landroid/content/ContentResolver;
    .local v11, "contentResolver":Landroid/content/ContentResolver;
    invoke-virtual {v12, v11}, Landroid/content/Intent;->resolveTypeIfNeeded(Landroid/content/ContentResolver;)Ljava/lang/String;

    move-result-object v16

    .line 295
    const/16 v18, 0x1

    const/16 v20, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    move-object/from16 v1, p1

    move-object v2, v12

    move-object/from16 v3, v16

    move v8, v14

    move v9, v15

    move/from16 v10, p5

    .end local v11    # "contentResolver":Landroid/content/ContentResolver;
    .restart local v21    # "contentResolver":Landroid/content/ContentResolver;
    move/from16 v11, v18

    move-object v0, v12

    .end local v12    # "intentToResolve":Landroid/content/Intent;
    .local v0, "intentToResolve":Landroid/content/Intent;
    move/from16 v12, v20

    invoke-interface/range {v1 .. v12}, Lcom/android/server/pm/Computer;->queryIntentActivitiesInternal(Landroid/content/Intent;Ljava/lang/String;JJIIIZZ)Ljava/util/List;

    move-result-object v17

    move-object/from16 v12, v17

    .line 300
    .end local v17    # "ris":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .local v12, "ris":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :goto_a9
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    move-object v11, v1

    .line 301
    .local v11, "intent":Landroid/content/Intent;
    const/high16 v1, 0x10000000

    invoke-virtual {v11, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 305
    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v12, :cond_d8

    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_d8

    .line 309
    invoke-virtual {v11, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 310
    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 311
    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    iget-object v4, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 310
    invoke-virtual {v11, v3, v4}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 313
    :cond_d8
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v3

    const/4 v4, 0x1

    new-array v8, v4, [Landroid/content/Intent;

    aput-object v11, v8, v2

    .line 317
    if-eqz v16, :cond_e7

    new-array v1, v4, [Ljava/lang/String;

    aput-object v16, v1, v2

    :cond_e7
    move-object v9, v1

    .line 313
    const/4 v2, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/high16 v10, 0x4000000

    const/16 v17, 0x0

    move-object v1, v3

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v18, v11

    .end local v11    # "intent":Landroid/content/Intent;
    .local v18, "intent":Landroid/content/Intent;
    move-object/from16 v11, v17

    move-object/from16 v17, v12

    .end local v12    # "ris":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .restart local v17    # "ris":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    move/from16 v12, p5

    invoke-interface/range {v1 .. v12}, Landroid/app/IActivityManager;->getIntentSenderWithFeature(ILjava/lang/String;Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;I[Landroid/content/Intent;[Ljava/lang/String;ILandroid/os/Bundle;I)Landroid/content/IIntentSender;

    move-result-object v1

    .line 319
    .local v1, "target":Landroid/content/IIntentSender;
    new-instance v2, Landroid/content/IntentSender;

    invoke-direct {v2, v1}, Landroid/content/IntentSender;-><init>(Landroid/content/IIntentSender;)V

    return-object v2

    .line 276
    .end local v0    # "intentToResolve":Landroid/content/Intent;
    .end local v1    # "target":Landroid/content/IIntentSender;
    .end local v16    # "resolvedType":Ljava/lang/String;
    .end local v17    # "ris":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v18    # "intent":Landroid/content/Intent;
    .end local v19    # "packageUid":I
    .end local v21    # "contentResolver":Landroid/content/ContentResolver;
    .restart local v10    # "packageUid":I
    :cond_107
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLaunchIntentSenderForPackage() from calling uid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " does not own package: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public queryIntentActivityOptionsInternal(Lcom/android/server/pm/Computer;Landroid/content/ComponentName;[Landroid/content/Intent;[Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;JI)Ljava/util/List;
    .registers 48
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
    .param p2, "caller"    # Landroid/content/ComponentName;
    .param p3, "specifics"    # [Landroid/content/Intent;
    .param p4, "specificTypes"    # [Ljava/lang/String;
    .param p5, "intent"    # Landroid/content/Intent;
    .param p6, "resolvedType"    # Ljava/lang/String;
    .param p7, "flags"    # J
    .param p9, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "Landroid/content/ComponentName;",
            "[",
            "Landroid/content/Intent;",
            "[",
            "Ljava/lang/String;",
            "Landroid/content/Intent;",
            "Ljava/lang/String;",
            "JI)",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 598
    move-object/from16 v12, p0

    move-object/from16 v13, p3

    move/from16 v14, p9

    iget-object v0, v12, Lcom/android/server/pm/ResolveIntentHelper;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v0, v14}, Lcom/android/server/pm/UserManagerService;->exists(I)Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 599
    :cond_13
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v15

    .line 600
    .local v15, "callingUid":I
    nop

    .line 602
    move-object/from16 v0, p1

    move-object/from16 v1, p5

    move/from16 v2, p9

    move-object/from16 v3, p6

    move-wide/from16 v4, p7

    invoke-interface/range {v0 .. v5}, Lcom/android/server/pm/Computer;->isImplicitImageCaptureIntentAndNotSetByDpc(Landroid/content/Intent;ILjava/lang/String;J)Z

    move-result v6

    .line 600
    const/4 v5, 0x0

    move-wide/from16 v1, p7

    move/from16 v3, p9

    move v4, v15

    invoke-interface/range {v0 .. v6}, Lcom/android/server/pm/Computer;->updateFlagsForResolve(JIIZZ)J

    move-result-wide v10

    .line 604
    .end local p7    # "flags":J
    .local v10, "flags":J
    const/4 v4, 0x0

    const-string/jumbo v5, "query intent activity options"

    const/4 v3, 0x0

    move v1, v15

    move/from16 v2, p9

    invoke-interface/range {v0 .. v5}, Lcom/android/server/pm/Computer;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 606
    invoke-virtual/range {p5 .. p5}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v9

    .line 608
    .local v9, "resultsAction":Ljava/lang/String;
    const-wide/16 v16, 0x40

    or-long v3, v10, v16

    move-object/from16 v1, p5

    move-object/from16 v2, p6

    move/from16 v5, p9

    invoke-interface/range {v0 .. v5}, Lcom/android/server/pm/Computer;->queryIntentActivitiesInternal(Landroid/content/Intent;Ljava/lang/String;JI)Ljava/util/List;

    move-result-object v8

    .line 611
    .local v8, "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INTENT_MATCHING:Z

    const-string v6, ": "

    const-string v7, "PackageManager"

    if-eqz v0, :cond_72

    .line 612
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Query "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, p5

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_74

    .line 611
    :cond_72
    move-object/from16 v4, p5

    .line 615
    :goto_74
    const/4 v0, 0x0

    .line 626
    .local v0, "specificsPos":I
    const-string v5, "Removing duplicate item from "

    if-eqz v13, :cond_259

    .line 627
    const/4 v1, 0x0

    move v2, v0

    .end local v0    # "specificsPos":I
    .local v1, "i":I
    .local v2, "specificsPos":I
    :goto_7b
    array-length v0, v13

    if-ge v1, v0, :cond_24d

    .line 628
    aget-object v0, v13, v1

    .line 629
    .local v0, "sintent":Landroid/content/Intent;
    if-nez v0, :cond_95

    .line 630
    move/from16 v27, v1

    move/from16 v28, v2

    move-object/from16 v30, v5

    move-object/from16 v31, v6

    move-object/from16 v32, v7

    move-object/from16 p7, v8

    move-object/from16 v34, v9

    move-wide v2, v10

    move-object/from16 v1, p1

    goto/16 :goto_152

    .line 633
    :cond_95
    sget-boolean v18, Lcom/android/server/pm/PackageManagerService;->DEBUG_INTENT_MATCHING:Z

    const-string v13, "Specific #"

    if-eqz v18, :cond_b3

    .line 634
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    :cond_b3
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    .line 638
    .local v3, "action":Ljava/lang/String;
    if-eqz v9, :cond_c0

    invoke-virtual {v9, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_c0

    .line 641
    const/4 v3, 0x0

    .line 644
    :cond_c0
    const/16 v18, 0x0

    .line 645
    .local v18, "ri":Landroid/content/pm/ResolveInfo;
    const/16 v19, 0x0

    .line 647
    .local v19, "ai":Landroid/content/pm/ActivityInfo;
    move-object/from16 p8, v9

    .end local v9    # "resultsAction":Ljava/lang/String;
    .local p8, "resultsAction":Ljava/lang/String;
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v9

    .line 648
    .local v9, "comp":Landroid/content/ComponentName;
    if-nez v9, :cond_12f

    .line 649
    nop

    .line 650
    if-eqz p4, :cond_d2

    aget-object v20, p4, v1

    goto :goto_d4

    :cond_d2
    const/16 v20, 0x0

    .line 652
    :goto_d4
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v21

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v22

    .line 649
    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v0

    .end local v0    # "sintent":Landroid/content/Intent;
    .local v26, "sintent":Landroid/content/Intent;
    move-object/from16 v0, p0

    move/from16 v27, v1

    .end local v1    # "i":I
    .local v27, "i":I
    move-object/from16 v1, p1

    move/from16 v28, v2

    .end local v2    # "specificsPos":I
    .local v28, "specificsPos":I
    move-object/from16 v2, v26

    move-object/from16 v29, v3

    .end local v3    # "action":Ljava/lang/String;
    .local v29, "action":Ljava/lang/String;
    move-object/from16 v3, v20

    move-object/from16 v30, v5

    move-wide v4, v10

    move-object/from16 v31, v6

    move-object/from16 v32, v7

    move-wide/from16 v6, v23

    move-object/from16 p7, v8

    .end local v8    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .local p7, "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    move/from16 v8, p9

    move-object/from16 v34, p8

    move-object/from16 v33, v9

    .end local v9    # "comp":Landroid/content/ComponentName;
    .end local p8    # "resultsAction":Ljava/lang/String;
    .local v33, "comp":Landroid/content/ComponentName;
    .local v34, "resultsAction":Ljava/lang/String;
    move/from16 v9, v25

    move-wide/from16 v35, v10

    .end local v10    # "flags":J
    .local v35, "flags":J
    move/from16 v10, v21

    move/from16 v11, v22

    invoke-virtual/range {v0 .. v11}, Lcom/android/server/pm/ResolveIntentHelper;->resolveIntentInternal(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JJIZII)Landroid/content/pm/ResolveInfo;

    move-result-object v0

    .line 653
    .end local v18    # "ri":Landroid/content/pm/ResolveInfo;
    .local v0, "ri":Landroid/content/pm/ResolveInfo;
    if-nez v0, :cond_114

    .line 654
    move-object/from16 v1, p1

    move-wide/from16 v2, v35

    goto :goto_152

    .line 656
    :cond_114
    iget-object v1, v12, Lcom/android/server/pm/ResolveIntentHelper;->mResolveInfoSupplier:Ljava/util/function/Supplier;

    invoke-interface {v1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    .line 659
    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 660
    .end local v19    # "ai":Landroid/content/pm/ActivityInfo;
    .local v1, "ai":Landroid/content/pm/ActivityInfo;
    new-instance v2, Landroid/content/ComponentName;

    iget-object v3, v1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v4, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v9, v2

    move-object/from16 v18, v0

    move-object v4, v1

    move-wide/from16 v2, v35

    move-object/from16 v1, p1

    .end local v33    # "comp":Landroid/content/ComponentName;
    .restart local v9    # "comp":Landroid/content/ComponentName;
    goto :goto_15f

    .line 663
    .end local v26    # "sintent":Landroid/content/Intent;
    .end local v27    # "i":I
    .end local v28    # "specificsPos":I
    .end local v29    # "action":Ljava/lang/String;
    .end local v34    # "resultsAction":Ljava/lang/String;
    .end local v35    # "flags":J
    .end local p7    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .local v0, "sintent":Landroid/content/Intent;
    .local v1, "i":I
    .restart local v2    # "specificsPos":I
    .restart local v3    # "action":Ljava/lang/String;
    .restart local v8    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .restart local v10    # "flags":J
    .restart local v18    # "ri":Landroid/content/pm/ResolveInfo;
    .restart local v19    # "ai":Landroid/content/pm/ActivityInfo;
    .restart local p8    # "resultsAction":Ljava/lang/String;
    :cond_12f
    move-object/from16 v34, p8

    move-object/from16 v26, v0

    move/from16 v27, v1

    move/from16 v28, v2

    move-object/from16 v29, v3

    move-object/from16 v30, v5

    move-object/from16 v31, v6

    move-object/from16 v32, v7

    move-object/from16 p7, v8

    move-object/from16 v33, v9

    move-wide/from16 v35, v10

    .end local v0    # "sintent":Landroid/content/Intent;
    .end local v1    # "i":I
    .end local v2    # "specificsPos":I
    .end local v3    # "action":Ljava/lang/String;
    .end local v8    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v9    # "comp":Landroid/content/ComponentName;
    .end local v10    # "flags":J
    .end local p8    # "resultsAction":Ljava/lang/String;
    .restart local v26    # "sintent":Landroid/content/Intent;
    .restart local v27    # "i":I
    .restart local v28    # "specificsPos":I
    .restart local v29    # "action":Ljava/lang/String;
    .restart local v33    # "comp":Landroid/content/ComponentName;
    .restart local v34    # "resultsAction":Ljava/lang/String;
    .restart local v35    # "flags":J
    .restart local p7    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    move-object/from16 v1, p1

    move-object/from16 v0, v33

    move-wide/from16 v2, v35

    .end local v33    # "comp":Landroid/content/ComponentName;
    .end local v35    # "flags":J
    .local v0, "comp":Landroid/content/ComponentName;
    .local v2, "flags":J
    invoke-interface {v1, v0, v2, v3, v14}, Lcom/android/server/pm/Computer;->getActivityInfo(Landroid/content/ComponentName;JI)Landroid/content/pm/ActivityInfo;

    move-result-object v4

    .line 664
    .end local v19    # "ai":Landroid/content/pm/ActivityInfo;
    .local v4, "ai":Landroid/content/pm/ActivityInfo;
    if-nez v4, :cond_15e

    .line 665
    nop

    .line 627
    .end local v0    # "comp":Landroid/content/ComponentName;
    .end local v4    # "ai":Landroid/content/pm/ActivityInfo;
    .end local v18    # "ri":Landroid/content/pm/ResolveInfo;
    .end local v26    # "sintent":Landroid/content/Intent;
    .end local v27    # "i":I
    .end local v28    # "specificsPos":I
    .end local v29    # "action":Ljava/lang/String;
    .end local v34    # "resultsAction":Ljava/lang/String;
    .end local p7    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .restart local v1    # "i":I
    .local v2, "specificsPos":I
    .restart local v8    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .local v9, "resultsAction":Ljava/lang/String;
    .restart local v10    # "flags":J
    :goto_152
    move-object/from16 v10, p7

    move/from16 v5, v27

    move/from16 v6, v28

    move-object/from16 v1, v30

    move-object/from16 v7, v32

    .end local v1    # "i":I
    .end local v8    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v9    # "resultsAction":Ljava/lang/String;
    .end local v10    # "flags":J
    .local v2, "flags":J
    .restart local v27    # "i":I
    .restart local v28    # "specificsPos":I
    .restart local v34    # "resultsAction":Ljava/lang/String;
    .restart local p7    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    goto/16 :goto_23c

    .line 664
    .restart local v0    # "comp":Landroid/content/ComponentName;
    .restart local v4    # "ai":Landroid/content/pm/ActivityInfo;
    .restart local v18    # "ri":Landroid/content/pm/ResolveInfo;
    .restart local v26    # "sintent":Landroid/content/Intent;
    .restart local v29    # "action":Ljava/lang/String;
    :cond_15e
    move-object v9, v0

    .line 671
    .end local v0    # "comp":Landroid/content/ComponentName;
    .local v9, "comp":Landroid/content/ComponentName;
    :goto_15f
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INTENT_MATCHING:Z

    if-eqz v0, :cond_182

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v5, v27

    .end local v27    # "i":I
    .local v5, "i":I
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v6, v31

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v7, v32

    invoke-static {v7, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_188

    .end local v5    # "i":I
    .restart local v27    # "i":I
    :cond_182
    move/from16 v5, v27

    move-object/from16 v6, v31

    move-object/from16 v7, v32

    .line 672
    .end local v27    # "i":I
    .restart local v5    # "i":I
    :goto_188
    invoke-interface/range {p7 .. p7}, Ljava/util/List;->size()I

    move-result v0

    .line 674
    .local v0, "N":I
    move/from16 v8, v28

    .local v8, "j":I
    :goto_18e
    if-ge v8, v0, :cond_221

    .line 675
    move-object/from16 v10, p7

    .end local p7    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .local v10, "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/content/pm/ResolveInfo;

    .line 676
    .local v11, "sri":Landroid/content/pm/ResolveInfo;
    iget-object v13, v11, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v13, v13, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v9}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    nop

    if-eqz v1, :cond_1bb

    iget-object v1, v11, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 678
    invoke-virtual {v9}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v13

    .line 677
    invoke-virtual {v1, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b8

    goto :goto_1bb

    :cond_1b8
    move-object/from16 v1, v29

    goto :goto_1c7

    :cond_1bb
    :goto_1bb
    move-object/from16 v1, v29

    .end local v29    # "action":Ljava/lang/String;
    .local v1, "action":Ljava/lang/String;
    if-eqz v1, :cond_20b

    iget-object v13, v11, Landroid/content/pm/ResolveInfo;->filter:Landroid/content/IntentFilter;

    .line 679
    invoke-virtual {v13, v1}, Landroid/content/IntentFilter;->matchAction(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_202

    .line 680
    :goto_1c7
    invoke-interface {v10, v8}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 681
    sget-boolean v13, Lcom/android/server/pm/PackageManagerService;->DEBUG_INTENT_MATCHING:Z

    if-eqz v13, :cond_1f1

    .line 682
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v29, v1

    move-object/from16 v1, v30

    .end local v1    # "action":Ljava/lang/String;
    .restart local v29    # "action":Ljava/lang/String;
    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v31, v6

    const-string v6, " due to specific "

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v6, v28

    .end local v28    # "specificsPos":I
    .local v6, "specificsPos":I
    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v7, v13}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1f9

    .line 681
    .end local v6    # "specificsPos":I
    .end local v29    # "action":Ljava/lang/String;
    .restart local v1    # "action":Ljava/lang/String;
    .restart local v28    # "specificsPos":I
    :cond_1f1
    move-object/from16 v29, v1

    move-object/from16 v31, v6

    move/from16 v6, v28

    move-object/from16 v1, v30

    .line 686
    .end local v1    # "action":Ljava/lang/String;
    .end local v28    # "specificsPos":I
    .restart local v6    # "specificsPos":I
    .restart local v29    # "action":Ljava/lang/String;
    :goto_1f9
    if-nez v18, :cond_1fd

    .line 687
    move-object/from16 v18, v11

    .line 689
    :cond_1fd
    add-int/lit8 v8, v8, -0x1

    .line 690
    add-int/lit8 v0, v0, -0x1

    goto :goto_213

    .line 679
    .end local v6    # "specificsPos":I
    .end local v29    # "action":Ljava/lang/String;
    .restart local v1    # "action":Ljava/lang/String;
    .restart local v28    # "specificsPos":I
    :cond_202
    move-object/from16 v29, v1

    move-object/from16 v31, v6

    move/from16 v6, v28

    move-object/from16 v1, v30

    .end local v1    # "action":Ljava/lang/String;
    .end local v28    # "specificsPos":I
    .restart local v6    # "specificsPos":I
    .restart local v29    # "action":Ljava/lang/String;
    goto :goto_213

    .line 677
    .end local v6    # "specificsPos":I
    .end local v29    # "action":Ljava/lang/String;
    .restart local v1    # "action":Ljava/lang/String;
    .restart local v28    # "specificsPos":I
    :cond_20b
    move-object/from16 v29, v1

    move-object/from16 v31, v6

    move/from16 v6, v28

    move-object/from16 v1, v30

    .line 674
    .end local v1    # "action":Ljava/lang/String;
    .end local v11    # "sri":Landroid/content/pm/ResolveInfo;
    .end local v28    # "specificsPos":I
    .restart local v6    # "specificsPos":I
    .restart local v29    # "action":Ljava/lang/String;
    :goto_213
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v30, v1

    move/from16 v28, v6

    move-object/from16 p7, v10

    move-object/from16 v6, v31

    move-object/from16 v1, p1

    goto/16 :goto_18e

    .line 695
    .end local v6    # "specificsPos":I
    .end local v10    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .restart local v28    # "specificsPos":I
    .restart local p7    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :cond_221
    move-object/from16 v10, p7

    move-object/from16 v31, v6

    move/from16 v6, v28

    move-object/from16 v1, v30

    .end local v28    # "specificsPos":I
    .end local p7    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .restart local v6    # "specificsPos":I
    .restart local v10    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-nez v18, :cond_233

    .line 696
    new-instance v11, Landroid/content/pm/ResolveInfo;

    invoke-direct {v11}, Landroid/content/pm/ResolveInfo;-><init>()V

    .line 697
    .end local v18    # "ri":Landroid/content/pm/ResolveInfo;
    .local v11, "ri":Landroid/content/pm/ResolveInfo;
    iput-object v4, v11, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    goto :goto_235

    .line 695
    .end local v11    # "ri":Landroid/content/pm/ResolveInfo;
    .restart local v18    # "ri":Landroid/content/pm/ResolveInfo;
    :cond_233
    move-object/from16 v11, v18

    .line 699
    .end local v18    # "ri":Landroid/content/pm/ResolveInfo;
    .restart local v11    # "ri":Landroid/content/pm/ResolveInfo;
    :goto_235
    invoke-interface {v10, v6, v11}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 700
    iput v5, v11, Landroid/content/pm/ResolveInfo;->specificIndex:I

    .line 701
    add-int/lit8 v6, v6, 0x1

    .line 627
    .end local v0    # "N":I
    .end local v4    # "ai":Landroid/content/pm/ActivityInfo;
    .end local v8    # "j":I
    .end local v9    # "comp":Landroid/content/ComponentName;
    .end local v11    # "ri":Landroid/content/pm/ResolveInfo;
    .end local v26    # "sintent":Landroid/content/Intent;
    .end local v29    # "action":Ljava/lang/String;
    :goto_23c
    add-int/lit8 v0, v5, 0x1

    move-object/from16 v13, p3

    move-object/from16 v4, p5

    move-object v5, v1

    move-object v8, v10

    move-object/from16 v9, v34

    move v1, v0

    move-wide v10, v2

    move v2, v6

    move-object/from16 v6, v31

    .end local v5    # "i":I
    .local v0, "i":I
    goto/16 :goto_7b

    .end local v0    # "i":I
    .end local v6    # "specificsPos":I
    .end local v34    # "resultsAction":Ljava/lang/String;
    .local v1, "i":I
    .local v2, "specificsPos":I
    .local v8, "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .local v9, "resultsAction":Ljava/lang/String;
    .local v10, "flags":J
    :cond_24d
    move v6, v2

    move-object/from16 v34, v9

    move-wide v2, v10

    move-object v10, v8

    move-object/from16 v37, v5

    move v5, v1

    move-object/from16 v1, v37

    .end local v1    # "i":I
    .end local v8    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v9    # "resultsAction":Ljava/lang/String;
    .local v2, "flags":J
    .restart local v5    # "i":I
    .restart local v6    # "specificsPos":I
    .local v10, "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .restart local v34    # "resultsAction":Ljava/lang/String;
    move v0, v6

    goto :goto_25e

    .line 626
    .end local v2    # "flags":J
    .end local v5    # "i":I
    .end local v6    # "specificsPos":I
    .end local v34    # "resultsAction":Ljava/lang/String;
    .local v0, "specificsPos":I
    .restart local v8    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .restart local v9    # "resultsAction":Ljava/lang/String;
    .local v10, "flags":J
    :cond_259
    move-object v1, v5

    move-object/from16 v34, v9

    move-wide v2, v10

    move-object v10, v8

    .line 707
    .end local v8    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v9    # "resultsAction":Ljava/lang/String;
    .restart local v2    # "flags":J
    .local v10, "results":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .restart local v34    # "resultsAction":Ljava/lang/String;
    :goto_25e
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v4

    .line 708
    .local v4, "N":I
    move v5, v0

    .restart local v5    # "i":I
    :goto_263
    add-int/lit8 v6, v4, -0x1

    if-ge v5, v6, :cond_30b

    .line 709
    invoke-interface {v10, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/ResolveInfo;

    .line 710
    .local v6, "rii":Landroid/content/pm/ResolveInfo;
    iget-object v11, v6, Landroid/content/pm/ResolveInfo;->filter:Landroid/content/IntentFilter;

    if-nez v11, :cond_272

    .line 711
    goto :goto_27b

    .line 716
    :cond_272
    iget-object v11, v6, Landroid/content/pm/ResolveInfo;->filter:Landroid/content/IntentFilter;

    invoke-virtual {v11}, Landroid/content/IntentFilter;->actionsIterator()Ljava/util/Iterator;

    move-result-object v11

    .line 717
    .local v11, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    if-nez v11, :cond_280

    .line 718
    nop

    .line 708
    .end local v6    # "rii":Landroid/content/pm/ResolveInfo;
    .end local v11    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_27b
    move/from16 v19, v0

    const/4 v0, 0x0

    goto/16 :goto_305

    .line 720
    .restart local v6    # "rii":Landroid/content/pm/ResolveInfo;
    .restart local v11    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :cond_280
    :goto_280
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_2f6

    .line 721
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 722
    .local v13, "action":Ljava/lang/String;
    move-object/from16 v8, v34

    .end local v34    # "resultsAction":Ljava/lang/String;
    .local v8, "resultsAction":Ljava/lang/String;
    if-eqz v8, :cond_299

    invoke-virtual {v8, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_299

    .line 725
    move-object/from16 v34, v8

    goto :goto_280

    .line 727
    :cond_299
    add-int/lit8 v9, v5, 0x1

    .local v9, "j":I
    :goto_29b
    if-ge v9, v4, :cond_2f1

    .line 728
    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    move/from16 v19, v0

    .end local v0    # "specificsPos":I
    .local v19, "specificsPos":I
    move-object/from16 v0, v18

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 729
    .local v0, "rij":Landroid/content/pm/ResolveInfo;
    move-object/from16 v34, v8

    .end local v8    # "resultsAction":Ljava/lang/String;
    .restart local v34    # "resultsAction":Ljava/lang/String;
    iget-object v8, v0, Landroid/content/pm/ResolveInfo;->filter:Landroid/content/IntentFilter;

    if-eqz v8, :cond_2e8

    iget-object v8, v0, Landroid/content/pm/ResolveInfo;->filter:Landroid/content/IntentFilter;

    invoke-virtual {v8, v13}, Landroid/content/IntentFilter;->hasAction(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2e8

    .line 730
    invoke-interface {v10, v9}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 731
    sget-boolean v8, Lcom/android/server/pm/PackageManagerService;->DEBUG_INTENT_MATCHING:Z

    if-eqz v8, :cond_2e1

    .line 732
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v18, v0

    .end local v0    # "rij":Landroid/content/pm/ResolveInfo;
    .local v18, "rij":Landroid/content/pm/ResolveInfo;
    const-string v0, " due to action "

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " at "

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2e3

    .line 731
    .end local v18    # "rij":Landroid/content/pm/ResolveInfo;
    .restart local v0    # "rij":Landroid/content/pm/ResolveInfo;
    :cond_2e1
    move-object/from16 v18, v0

    .line 736
    .end local v0    # "rij":Landroid/content/pm/ResolveInfo;
    .restart local v18    # "rij":Landroid/content/pm/ResolveInfo;
    :goto_2e3
    add-int/lit8 v9, v9, -0x1

    .line 737
    add-int/lit8 v4, v4, -0x1

    goto :goto_2ea

    .line 729
    .end local v18    # "rij":Landroid/content/pm/ResolveInfo;
    .restart local v0    # "rij":Landroid/content/pm/ResolveInfo;
    :cond_2e8
    move-object/from16 v18, v0

    .line 727
    .end local v0    # "rij":Landroid/content/pm/ResolveInfo;
    :goto_2ea
    add-int/lit8 v9, v9, 0x1

    move/from16 v0, v19

    move-object/from16 v8, v34

    goto :goto_29b

    .end local v19    # "specificsPos":I
    .end local v34    # "resultsAction":Ljava/lang/String;
    .local v0, "specificsPos":I
    .restart local v8    # "resultsAction":Ljava/lang/String;
    :cond_2f1
    move/from16 v19, v0

    move-object/from16 v34, v8

    .line 740
    .end local v0    # "specificsPos":I
    .end local v8    # "resultsAction":Ljava/lang/String;
    .end local v9    # "j":I
    .end local v13    # "action":Ljava/lang/String;
    .restart local v19    # "specificsPos":I
    .restart local v34    # "resultsAction":Ljava/lang/String;
    goto :goto_280

    .line 744
    .end local v19    # "specificsPos":I
    .restart local v0    # "specificsPos":I
    :cond_2f6
    move/from16 v19, v0

    .end local v0    # "specificsPos":I
    .restart local v19    # "specificsPos":I
    and-long v8, v2, v16

    const-wide/16 v20, 0x0

    cmp-long v0, v8, v20

    if-nez v0, :cond_304

    .line 745
    const/4 v0, 0x0

    iput-object v0, v6, Landroid/content/pm/ResolveInfo;->filter:Landroid/content/IntentFilter;

    goto :goto_305

    .line 744
    :cond_304
    const/4 v0, 0x0

    .line 708
    .end local v6    # "rii":Landroid/content/pm/ResolveInfo;
    .end local v11    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_305
    add-int/lit8 v5, v5, 0x1

    move/from16 v0, v19

    goto/16 :goto_263

    .end local v19    # "specificsPos":I
    .restart local v0    # "specificsPos":I
    :cond_30b
    move/from16 v19, v0

    const/4 v0, 0x0

    .line 750
    .end local v0    # "specificsPos":I
    .end local v5    # "i":I
    .restart local v19    # "specificsPos":I
    if-eqz p2, :cond_340

    .line 751
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v4

    .line 752
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_315
    if-ge v1, v4, :cond_340

    .line 753
    invoke-interface {v10, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    iget-object v5, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 754
    .local v5, "ainfo":Landroid/content/pm/ActivityInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    iget-object v8, v5, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v8, v8, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_33d

    .line 755
    invoke-virtual/range {p2 .. p2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v6

    iget-object v8, v5, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_33d

    .line 756
    invoke-interface {v10, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 757
    goto :goto_340

    .line 752
    .end local v5    # "ainfo":Landroid/content/pm/ActivityInfo;
    :cond_33d
    add-int/lit8 v1, v1, 0x1

    goto :goto_315

    .line 765
    .end local v1    # "i":I
    :cond_340
    :goto_340
    and-long v5, v2, v16

    const-wide/16 v8, 0x0

    cmp-long v1, v5, v8

    if-nez v1, :cond_35a

    .line 766
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v4

    .line 767
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_34d
    if-ge v1, v4, :cond_35a

    .line 768
    invoke-interface {v10, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    iput-object v0, v5, Landroid/content/pm/ResolveInfo;->filter:Landroid/content/IntentFilter;

    .line 767
    add-int/lit8 v1, v1, 0x1

    goto :goto_34d

    .line 772
    .end local v1    # "i":I
    :cond_35a
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INTENT_MATCHING:Z

    if-eqz v0, :cond_372

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Result: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 773
    :cond_372
    return-object v10
.end method

.method public queryIntentContentProvidersInternal(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JI)Ljava/util/List;
    .registers 27
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "resolvedType"    # Ljava/lang/String;
    .param p4, "flags"    # J
    .param p6, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "Landroid/content/Intent;",
            "Ljava/lang/String;",
            "JI)",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 462
    move-object/from16 v8, p1

    move/from16 v9, p6

    move-object/from16 v10, p0

    iget-object v0, v10, Lcom/android/server/pm/ResolveIntentHelper;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v0, v9}, Lcom/android/server/pm/UserManagerService;->exists(I)Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 463
    :cond_13
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v11

    .line 465
    .local v11, "callingUid":I
    invoke-interface {v8, v11}, Lcom/android/server/pm/Computer;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v12

    .line 466
    .local v12, "instantAppPkgName":Ljava/lang/String;
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p1

    move-wide/from16 v1, p4

    move/from16 v3, p6

    move v4, v11

    invoke-interface/range {v0 .. v6}, Lcom/android/server/pm/Computer;->updateFlagsForResolve(JIIZZ)J

    move-result-wide v13

    .line 468
    .end local p4    # "flags":J
    .local v13, "flags":J
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    .line 469
    .local v0, "comp":Landroid/content/ComponentName;
    if-nez v0, :cond_3f

    .line 470
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getSelector()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_3f

    .line 471
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getSelector()Landroid/content/Intent;

    move-result-object v1

    .line 472
    .end local p2    # "intent":Landroid/content/Intent;
    .local v1, "intent":Landroid/content/Intent;
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    move-object v7, v0

    move-object v15, v1

    goto :goto_42

    .line 475
    .end local v1    # "intent":Landroid/content/Intent;
    .restart local p2    # "intent":Landroid/content/Intent;
    :cond_3f
    move-object/from16 v15, p2

    move-object v7, v0

    .end local v0    # "comp":Landroid/content/ComponentName;
    .end local p2    # "intent":Landroid/content/Intent;
    .local v7, "comp":Landroid/content/ComponentName;
    .local v15, "intent":Landroid/content/Intent;
    :goto_42
    if-eqz v7, :cond_d4

    .line 476
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 477
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v8, v7, v13, v14, v9}, Lcom/android/server/pm/Computer;->getProviderInfo(Landroid/content/ComponentName;JI)Landroid/content/pm/ProviderInfo;

    move-result-object v2

    .line 478
    .local v2, "pi":Landroid/content/pm/ProviderInfo;
    if-eqz v2, :cond_d1

    .line 483
    const-wide/32 v3, 0x800000

    and-long/2addr v3, v13

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_5c

    move v3, v1

    goto :goto_5d

    :cond_5c
    const/4 v3, 0x0

    .line 485
    .local v3, "matchInstantApp":Z
    :goto_5d
    const-wide/32 v16, 0x1000000

    and-long v16, v13, v16

    cmp-long v5, v16, v5

    if-eqz v5, :cond_68

    move v5, v1

    goto :goto_69

    :cond_68
    const/4 v5, 0x0

    .line 487
    .local v5, "matchVisibleToInstantAppOnly":Z
    :goto_69
    if-eqz v12, :cond_6d

    move v6, v1

    goto :goto_6e

    :cond_6d
    const/4 v6, 0x0

    .line 489
    .local v6, "isCallerInstantApp":Z
    :goto_6e
    nop

    .line 490
    invoke-virtual {v7}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 491
    .local v1, "isTargetSameInstantApp":Z
    iget-object v4, v2, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->privateFlags:I

    and-int/lit16 v4, v4, 0x80

    if-eqz v4, :cond_81

    const/4 v4, 0x1

    goto :goto_82

    :cond_81
    const/4 v4, 0x0

    .line 494
    .local v4, "isTargetInstantApp":Z
    :goto_82
    move-object/from16 p5, v7

    .end local v7    # "comp":Landroid/content/ComponentName;
    .local p5, "comp":Landroid/content/ComponentName;
    iget v7, v2, Landroid/content/pm/ProviderInfo;->flags:I

    const/high16 v16, 0x100000

    and-int v7, v7, v16

    if-nez v7, :cond_8e

    const/4 v7, 0x1

    goto :goto_8f

    :cond_8e
    const/4 v7, 0x0

    .line 496
    .local v7, "isTargetHiddenFromInstantApp":Z
    :goto_8f
    if-nez v1, :cond_a0

    if-nez v3, :cond_97

    if-nez v6, :cond_97

    if-nez v4, :cond_9d

    :cond_97
    if-eqz v5, :cond_a0

    if-eqz v6, :cond_a0

    if-eqz v7, :cond_a0

    :cond_9d
    const/16 v16, 0x1

    goto :goto_a2

    :cond_a0
    const/16 v16, 0x0

    .line 501
    .local v16, "blockResolution":Z
    :goto_a2
    if-nez v4, :cond_bc

    if-nez v6, :cond_bc

    move/from16 v17, v1

    .end local v1    # "isTargetSameInstantApp":Z
    .local v17, "isTargetSameInstantApp":Z
    iget-object v1, v2, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 503
    move/from16 v18, v3

    .end local v3    # "matchInstantApp":Z
    .local v18, "matchInstantApp":Z
    const/16 v3, 0x3e8

    invoke-interface {v8, v1, v3}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;I)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v1

    .line 502
    invoke-interface {v8, v1, v11, v9}, Lcom/android/server/pm/Computer;->shouldFilterApplication(Lcom/android/server/pm/pkg/PackageStateInternal;II)Z

    move-result v1

    if-eqz v1, :cond_c0

    const/4 v1, 0x1

    goto :goto_c1

    .line 501
    .end local v17    # "isTargetSameInstantApp":Z
    .end local v18    # "matchInstantApp":Z
    .restart local v1    # "isTargetSameInstantApp":Z
    .restart local v3    # "matchInstantApp":Z
    :cond_bc
    move/from16 v17, v1

    move/from16 v18, v3

    .line 502
    .end local v1    # "isTargetSameInstantApp":Z
    .end local v3    # "matchInstantApp":Z
    .restart local v17    # "isTargetSameInstantApp":Z
    .restart local v18    # "matchInstantApp":Z
    :cond_c0
    const/4 v1, 0x0

    :goto_c1
    nop

    .line 505
    .local v1, "blockNormalResolution":Z
    if-nez v16, :cond_d3

    if-nez v1, :cond_d3

    .line 506
    new-instance v3, Landroid/content/pm/ResolveInfo;

    invoke-direct {v3}, Landroid/content/pm/ResolveInfo;-><init>()V

    .line 507
    .local v3, "ri":Landroid/content/pm/ResolveInfo;
    iput-object v2, v3, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    .line 508
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d3

    .line 478
    .end local v1    # "blockNormalResolution":Z
    .end local v3    # "ri":Landroid/content/pm/ResolveInfo;
    .end local v4    # "isTargetInstantApp":Z
    .end local v5    # "matchVisibleToInstantAppOnly":Z
    .end local v6    # "isCallerInstantApp":Z
    .end local v16    # "blockResolution":Z
    .end local v17    # "isTargetSameInstantApp":Z
    .end local v18    # "matchInstantApp":Z
    .end local p5    # "comp":Landroid/content/ComponentName;
    .local v7, "comp":Landroid/content/ComponentName;
    :cond_d1
    move-object/from16 p5, v7

    .line 511
    .end local v7    # "comp":Landroid/content/ComponentName;
    .restart local p5    # "comp":Landroid/content/ComponentName;
    :cond_d3
    :goto_d3
    return-object v0

    .line 514
    .end local v0    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v2    # "pi":Landroid/content/pm/ProviderInfo;
    .end local p5    # "comp":Landroid/content/ComponentName;
    .restart local v7    # "comp":Landroid/content/ComponentName;
    :cond_d4
    move-object/from16 p5, v7

    .end local v7    # "comp":Landroid/content/ComponentName;
    .restart local p5    # "comp":Landroid/content/ComponentName;
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/Computer;->getComponentResolver()Lcom/android/server/pm/resolution/ComponentResolverApi;

    move-result-object v16

    .line 515
    .local v16, "componentResolver":Lcom/android/server/pm/resolution/ComponentResolverApi;
    invoke-virtual {v15}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v7

    .line 516
    .local v7, "pkgName":Ljava/lang/String;
    if-nez v7, :cond_103

    .line 517
    move-object/from16 v0, v16

    move-object/from16 v1, p1

    move-object v2, v15

    move-object/from16 v3, p3

    move-wide v4, v13

    move/from16 v6, p6

    invoke-interface/range {v0 .. v6}, Lcom/android/server/pm/resolution/ComponentResolverApi;->queryProviders(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JI)Ljava/util/List;

    move-result-object v6

    .line 519
    .local v6, "resolveInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-nez v6, :cond_f5

    .line 520
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 522
    :cond_f5
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v6

    move-object v3, v12

    move/from16 v4, p6

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/ResolveIntentHelper;->applyPostContentProviderResolutionFilter(Lcom/android/server/pm/Computer;Ljava/util/List;Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 525
    .end local v6    # "resolveInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :cond_103
    invoke-interface {v8, v7}, Lcom/android/server/pm/Computer;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v17

    .line 526
    .local v17, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v17, :cond_135

    .line 527
    nop

    .line 528
    invoke-interface/range {v17 .. v17}, Lcom/android/server/pm/pkg/AndroidPackage;->getProviders()Ljava/util/List;

    move-result-object v6

    .line 527
    move-object/from16 v0, v16

    move-object/from16 v1, p1

    move-object v2, v15

    move-object/from16 v3, p3

    move-wide v4, v13

    move-object/from16 v18, p5

    move-object/from16 v19, v7

    .end local v7    # "pkgName":Ljava/lang/String;
    .end local p5    # "comp":Landroid/content/ComponentName;
    .local v18, "comp":Landroid/content/ComponentName;
    .local v19, "pkgName":Ljava/lang/String;
    move/from16 v7, p6

    invoke-interface/range {v0 .. v7}, Lcom/android/server/pm/resolution/ComponentResolverApi;->queryProviders(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JLjava/util/List;I)Ljava/util/List;

    move-result-object v6

    .line 529
    .restart local v6    # "resolveInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-nez v6, :cond_127

    .line 530
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 532
    :cond_127
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v6

    move-object v3, v12

    move/from16 v4, p6

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/ResolveIntentHelper;->applyPostContentProviderResolutionFilter(Lcom/android/server/pm/Computer;Ljava/util/List;Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 535
    .end local v6    # "resolveInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v18    # "comp":Landroid/content/ComponentName;
    .end local v19    # "pkgName":Ljava/lang/String;
    .restart local v7    # "pkgName":Ljava/lang/String;
    .restart local p5    # "comp":Landroid/content/ComponentName;
    :cond_135
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public queryIntentReceiversInternal(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JII)Ljava/util/List;
    .registers 18
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "resolvedType"    # Ljava/lang/String;
    .param p4, "flags"    # J
    .param p6, "userId"    # I
    .param p7, "queryingUid"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "Landroid/content/Intent;",
            "Ljava/lang/String;",
            "JII)",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 330
    const/4 v8, -0x1

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move/from16 v6, p6

    move/from16 v7, p7

    invoke-virtual/range {v0 .. v9}, Lcom/android/server/pm/ResolveIntentHelper;->queryIntentReceiversInternal(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JIIIZ)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public queryIntentReceiversInternal(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JIIIZ)Ljava/util/List;
    .registers 34
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "resolvedType"    # Ljava/lang/String;
    .param p4, "flags"    # J
    .param p6, "userId"    # I
    .param p7, "filterCallingUid"    # I
    .param p8, "callingPid"    # I
    .param p9, "forSend"    # Z
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "Landroid/content/Intent;",
            "Ljava/lang/String;",
            "JIIIZ)",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 342
    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move/from16 v10, p6

    iget-object v1, v0, Lcom/android/server/pm/ResolveIntentHelper;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v1, v10}, Lcom/android/server/pm/UserManagerService;->exists(I)Z

    move-result v1

    if-nez v1, :cond_13

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 344
    :cond_13
    if-eqz p9, :cond_18

    const/16 v1, 0x3e8

    goto :goto_1a

    :cond_18
    move/from16 v1, p7

    :goto_1a
    move v11, v1

    .line 345
    .local v11, "queryingUid":I
    const/4 v5, 0x0

    const-string/jumbo v6, "query intent receivers"

    const/4 v4, 0x0

    move-object/from16 v1, p1

    move v2, v11

    move/from16 v3, p6

    invoke-interface/range {v1 .. v6}, Lcom/android/server/pm/Computer;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 347
    invoke-interface {v9, v11}, Lcom/android/server/pm/Computer;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v12

    .line 348
    .local v12, "instantAppPkgName":Ljava/lang/String;
    nop

    .line 350
    move-object/from16 v2, p2

    move-object/from16 v4, p3

    move-wide/from16 v5, p4

    invoke-interface/range {v1 .. v6}, Lcom/android/server/pm/Computer;->isImplicitImageCaptureIntentAndNotSetByDpc(Landroid/content/Intent;ILjava/lang/String;J)Z

    move-result v7

    .line 348
    const/4 v6, 0x0

    move-wide/from16 v2, p4

    move/from16 v4, p6

    move v5, v11

    invoke-interface/range {v1 .. v7}, Lcom/android/server/pm/Computer;->updateFlagsForResolve(JIIZZ)J

    move-result-wide v13

    .line 352
    .end local p4    # "flags":J
    .local v13, "flags":J
    const/4 v1, 0x0

    .line 353
    .local v1, "originalIntent":Landroid/content/Intent;
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    .line 354
    .local v2, "comp":Landroid/content/ComponentName;
    if-nez v2, :cond_5b

    .line 355
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getSelector()Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_5b

    .line 356
    move-object/from16 v1, p2

    .line 357
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getSelector()Landroid/content/Intent;

    move-result-object v3

    .line 358
    .end local p2    # "intent":Landroid/content/Intent;
    .local v3, "intent":Landroid/content/Intent;
    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    move-object v8, v2

    move-object v15, v3

    goto :goto_5e

    .line 361
    .end local v3    # "intent":Landroid/content/Intent;
    .restart local p2    # "intent":Landroid/content/Intent;
    :cond_5b
    move-object/from16 v15, p2

    move-object v8, v2

    .end local v2    # "comp":Landroid/content/ComponentName;
    .end local p2    # "intent":Landroid/content/Intent;
    .local v8, "comp":Landroid/content/ComponentName;
    .local v15, "intent":Landroid/content/Intent;
    :goto_5e
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/Computer;->getComponentResolver()Lcom/android/server/pm/resolution/ComponentResolverApi;

    move-result-object v16

    .line 362
    .local v16, "componentResolver":Lcom/android/server/pm/resolution/ComponentResolverApi;
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v17

    .line 364
    .local v17, "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    new-instance v18, Lcom/android/server/pm/SaferIntentUtils$IntentArgs;

    const/4 v5, 0x1

    move-object/from16 v2, v18

    move-object v3, v15

    move-object/from16 v4, p3

    move/from16 v6, p9

    move/from16 v7, p7

    move/from16 v19, v11

    move-object v11, v8

    .end local v8    # "comp":Landroid/content/ComponentName;
    .local v11, "comp":Landroid/content/ComponentName;
    .local v19, "queryingUid":I
    move/from16 v8, p8

    invoke-direct/range {v2 .. v8}, Lcom/android/server/pm/SaferIntentUtils$IntentArgs;-><init>(Landroid/content/Intent;Ljava/lang/String;ZZII)V

    move-object/from16 v8, v18

    .line 366
    .local v8, "args":Lcom/android/server/pm/SaferIntentUtils$IntentArgs;
    iget-object v2, v0, Lcom/android/server/pm/ResolveIntentHelper;->mPlatformCompat:Lcom/android/server/compat/PlatformCompat;

    iput-object v2, v8, Lcom/android/server/pm/SaferIntentUtils$IntentArgs;->platformCompat:Lcom/android/server/compat/PlatformCompat;

    .line 367
    iput-object v9, v8, Lcom/android/server/pm/SaferIntentUtils$IntentArgs;->snapshot:Lcom/android/server/pm/snapshot/PackageDataSnapshot;

    .line 369
    if-eqz v11, :cond_138

    .line 370
    invoke-interface {v9, v11, v13, v14, v10}, Lcom/android/server/pm/Computer;->getReceiverInfo(Landroid/content/ComponentName;JI)Landroid/content/pm/ActivityInfo;

    move-result-object v2

    .line 371
    .local v2, "ai":Landroid/content/pm/ActivityInfo;
    if-eqz v2, :cond_12e

    .line 376
    const-wide/32 v3, 0x800000

    and-long/2addr v3, v13

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_96

    const/4 v3, 0x1

    goto :goto_97

    :cond_96
    const/4 v3, 0x0

    .line 378
    .local v3, "matchInstantApp":Z
    :goto_97
    const-wide/32 v20, 0x1000000

    and-long v20, v13, v20

    cmp-long v18, v20, v5

    if-eqz v18, :cond_a3

    const/16 v18, 0x1

    goto :goto_a5

    :cond_a3
    const/16 v18, 0x0

    .line 380
    .local v18, "matchVisibleToInstantAppOnly":Z
    :goto_a5
    const-wide/32 v20, 0x2000000

    and-long v20, v13, v20

    cmp-long v5, v20, v5

    if-eqz v5, :cond_b0

    const/4 v5, 0x1

    goto :goto_b1

    :cond_b0
    const/4 v5, 0x0

    .line 382
    .local v5, "matchExplicitlyVisibleOnly":Z
    :goto_b1
    if-eqz v12, :cond_b5

    const/4 v6, 0x1

    goto :goto_b6

    :cond_b5
    const/4 v6, 0x0

    .line 384
    .local v6, "isCallerInstantApp":Z
    :goto_b6
    nop

    .line 385
    invoke-virtual {v11}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 386
    .local v4, "isTargetSameInstantApp":Z
    iget-object v7, v2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v7, v7, Landroid/content/pm/ApplicationInfo;->privateFlags:I

    and-int/lit16 v7, v7, 0x80

    if-eqz v7, :cond_c9

    const/4 v7, 0x1

    goto :goto_ca

    :cond_c9
    const/4 v7, 0x0

    .line 389
    .local v7, "isTargetInstantApp":Z
    :goto_ca
    iget v0, v2, Landroid/content/pm/ActivityInfo;->flags:I

    const/high16 v20, 0x100000

    and-int v0, v0, v20

    if-eqz v0, :cond_d4

    const/4 v0, 0x1

    goto :goto_d5

    :cond_d4
    const/4 v0, 0x0

    .line 391
    .local v0, "isTargetVisibleToInstantApp":Z
    :goto_d5
    if-eqz v0, :cond_e3

    move-object/from16 p5, v1

    .end local v1    # "originalIntent":Landroid/content/Intent;
    .local p5, "originalIntent":Landroid/content/Intent;
    iget v1, v2, Landroid/content/pm/ActivityInfo;->flags:I

    const/high16 v20, 0x200000

    and-int v1, v1, v20

    if-nez v1, :cond_e5

    const/4 v1, 0x1

    goto :goto_e6

    .end local p5    # "originalIntent":Landroid/content/Intent;
    .restart local v1    # "originalIntent":Landroid/content/Intent;
    :cond_e3
    move-object/from16 p5, v1

    .end local v1    # "originalIntent":Landroid/content/Intent;
    .restart local p5    # "originalIntent":Landroid/content/Intent;
    :cond_e5
    const/4 v1, 0x0

    .line 393
    .local v1, "isTargetExplicitlyVisibleToInstantApp":Z
    :goto_e6
    if-eqz v0, :cond_ec

    if-eqz v5, :cond_ed

    if-nez v1, :cond_ed

    :cond_ec
    goto :goto_f0

    :cond_ed
    const/16 v20, 0x0

    goto :goto_f2

    :goto_f0
    const/16 v20, 0x1

    .line 395
    .local v20, "isTargetHiddenFromInstantApp":Z
    :goto_f2
    if-nez v4, :cond_103

    if-nez v3, :cond_fa

    if-nez v6, :cond_fa

    if-nez v7, :cond_100

    :cond_fa
    if-eqz v18, :cond_103

    if-eqz v6, :cond_103

    if-eqz v20, :cond_103

    :cond_100
    const/16 v21, 0x1

    goto :goto_105

    :cond_103
    const/16 v21, 0x0

    .line 400
    .local v21, "blockResolution":Z
    :goto_105
    if-nez v21, :cond_127

    .line 401
    new-instance v22, Landroid/content/pm/ResolveInfo;

    invoke-direct/range {v22 .. v22}, Landroid/content/pm/ResolveInfo;-><init>()V

    move-object/from16 p2, v22

    .line 402
    .local p2, "ri":Landroid/content/pm/ResolveInfo;
    move/from16 v22, v0

    move-object/from16 v0, p2

    .end local p2    # "ri":Landroid/content/pm/ResolveInfo;
    .local v0, "ri":Landroid/content/pm/ResolveInfo;
    .local v22, "isTargetVisibleToInstantApp":Z
    iput-object v2, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 403
    move/from16 p2, v1

    .end local v1    # "isTargetExplicitlyVisibleToInstantApp":Z
    .local p2, "isTargetExplicitlyVisibleToInstantApp":Z
    new-instance v1, Ljava/util/ArrayList;

    move-object/from16 v23, v2

    const/4 v2, 0x1

    .end local v2    # "ai":Landroid/content/pm/ActivityInfo;
    .local v23, "ai":Landroid/content/pm/ActivityInfo;
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 404
    .end local v17    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 405
    invoke-static {v8, v1}, Lcom/android/server/pm/SaferIntentUtils;->enforceIntentFilterMatching(Lcom/android/server/pm/SaferIntentUtils$IntentArgs;Ljava/util/List;)V

    move-object/from16 v17, v1

    goto :goto_132

    .line 400
    .end local v22    # "isTargetVisibleToInstantApp":Z
    .end local v23    # "ai":Landroid/content/pm/ActivityInfo;
    .end local p2    # "isTargetExplicitlyVisibleToInstantApp":Z
    .local v0, "isTargetVisibleToInstantApp":Z
    .local v1, "isTargetExplicitlyVisibleToInstantApp":Z
    .restart local v2    # "ai":Landroid/content/pm/ActivityInfo;
    .restart local v17    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :cond_127
    move/from16 v22, v0

    move/from16 p2, v1

    move-object/from16 v23, v2

    .end local v0    # "isTargetVisibleToInstantApp":Z
    .end local v1    # "isTargetExplicitlyVisibleToInstantApp":Z
    .end local v2    # "ai":Landroid/content/pm/ActivityInfo;
    .restart local v22    # "isTargetVisibleToInstantApp":Z
    .restart local v23    # "ai":Landroid/content/pm/ActivityInfo;
    .restart local p2    # "isTargetExplicitlyVisibleToInstantApp":Z
    goto :goto_132

    .line 371
    .end local v3    # "matchInstantApp":Z
    .end local v4    # "isTargetSameInstantApp":Z
    .end local v5    # "matchExplicitlyVisibleOnly":Z
    .end local v6    # "isCallerInstantApp":Z
    .end local v7    # "isTargetInstantApp":Z
    .end local v18    # "matchVisibleToInstantAppOnly":Z
    .end local v20    # "isTargetHiddenFromInstantApp":Z
    .end local v21    # "blockResolution":Z
    .end local v22    # "isTargetVisibleToInstantApp":Z
    .end local v23    # "ai":Landroid/content/pm/ActivityInfo;
    .end local p2    # "isTargetExplicitlyVisibleToInstantApp":Z
    .end local p5    # "originalIntent":Landroid/content/Intent;
    .local v1, "originalIntent":Landroid/content/Intent;
    .restart local v2    # "ai":Landroid/content/pm/ActivityInfo;
    :cond_12e
    move-object/from16 p5, v1

    move-object/from16 v23, v2

    .line 408
    .end local v1    # "originalIntent":Landroid/content/Intent;
    .end local v2    # "ai":Landroid/content/pm/ActivityInfo;
    .restart local p5    # "originalIntent":Landroid/content/Intent;
    :goto_132
    move-object/from16 v10, p5

    move-object v0, v8

    move-object/from16 v8, v17

    goto :goto_182

    .line 409
    .end local p5    # "originalIntent":Landroid/content/Intent;
    .restart local v1    # "originalIntent":Landroid/content/Intent;
    :cond_138
    move-object/from16 p5, v1

    .end local v1    # "originalIntent":Landroid/content/Intent;
    .restart local p5    # "originalIntent":Landroid/content/Intent;
    invoke-virtual {v15}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v0

    .line 410
    .local v0, "pkgName":Ljava/lang/String;
    if-nez v0, :cond_157

    .line 411
    nop

    .line 412
    move-object/from16 v7, p5

    .end local p5    # "originalIntent":Landroid/content/Intent;
    .local v7, "originalIntent":Landroid/content/Intent;
    move-object/from16 v1, v16

    move-object/from16 v2, p1

    move-object v3, v15

    move-object/from16 v4, p3

    move-wide v5, v13

    move-object v10, v7

    .end local v7    # "originalIntent":Landroid/content/Intent;
    .local v10, "originalIntent":Landroid/content/Intent;
    move/from16 v7, p6

    invoke-interface/range {v1 .. v7}, Lcom/android/server/pm/resolution/ComponentResolverApi;->queryReceivers(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JI)Ljava/util/List;

    move-result-object v1

    .line 413
    .local v1, "result":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v1, :cond_159

    .line 414
    move-object/from16 v17, v1

    goto :goto_159

    .line 410
    .end local v1    # "result":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v10    # "originalIntent":Landroid/content/Intent;
    .restart local p5    # "originalIntent":Landroid/content/Intent;
    :cond_157
    move-object/from16 v10, p5

    .line 417
    .end local p5    # "originalIntent":Landroid/content/Intent;
    .restart local v10    # "originalIntent":Landroid/content/Intent;
    :cond_159
    :goto_159
    invoke-interface {v9, v0}, Lcom/android/server/pm/Computer;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v18

    .line 418
    .local v18, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v18, :cond_179

    .line 419
    nop

    .line 420
    invoke-interface/range {v18 .. v18}, Lcom/android/server/pm/pkg/AndroidPackage;->getReceivers()Ljava/util/List;

    move-result-object v7

    .line 419
    move-object/from16 v1, v16

    move-object/from16 v2, p1

    move-object v3, v15

    move-object/from16 v4, p3

    move-wide v5, v13

    move-object/from16 p2, v0

    move-object v0, v8

    .end local v8    # "args":Lcom/android/server/pm/SaferIntentUtils$IntentArgs;
    .local v0, "args":Lcom/android/server/pm/SaferIntentUtils$IntentArgs;
    .local p2, "pkgName":Ljava/lang/String;
    move/from16 v8, p6

    invoke-interface/range {v1 .. v8}, Lcom/android/server/pm/resolution/ComponentResolverApi;->queryReceivers(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JLjava/util/List;I)Ljava/util/List;

    move-result-object v1

    .line 421
    .restart local v1    # "result":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v1, :cond_17c

    .line 422
    move-object v2, v1

    .end local v17    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .local v2, "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    goto :goto_17e

    .line 418
    .end local v1    # "result":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v2    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local p2    # "pkgName":Ljava/lang/String;
    .local v0, "pkgName":Ljava/lang/String;
    .restart local v8    # "args":Lcom/android/server/pm/SaferIntentUtils$IntentArgs;
    .restart local v17    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :cond_179
    move-object/from16 p2, v0

    move-object v0, v8

    .line 425
    .end local v8    # "args":Lcom/android/server/pm/SaferIntentUtils$IntentArgs;
    .local v0, "args":Lcom/android/server/pm/SaferIntentUtils$IntentArgs;
    .restart local p2    # "pkgName":Ljava/lang/String;
    :cond_17c
    move-object/from16 v2, v17

    .end local v17    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .restart local v2    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :goto_17e
    invoke-static {v0, v2}, Lcom/android/server/pm/SaferIntentUtils;->blockNullAction(Lcom/android/server/pm/SaferIntentUtils$IntentArgs;Ljava/util/List;)V

    move-object v8, v2

    .line 428
    .end local v2    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v18    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local p2    # "pkgName":Ljava/lang/String;
    .local v8, "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :goto_182
    if-eqz v10, :cond_189

    .line 430
    iput-object v10, v0, Lcom/android/server/pm/SaferIntentUtils$IntentArgs;->intent:Landroid/content/Intent;

    .line 431
    invoke-static {v0, v8}, Lcom/android/server/pm/SaferIntentUtils;->enforceIntentFilterMatching(Lcom/android/server/pm/SaferIntentUtils$IntentArgs;Ljava/util/List;)V

    .line 434
    :cond_189
    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object/from16 v1, p1

    move-object v2, v8

    move-object v3, v12

    move/from16 v5, v19

    move/from16 v7, p6

    move-object/from16 v17, v8

    .end local v8    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .restart local v17    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    move-object v8, v15

    invoke-interface/range {v1 .. v8}, Lcom/android/server/pm/Computer;->applyPostResolutionFilter(Ljava/util/List;Ljava/lang/String;ZIZILandroid/content/Intent;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public resolveIntentInternal(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JJIZII)Landroid/content/pm/ResolveInfo;
    .registers 44
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "resolvedType"    # Ljava/lang/String;
    .param p4, "flags"    # J
    .param p6, "privateResolveFlags"    # J
    .param p8, "userId"    # I
    .param p9, "resolveForStart"    # Z
    .param p10, "filterCallingUid"    # I
    .param p11, "callingPid"    # I

    .line 113
    move-object/from16 v12, p0

    const-wide/32 v9, 0x40000

    :try_start_5
    const-string/jumbo v0, "resolveIntent"

    invoke-static {v9, v10, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 115
    iget-object v0, v12, Lcom/android/server/pm/ResolveIntentHelper;->mUserManager:Lcom/android/server/pm/UserManagerService;

    move/from16 v8, p8

    invoke-virtual {v0, v8}, Lcom/android/server/pm/UserManagerService;->exists(I)Z

    move-result v0
    :try_end_13
    .catchall {:try_start_5 .. :try_end_13} :catchall_cd

    const/16 v31, 0x0

    if-nez v0, :cond_1b

    .line 149
    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 115
    return-object v31

    .line 116
    :cond_1b
    :try_start_1b
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v26

    .line 117
    .local v26, "callingUid":I
    nop

    .line 118
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p8

    move-object/from16 v4, p3

    move-wide/from16 v5, p4

    invoke-interface/range {v1 .. v6}, Lcom/android/server/pm/Computer;->isImplicitImageCaptureIntentAndNotSetByDpc(Landroid/content/Intent;ILjava/lang/String;J)Z

    move-result v7

    .line 117
    move-object/from16 v1, p1

    move-wide/from16 v2, p4

    move/from16 v4, p8

    move/from16 v5, p10

    move/from16 v6, p9

    invoke-interface/range {v1 .. v7}, Lcom/android/server/pm/Computer;->updateFlagsForResolve(JIIZZ)J

    move-result-wide v16
    :try_end_3c
    .catchall {:try_start_1b .. :try_end_3c} :catchall_cd

    .line 120
    .end local p4    # "flags":J
    .local v16, "flags":J
    :try_start_3c
    const-string/jumbo v30, "resolve intent"

    const/16 v28, 0x0

    const/16 v29, 0x0

    move-object/from16 v25, p1

    move/from16 v27, p8

    invoke-interface/range {v25 .. v30}, Lcom/android/server/pm/Computer;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    .line 123
    const-string/jumbo v0, "queryIntentActivities"

    invoke-static {v9, v10, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 124
    const/16 v24, 0x1

    move-object/from16 v13, p1

    move-object/from16 v14, p2

    move-object/from16 v15, p3

    move-wide/from16 v18, p6

    move/from16 v20, p10

    move/from16 v21, p11

    move/from16 v22, p8

    move/from16 v23, p9

    invoke-interface/range {v13 .. v24}, Lcom/android/server/pm/Computer;->queryIntentActivitiesInternal(Landroid/content/Intent;Ljava/lang/String;JJIIIZZ)Ljava/util/List;

    move-result-object v0

    .line 127
    .local v0, "query":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 129
    if-eqz p9, :cond_88

    .line 130
    new-instance v11, Lcom/android/server/pm/SaferIntentUtils$IntentArgs;

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v1, v11

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v6, p10

    move/from16 v7, p11

    invoke-direct/range {v1 .. v7}, Lcom/android/server/pm/SaferIntentUtils$IntentArgs;-><init>(Landroid/content/Intent;Ljava/lang/String;ZZII)V

    move-object v1, v11

    .line 132
    .local v1, "args":Lcom/android/server/pm/SaferIntentUtils$IntentArgs;
    iget-object v2, v12, Lcom/android/server/pm/ResolveIntentHelper;->mPlatformCompat:Lcom/android/server/compat/PlatformCompat;

    iput-object v2, v1, Lcom/android/server/pm/SaferIntentUtils$IntentArgs;->platformCompat:Lcom/android/server/compat/PlatformCompat;

    .line 133
    invoke-static {v1, v0}, Lcom/android/server/pm/SaferIntentUtils;->filterNonExportedComponents(Lcom/android/server/pm/SaferIntentUtils$IntentArgs;Ljava/util/List;)V

    goto :goto_88

    .line 149
    .end local v0    # "query":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v1    # "args":Lcom/android/server/pm/SaferIntentUtils$IntentArgs;
    .end local v26    # "callingUid":I
    :catchall_84
    move-exception v0

    move-wide/from16 v18, v9

    goto :goto_d2

    .line 136
    .restart local v0    # "query":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .restart local v26    # "callingUid":I
    :cond_88
    :goto_88
    nop

    .line 137
    invoke-static/range {p10 .. p10}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v1
    :try_end_8d
    .catchall {:try_start_3c .. :try_end_8d} :catchall_84

    const/16 v2, 0x2710

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-lt v1, v2, :cond_97

    if-nez p9, :cond_97

    move v11, v14

    goto :goto_98

    :cond_97
    move v11, v13

    .line 140
    .local v11, "queryMayBeFiltered":Z
    :goto_98
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-wide/from16 v5, v16

    move-wide/from16 v7, p6

    move-wide/from16 v18, v9

    move-object v9, v0

    move/from16 v10, p8

    :try_start_a9
    invoke-direct/range {v1 .. v11}, Lcom/android/server/pm/ResolveIntentHelper;->chooseBestActivity(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JJLjava/util/List;IZ)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    .line 142
    .local v1, "bestChoice":Landroid/content/pm/ResolveInfo;
    const-wide/16 v2, 0x1

    and-long v2, p6, v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_b8

    move v13, v14

    :cond_b8
    move v2, v13

    .line 144
    .local v2, "nonBrowserOnly":Z
    if-eqz v2, :cond_c8

    if-eqz v1, :cond_c8

    iget-boolean v3, v1, Landroid/content/pm/ResolveInfo;->handleAllWebDataURI:Z
    :try_end_bf
    .catchall {:try_start_a9 .. :try_end_bf} :catchall_c6

    if-eqz v3, :cond_c8

    .line 145
    nop

    .line 149
    invoke-static/range {v18 .. v19}, Landroid/os/Trace;->traceEnd(J)V

    .line 145
    return-object v31

    .line 149
    .end local v0    # "query":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v1    # "bestChoice":Landroid/content/pm/ResolveInfo;
    .end local v2    # "nonBrowserOnly":Z
    .end local v11    # "queryMayBeFiltered":Z
    .end local v26    # "callingUid":I
    :catchall_c6
    move-exception v0

    goto :goto_d2

    .line 147
    .restart local v0    # "query":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .restart local v1    # "bestChoice":Landroid/content/pm/ResolveInfo;
    .restart local v2    # "nonBrowserOnly":Z
    .restart local v11    # "queryMayBeFiltered":Z
    .restart local v26    # "callingUid":I
    :cond_c8
    nop

    .line 149
    invoke-static/range {v18 .. v19}, Landroid/os/Trace;->traceEnd(J)V

    .line 147
    return-object v1

    .line 149
    .end local v0    # "query":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v1    # "bestChoice":Landroid/content/pm/ResolveInfo;
    .end local v2    # "nonBrowserOnly":Z
    .end local v11    # "queryMayBeFiltered":Z
    .end local v16    # "flags":J
    .end local v26    # "callingUid":I
    .restart local p4    # "flags":J
    :catchall_cd
    move-exception v0

    move-wide/from16 v18, v9

    move-wide/from16 v16, p4

    .end local p4    # "flags":J
    .restart local v16    # "flags":J
    :goto_d2
    invoke-static/range {v18 .. v19}, Landroid/os/Trace;->traceEnd(J)V

    .line 150
    throw v0
.end method

.method public resolveServiceInternal(Lcom/android/server/pm/Computer;Landroid/content/Intent;Ljava/lang/String;JIIIZ)Landroid/content/pm/ResolveInfo;
    .registers 26
    .param p1, "computer"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "resolvedType"    # Ljava/lang/String;
    .param p4, "flags"    # J
    .param p6, "userId"    # I
    .param p7, "callingUid"    # I
    .param p8, "callingPid"    # I
    .param p9, "resolveForStart"    # Z

    .line 443
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/server/pm/ResolveIntentHelper;->mUserManager:Lcom/android/server/pm/UserManagerService;

    move/from16 v12, p6

    invoke-virtual {v1, v12}, Lcom/android/server/pm/UserManagerService;->exists(I)Z

    move-result v1

    const/4 v13, 0x0

    if-nez v1, :cond_e

    return-object v13

    .line 444
    :cond_e
    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v2, p1

    move-wide/from16 v3, p4

    move/from16 v5, p6

    move/from16 v6, p7

    invoke-interface/range {v2 .. v8}, Lcom/android/server/pm/Computer;->updateFlagsForResolve(JIIZZ)J

    move-result-wide v14

    .line 446
    .end local p4    # "flags":J
    .local v14, "flags":J
    const/4 v10, 0x0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-wide v5, v14

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v11, p9

    invoke-interface/range {v2 .. v11}, Lcom/android/server/pm/Computer;->queryIntentServicesInternal(Landroid/content/Intent;Ljava/lang/String;JIIIZZ)Ljava/util/List;

    move-result-object v1

    .line 449
    .local v1, "query":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v1, :cond_3f

    .line 450
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-lt v2, v3, :cond_3f

    .line 453
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    return-object v2

    .line 456
    :cond_3f
    return-object v13
.end method
