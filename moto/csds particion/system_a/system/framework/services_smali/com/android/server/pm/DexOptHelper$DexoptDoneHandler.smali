.class Lcom/android/server/pm/DexOptHelper$DexoptDoneHandler;
.super Ljava/lang/Object;
.source "DexOptHelper.java"

# interfaces
.implements Lcom/android/server/art/ArtManagerLocal$DexoptDoneCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/pm/DexOptHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DexoptDoneHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/pm/DexOptHelper;


# direct methods
.method private constructor <init>(Lcom/android/server/pm/DexOptHelper;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 580
    iput-object p1, p0, Lcom/android/server/pm/DexOptHelper$DexoptDoneHandler;->this$0:Lcom/android/server/pm/DexOptHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/pm/DexOptHelper;Lcom/android/server/pm/DexOptHelper$DexoptDoneHandler-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/DexOptHelper$DexoptDoneHandler;-><init>(Lcom/android/server/pm/DexOptHelper;)V

    return-void
.end method


# virtual methods
.method public onDexoptDone(Lcom/android/server/art/model/DexoptResult;)V
    .registers 18
    .param p1, "result"    # Lcom/android/server/art/model/DexoptResult;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 587
    move-object/from16 v1, p0

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/art/model/DexoptResult;->getReason()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const/4 v3, 0x0

    sparse-switch v2, :sswitch_data_18c

    :cond_e
    goto :goto_2d

    :sswitch_f
    const-string v2, "first-boot"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    move v0, v3

    goto :goto_2e

    :sswitch_19
    const-string v2, "boot-after-ota"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_2e

    :sswitch_23
    const-string v2, "boot-after-mainline-update"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x2

    goto :goto_2e

    :goto_2d
    const/4 v0, -0x1

    :goto_2e
    packed-switch v0, :pswitch_data_19a

    goto :goto_69

    .line 591
    :pswitch_32
    const/4 v0, 0x0

    .line 592
    .local v0, "numDexopted":I
    const/4 v2, 0x0

    .line 593
    .local v2, "numSkipped":I
    const/4 v4, 0x0

    .line 595
    .local v4, "numFailed":I
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/art/model/DexoptResult;->getPackageDexoptResults()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    .line 596
    .local v6, "pkgRes":Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    invoke-virtual {v6}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getStatus()I

    move-result v7

    sparse-switch v7, :sswitch_data_1a4

    goto :goto_5a

    .line 604
    :sswitch_51
    add-int/lit8 v4, v4, 0x1

    goto :goto_5a

    .line 598
    :sswitch_54
    add-int/lit8 v0, v0, 0x1

    .line 599
    goto :goto_5a

    .line 601
    :sswitch_57
    add-int/lit8 v2, v2, 0x1

    .line 602
    nop

    .line 607
    .end local v6    # "pkgRes":Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    :goto_5a
    goto :goto_3d

    .line 609
    :cond_5b
    iget-object v6, v1, Lcom/android/server/pm/DexOptHelper$DexoptDoneHandler;->this$0:Lcom/android/server/pm/DexOptHelper;

    iget-object v5, v1, Lcom/android/server/pm/DexOptHelper$DexoptDoneHandler;->this$0:Lcom/android/server/pm/DexOptHelper;

    invoke-static {v5}, Lcom/android/server/pm/DexOptHelper;->-$$Nest$fgetmBootDexoptStartTime(Lcom/android/server/pm/DexOptHelper;)J

    move-result-wide v7

    move v9, v0

    move v10, v2

    move v11, v4

    invoke-static/range {v6 .. v11}, Lcom/android/server/pm/DexOptHelper;->-$$Nest$mreportBootDexopt(Lcom/android/server/pm/DexOptHelper;JIII)V

    .line 613
    .end local v0    # "numDexopted":I
    .end local v2    # "numSkipped":I
    .end local v4    # "numFailed":I
    :goto_69
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/art/model/DexoptResult;->getPackageDexoptResults()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_71
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ae

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    .line 614
    .local v2, "pkgRes":Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    iget-object v4, v1, Lcom/android/server/pm/DexOptHelper$DexoptDoneHandler;->this$0:Lcom/android/server/pm/DexOptHelper;

    invoke-static {v4}, Lcom/android/server/pm/DexOptHelper;->-$$Nest$fgetmPm(Lcom/android/server/pm/DexOptHelper;)Lcom/android/server/pm/PackageManagerService;

    move-result-object v4

    .line 615
    invoke-virtual {v2}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/server/pm/PackageManagerService;->getOrCreateCompilerPackageStats(Ljava/lang/String;)Lcom/android/server/pm/CompilerStats$PackageStats;

    move-result-object v4

    .line 617
    .local v4, "stats":Lcom/android/server/pm/CompilerStats$PackageStats;
    invoke-virtual {v2}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getDexContainerFileDexoptResults()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_93
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    nop

    if-eqz v6, :cond_ad

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;

    .line 618
    .local v6, "dexRes":Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;
    nop

    .line 619
    invoke-virtual {v6}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getDexContainerFile()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getDex2oatWallTimeMillis()J

    move-result-wide v8

    .line 618
    invoke-virtual {v4, v7, v8, v9}, Lcom/android/server/pm/CompilerStats$PackageStats;->setCompileTime(Ljava/lang/String;J)V

    .line 620
    .end local v6    # "dexRes":Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;
    goto :goto_93

    .line 621
    .end local v2    # "pkgRes":Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    .end local v4    # "stats":Lcom/android/server/pm/CompilerStats$PackageStats;
    :cond_ad
    goto :goto_71

    .line 623
    :cond_ae
    iget-object v0, v1, Lcom/android/server/pm/DexOptHelper$DexoptDoneHandler;->this$0:Lcom/android/server/pm/DexOptHelper;

    invoke-static {v0}, Lcom/android/server/pm/DexOptHelper;->-$$Nest$fgetmPm(Lcom/android/server/pm/DexOptHelper;)Lcom/android/server/pm/PackageManagerService;

    move-result-object v0

    iget-object v2, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 624
    :try_start_ba
    iget-object v0, v1, Lcom/android/server/pm/DexOptHelper$DexoptDoneHandler;->this$0:Lcom/android/server/pm/DexOptHelper;

    invoke-static {v0}, Lcom/android/server/pm/DexOptHelper;->-$$Nest$fgetmPm(Lcom/android/server/pm/DexOptHelper;)Lcom/android/server/pm/PackageManagerService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->getPackageUsage()Lcom/android/server/pm/PackageUsage;

    move-result-object v0

    iget-object v4, v1, Lcom/android/server/pm/DexOptHelper$DexoptDoneHandler;->this$0:Lcom/android/server/pm/DexOptHelper;

    invoke-static {v4}, Lcom/android/server/pm/DexOptHelper;->-$$Nest$fgetmPm(Lcom/android/server/pm/DexOptHelper;)Lcom/android/server/pm/PackageManagerService;

    move-result-object v4

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v4}, Lcom/android/server/pm/Settings;->getPackagesLocked()Lcom/android/server/utils/WatchedArrayMap;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/android/server/pm/AbstractStatsBase;->maybeWriteAsync(Ljava/lang/Object;)Z

    .line 625
    iget-object v0, v1, Lcom/android/server/pm/DexOptHelper$DexoptDoneHandler;->this$0:Lcom/android/server/pm/DexOptHelper;

    invoke-static {v0}, Lcom/android/server/pm/DexOptHelper;->-$$Nest$fgetmPm(Lcom/android/server/pm/DexOptHelper;)Lcom/android/server/pm/PackageManagerService;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mCompilerStats:Lcom/android/server/pm/CompilerStats;

    invoke-virtual {v0}, Lcom/android/server/pm/CompilerStats;->maybeWriteAsync()Z

    .line 626
    monitor-exit v2
    :try_end_df
    .catchall {:try_start_ba .. :try_end_df} :catchall_185

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 628
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/art/model/DexoptResult;->getReason()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "inactive"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14c

    .line 629
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/art/model/DexoptResult;->getPackageDexoptResults()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    nop

    if-eqz v2, :cond_14c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    .line 630
    .restart local v2    # "pkgRes":Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    invoke-virtual {v2}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getStatus()I

    move-result v4

    const/16 v5, 0x14

    if-ne v4, v5, :cond_14b

    .line 631
    const-wide/16 v4, 0x0

    .line 632
    .local v4, "pkgSizeBytes":J
    const-wide/16 v6, 0x0

    .line 634
    .local v6, "pkgSizeBeforeBytes":J
    invoke-virtual {v2}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getDexContainerFileDexoptResults()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_118
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_13e

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;

    .line 635
    .local v9, "dexRes":Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;
    new-instance v10, Ljava/io/File;

    invoke-virtual {v9}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getDexContainerFile()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v10

    .line 636
    .local v10, "dexContainerSize":J
    invoke-virtual {v9}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getSizeBytes()J

    move-result-wide v12

    add-long/2addr v12, v10

    add-long/2addr v4, v12

    .line 637
    invoke-virtual {v9}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getSizeBeforeBytes()J

    move-result-wide v12

    add-long/2addr v12, v10

    add-long/2addr v6, v12

    .line 638
    .end local v9    # "dexRes":Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;
    .end local v10    # "dexContainerSize":J
    goto :goto_118

    .line 639
    :cond_13e
    nop

    .line 640
    invoke-virtual {v2}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getPackageName()Ljava/lang/String;

    move-result-object v10

    .line 639
    const/16 v9, 0x80

    const/4 v15, 0x0

    move-wide v11, v6

    move-wide v13, v4

    invoke-static/range {v9 .. v15}, Lcom/android/internal/util/FrameworkStatsLog;->write(ILjava/lang/String;JJZ)V

    .line 643
    .end local v2    # "pkgRes":Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    .end local v4    # "pkgSizeBytes":J
    .end local v6    # "pkgSizeBeforeBytes":J
    :cond_14b
    goto :goto_f7

    .line 646
    :cond_14c
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 647
    .local v0, "updatedPackages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/art/model/DexoptResult;->getPackageDexoptResults()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_159
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_173

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    .line 648
    .local v4, "pkgRes":Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    invoke-virtual {v4}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->hasUpdatedArtifacts()Z

    move-result v5

    if-eqz v5, :cond_172

    .line 649
    invoke-virtual {v4}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 651
    .end local v4    # "pkgRes":Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    :cond_172
    goto :goto_159

    .line 652
    :cond_173
    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_184

    .line 653
    const-class v2, Lcom/android/server/PinnerService;

    invoke-static {v2}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/PinnerService;

    .line 654
    invoke-virtual {v2, v0, v3}, Lcom/android/server/PinnerService;->update(Landroid/util/ArraySet;Z)V

    .line 656
    :cond_184
    return-void

    .line 626
    .end local v0    # "updatedPackages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :catchall_185
    move-exception v0

    :try_start_186
    monitor-exit v2
    :try_end_187
    .catchall {:try_start_186 .. :try_end_187} :catchall_185

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    nop

    :sswitch_data_18c
    .sparse-switch
        -0x47de9523 -> :sswitch_23
        -0x23098d70 -> :sswitch_19
        -0xc5e4811 -> :sswitch_f
    .end sparse-switch

    :pswitch_data_19a
    .packed-switch 0x0
        :pswitch_32
        :pswitch_32
        :pswitch_32
    .end packed-switch

    :sswitch_data_1a4
    .sparse-switch
        0xa -> :sswitch_57
        0x14 -> :sswitch_54
        0x1e -> :sswitch_51
    .end sparse-switch
.end method
