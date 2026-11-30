.class Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;
.super Ljava/lang/Object;
.source "MotorolaSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/provider/MotorolaSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NameValueCache"
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final NAME_EQ_PLACEHOLDER:Ljava/lang/String; = "name=?"

.field private static final SELECT_VALUE_PROJECTION:[Ljava/lang/String;


# instance fields
.field private final mCallGetCommand:Ljava/lang/String;

.field private final mCallListCommand:Ljava/lang/String;

.field private final mCallSetAllCommand:Ljava/lang/String;

.field private final mCallSetCommand:Ljava/lang/String;

.field private mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

.field private final mProviderHolder:Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;

.field private final mUri:Landroid/net/Uri;

.field private final mValues:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$rd6W-WEsLMmMkFbQ7O9TnF7uV3w(Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;)V
    .registers 1

    invoke-direct {p0}, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->lambda$getStringForUser$0()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 341
    const-string v0, "value"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->SELECT_VALUE_PROJECTION:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;)V
    .registers 12
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "getCommand"    # Ljava/lang/String;
    .param p3, "setCommand"    # Ljava/lang/String;
    .param p4, "providerHolder"    # Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;

    .line 365
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;-><init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;)V

    .line 366
    return-void
.end method

.method constructor <init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;)V
    .registers 8
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "getCommand"    # Ljava/lang/String;
    .param p3, "setCommand"    # Ljava/lang/String;
    .param p4, "listCommand"    # Ljava/lang/String;
    .param p5, "setAllCommand"    # Ljava/lang/String;
    .param p6, "providerHolder"    # Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;

    .line 369
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 348
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mValues:Landroid/util/ArrayMap;

    .line 370
    iput-object p1, p0, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mUri:Landroid/net/Uri;

    .line 371
    iput-object p2, p0, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mCallGetCommand:Ljava/lang/String;

    .line 372
    iput-object p3, p0, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mCallSetCommand:Ljava/lang/String;

    .line 373
    iput-object p4, p0, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mCallListCommand:Ljava/lang/String;

    .line 374
    iput-object p5, p0, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mCallSetAllCommand:Ljava/lang/String;

    .line 375
    iput-object p6, p0, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mProviderHolder:Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;

    .line 376
    return-void
.end method

.method private synthetic lambda$getStringForUser$0()V
    .registers 3

    .line 491
    monitor-enter p0

    .line 492
    :try_start_1
    const-string v0, "MotorolaSettings"

    const-string v1, "Error accessing generation tracker - removing"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    iget-object v0, p0, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    if-eqz v0, :cond_19

    .line 495
    iget-object v0, p0, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    .line 497
    .local v0, "generationTracker":Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    .line 498
    invoke-virtual {v0}, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->destroy()V

    .line 499
    iget-object v1, p0, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mValues:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 501
    .end local v0    # "generationTracker":Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;
    :cond_19
    monitor-exit p0

    .line 502
    return-void

    .line 501
    :catchall_1b
    move-exception v0

    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1b

    throw v0
.end method


# virtual methods
.method public getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;
    .registers 22
    .param p1, "cr"    # Landroid/content/ContentResolver;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "userHandle"    # I

    .line 411
    move-object/from16 v1, p0

    move-object/from16 v8, p2

    move/from16 v9, p3

    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v0

    const/4 v10, 0x0

    if-ne v9, v0, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    move v0, v10

    :goto_10
    move v11, v0

    .line 412
    .local v11, "isSelf":Z
    const/4 v2, -0x1

    .line 413
    .local v2, "currentGeneration":I
    if-eqz v11, :cond_4a

    .line 415
    monitor-enter p0

    .line 416
    :try_start_15
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    if-eqz v0, :cond_44

    .line 417
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    invoke-virtual {v0}, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->isGenerationChanged()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 423
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mValues:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    goto :goto_39

    .line 424
    :cond_27
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mValues:Landroid/util/ArrayMap;

    invoke-virtual {v0, v8}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 425
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mValues:Landroid/util/ArrayMap;

    invoke-virtual {v0, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    monitor-exit p0

    return-object v0

    .line 427
    :cond_39
    :goto_39
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    if-eqz v0, :cond_44

    .line 428
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    invoke-virtual {v0}, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->getCurrentGeneration()I

    move-result v0

    move v2, v0

    .line 431
    :cond_44
    monitor-exit p0

    move v12, v2

    goto :goto_4b

    :catchall_47
    move-exception v0

    monitor-exit p0
    :try_end_49
    .catchall {:try_start_15 .. :try_end_49} :catchall_47

    throw v0

    .line 413
    :cond_4a
    move v12, v2

    .line 437
    .end local v2    # "currentGeneration":I
    .local v12, "currentGeneration":I
    :goto_4b
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mProviderHolder:Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;

    move-object/from16 v13, p1

    invoke-virtual {v0, v13}, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;->getProvider(Landroid/content/ContentResolver;)Landroid/content/IContentProvider;

    move-result-object v14

    .line 443
    .local v14, "cp":Landroid/content/IContentProvider;
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mCallGetCommand:Ljava/lang/String;

    const/4 v15, 0x0

    if-eqz v0, :cond_104

    .line 445
    const/4 v0, 0x0

    .line 446
    .local v0, "args":Landroid/os/Bundle;
    if-nez v11, :cond_68

    .line 447
    :try_start_5b
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    move-object v0, v2

    .line 448
    const-string v2, "_user"

    invoke-virtual {v0, v2, v9}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    move-object v2, v0

    goto :goto_69

    .line 446
    :cond_68
    move-object v2, v0

    .line 450
    .end local v0    # "args":Landroid/os/Bundle;
    .local v2, "args":Landroid/os/Bundle;
    :goto_69
    const/4 v3, 0x0

    .line 451
    .local v3, "needsGenerationTracker":Z
    monitor-enter p0
    :try_end_6b
    .catch Landroid/os/RemoteException; {:try_start_5b .. :try_end_6b} :catch_103

    .line 452
    if-eqz v11, :cond_87

    :try_start_6d
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    if-nez v0, :cond_87

    .line 453
    const/4 v3, 0x1

    .line 454
    if-nez v2, :cond_7a

    .line 455
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v2, v0

    .line 457
    :cond_7a
    const-string v0, "_track_generation"

    invoke-virtual {v2, v0, v15}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7f
    .catchall {:try_start_6d .. :try_end_7f} :catchall_84

    move-object/from16 v16, v2

    move/from16 v17, v3

    goto :goto_8b

    .line 464
    :catchall_84
    move-exception v0

    goto/16 :goto_101

    :cond_87
    move-object/from16 v16, v2

    move/from16 v17, v3

    .end local v2    # "args":Landroid/os/Bundle;
    .end local v3    # "needsGenerationTracker":Z
    .local v16, "args":Landroid/os/Bundle;
    .local v17, "needsGenerationTracker":Z
    :goto_8b
    :try_start_8b
    monitor-exit p0
    :try_end_8c
    .catchall {:try_start_8b .. :try_end_8c} :catchall_fc

    .line 465
    :try_start_8c
    invoke-virtual/range {p1 .. p1}, Landroid/content/ContentResolver;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v3

    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mProviderHolder:Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;

    invoke-static {v0}, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;->-$$Nest$fgetmUri(Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;)Landroid/net/Uri;

    move-result-object v0

    .line 466
    invoke-virtual {v0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mCallGetCommand:Ljava/lang/String;

    .line 465
    move-object v2, v14

    move-object/from16 v6, p2

    move-object/from16 v7, v16

    invoke-interface/range {v2 .. v7}, Landroid/content/IContentProvider;->call(Landroid/content/AttributionSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    move-object v2, v0

    .line 467
    .local v2, "b":Landroid/os/Bundle;
    if-eqz v2, :cond_fb

    .line 468
    const-string v0, "value"

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    .line 470
    .local v3, "value":Ljava/lang/String;
    if-eqz v11, :cond_fa

    .line 471
    monitor-enter p0
    :try_end_b2
    .catch Landroid/os/RemoteException; {:try_start_8c .. :try_end_b2} :catch_103

    .line 472
    if-eqz v17, :cond_e4

    .line 473
    :try_start_b4
    const-string v0, "_track_generation"

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/util/MemoryIntArray;

    .line 475
    .local v0, "array":Landroid/util/MemoryIntArray;
    const-string v4, "_generation_index"

    const/4 v5, -0x1

    invoke-virtual {v2, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 477
    .local v4, "index":I
    if-eqz v0, :cond_e4

    if-ltz v4, :cond_e4

    .line 478
    const-string v5, "_generation"

    invoke-virtual {v2, v5, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 486
    .local v5, "generation":I
    iget-object v6, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    if-eqz v6, :cond_d6

    .line 487
    iget-object v6, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    invoke-virtual {v6}, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->destroy()V

    .line 489
    :cond_d6
    new-instance v6, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    new-instance v7, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache$$ExternalSyntheticLambda0;

    invoke-direct {v7, v1}, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;)V

    invoke-direct {v6, v0, v4, v5, v7}, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;-><init>(Landroid/util/MemoryIntArray;IILjava/lang/Runnable;)V

    iput-object v6, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    .line 503
    move v6, v5

    move v12, v6

    .line 506
    .end local v0    # "array":Landroid/util/MemoryIntArray;
    .end local v4    # "index":I
    .end local v5    # "generation":I
    :cond_e4
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    if-eqz v0, :cond_f5

    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    .line 507
    invoke-virtual {v0}, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->getCurrentGeneration()I

    move-result v0

    if-ne v12, v0, :cond_f5

    .line 508
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mValues:Landroid/util/ArrayMap;

    invoke-virtual {v0, v8, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    :cond_f5
    monitor-exit p0

    goto :goto_fa

    :catchall_f7
    move-exception v0

    monitor-exit p0
    :try_end_f9
    .catchall {:try_start_b4 .. :try_end_f9} :catchall_f7

    .end local v11    # "isSelf":Z
    .end local v12    # "currentGeneration":I
    .end local v14    # "cp":Landroid/content/IContentProvider;
    .end local p0    # "this":Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;
    .end local p1    # "cr":Landroid/content/ContentResolver;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "userHandle":I
    :try_start_f9
    throw v0
    :try_end_fa
    .catch Landroid/os/RemoteException; {:try_start_f9 .. :try_end_fa} :catch_103

    .line 516
    .restart local v11    # "isSelf":Z
    .restart local v12    # "currentGeneration":I
    .restart local v14    # "cp":Landroid/content/IContentProvider;
    .restart local p0    # "this":Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;
    .restart local p1    # "cr":Landroid/content/ContentResolver;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "userHandle":I
    :cond_fa
    :goto_fa
    return-object v3

    .line 523
    .end local v2    # "b":Landroid/os/Bundle;
    .end local v3    # "value":Ljava/lang/String;
    .end local v16    # "args":Landroid/os/Bundle;
    .end local v17    # "needsGenerationTracker":Z
    :cond_fb
    goto :goto_104

    .line 464
    .restart local v16    # "args":Landroid/os/Bundle;
    .restart local v17    # "needsGenerationTracker":Z
    :catchall_fc
    move-exception v0

    move-object/from16 v2, v16

    move/from16 v3, v17

    .end local v16    # "args":Landroid/os/Bundle;
    .end local v17    # "needsGenerationTracker":Z
    .local v2, "args":Landroid/os/Bundle;
    .local v3, "needsGenerationTracker":Z
    :goto_101
    :try_start_101
    monitor-exit p0
    :try_end_102
    .catchall {:try_start_101 .. :try_end_102} :catchall_84

    .end local v11    # "isSelf":Z
    .end local v12    # "currentGeneration":I
    .end local v14    # "cp":Landroid/content/IContentProvider;
    .end local p0    # "this":Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;
    .end local p1    # "cr":Landroid/content/ContentResolver;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "userHandle":I
    :try_start_102
    throw v0
    :try_end_103
    .catch Landroid/os/RemoteException; {:try_start_102 .. :try_end_103} :catch_103

    .line 520
    .end local v2    # "args":Landroid/os/Bundle;
    .end local v3    # "needsGenerationTracker":Z
    .restart local v11    # "isSelf":Z
    .restart local v12    # "currentGeneration":I
    .restart local v14    # "cp":Landroid/content/IContentProvider;
    .restart local p0    # "this":Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;
    .restart local p1    # "cr":Landroid/content/ContentResolver;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "userHandle":I
    :catch_103
    move-exception v0

    .line 526
    :cond_104
    :goto_104
    const/16 v16, 0x0

    .line 528
    .local v16, "c":Landroid/database/Cursor;
    :try_start_106
    const-string v0, "name=?"

    filled-new-array/range {p2 .. p2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v15}, Landroid/content/ContentResolver;->createSqlQueryBundle(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    .line 530
    .local v6, "queryArgs":Landroid/os/Bundle;
    invoke-virtual/range {p1 .. p1}, Landroid/content/ContentResolver;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v3

    iget-object v4, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mUri:Landroid/net/Uri;

    sget-object v5, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->SELECT_VALUE_PROJECTION:[Ljava/lang/String;

    const/4 v7, 0x0

    move-object v2, v14

    invoke-interface/range {v2 .. v7}, Landroid/content/IContentProvider;->query(Landroid/content/AttributionSource;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_11e
    .catch Landroid/os/RemoteException; {:try_start_106 .. :try_end_11e} :catch_180
    .catchall {:try_start_106 .. :try_end_11e} :catchall_17e

    move-object v2, v0

    .line 532
    .end local v16    # "c":Landroid/database/Cursor;
    .local v2, "c":Landroid/database/Cursor;
    if-nez v2, :cond_14c

    .line 533
    :try_start_121
    const-string v0, "MotorolaSettings"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Can\'t get key "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mUri:Landroid/net/Uri;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_145
    .catch Landroid/os/RemoteException; {:try_start_121 .. :try_end_145} :catch_17a
    .catchall {:try_start_121 .. :try_end_145} :catchall_176

    .line 534
    nop

    .line 553
    if-eqz v2, :cond_14b

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 534
    :cond_14b
    return-object v15

    .line 537
    :cond_14c
    :try_start_14c
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_157

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_158

    :cond_157
    move-object v0, v15

    :goto_158
    move-object v3, v0

    .line 538
    .local v3, "value":Ljava/lang/String;
    monitor-enter p0
    :try_end_15a
    .catch Landroid/os/RemoteException; {:try_start_14c .. :try_end_15a} :catch_17a
    .catchall {:try_start_14c .. :try_end_15a} :catchall_176

    .line 539
    :try_start_15a
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    if-eqz v0, :cond_16b

    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    .line 540
    invoke-virtual {v0}, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->getCurrentGeneration()I

    move-result v0

    if-ne v12, v0, :cond_16b

    .line 541
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mValues:Landroid/util/ArrayMap;

    invoke-virtual {v0, v8, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    :cond_16b
    monitor-exit p0
    :try_end_16c
    .catchall {:try_start_15a .. :try_end_16c} :catchall_173

    .line 548
    nop

    .line 553
    if-eqz v2, :cond_172

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 548
    :cond_172
    return-object v3

    .line 543
    :catchall_173
    move-exception v0

    :try_start_174
    monitor-exit p0
    :try_end_175
    .catchall {:try_start_174 .. :try_end_175} :catchall_173

    .end local v2    # "c":Landroid/database/Cursor;
    .end local v11    # "isSelf":Z
    .end local v12    # "currentGeneration":I
    .end local v14    # "cp":Landroid/content/IContentProvider;
    .end local p0    # "this":Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;
    .end local p1    # "cr":Landroid/content/ContentResolver;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "userHandle":I
    :try_start_175
    throw v0
    :try_end_176
    .catch Landroid/os/RemoteException; {:try_start_175 .. :try_end_176} :catch_17a
    .catchall {:try_start_175 .. :try_end_176} :catchall_176

    .line 553
    .end local v3    # "value":Ljava/lang/String;
    .end local v6    # "queryArgs":Landroid/os/Bundle;
    .restart local v2    # "c":Landroid/database/Cursor;
    .restart local v11    # "isSelf":Z
    .restart local v12    # "currentGeneration":I
    .restart local v14    # "cp":Landroid/content/IContentProvider;
    .restart local p0    # "this":Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;
    .restart local p1    # "cr":Landroid/content/ContentResolver;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "userHandle":I
    :catchall_176
    move-exception v0

    move-object/from16 v16, v2

    goto :goto_1ac

    .line 549
    :catch_17a
    move-exception v0

    move-object/from16 v16, v2

    goto :goto_181

    .line 553
    .end local v2    # "c":Landroid/database/Cursor;
    .restart local v16    # "c":Landroid/database/Cursor;
    :catchall_17e
    move-exception v0

    goto :goto_1ac

    .line 549
    :catch_180
    move-exception v0

    .line 550
    .local v0, "e":Landroid/os/RemoteException;
    :goto_181
    :try_start_181
    const-string v2, "MotorolaSettings"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Can\'t get key "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mUri:Landroid/net/Uri;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1a5
    .catchall {:try_start_181 .. :try_end_1a5} :catchall_17e

    .line 551
    nop

    .line 553
    if-eqz v16, :cond_1ab

    invoke-interface/range {v16 .. v16}, Landroid/database/Cursor;->close()V

    .line 551
    :cond_1ab
    return-object v15

    .line 553
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1ac
    if-eqz v16, :cond_1b1

    invoke-interface/range {v16 .. v16}, Landroid/database/Cursor;->close()V

    .line 554
    :cond_1b1
    throw v0
.end method

.method public putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)Z
    .registers 23
    .param p1, "cr"    # Landroid/content/ContentResolver;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/String;
    .param p4, "tag"    # Ljava/lang/String;
    .param p5, "makeDefault"    # Z
    .param p6, "userHandle"    # I

    .line 381
    move-object/from16 v1, p0

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    const-string v10, " in "

    const-string v11, "MotorolaSettings"

    :try_start_a
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 382
    .local v0, "arg":Landroid/os/Bundle;
    const-string v2, "value"
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_11} :catch_aa

    move-object/from16 v12, p3

    :try_start_13
    invoke-virtual {v0, v2, v12}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    const-string v2, "_user"
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_18} :catch_a6

    move/from16 v13, p6

    :try_start_1a
    invoke-virtual {v0, v2, v13}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 384
    if-eqz v9, :cond_24

    .line 385
    const-string v2, "_tag"

    invoke-virtual {v0, v2, v9}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 387
    :cond_24
    const/4 v14, 0x1

    if-eqz p5, :cond_2c

    .line 388
    const-string v2, "_make_default"

    invoke-virtual {v0, v2, v14}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 391
    :cond_2c
    sget-boolean v2, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz v2, :cond_80

    .line 392
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v2

    .line 393
    .local v2, "application":Landroid/app/Application;
    if-eqz v2, :cond_3b

    .line 394
    invoke-virtual {v2}, Landroid/app/Application;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    goto :goto_3d

    :cond_3b
    const-string v3, ""

    .line 395
    .local v3, "opPackageName":Ljava/lang/String;
    :goto_3d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Set key "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " with arg: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mUri:Landroid/net/Uri;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " by ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ") callers="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 397
    const/4 v5, 0x5

    invoke-static {v5}, Landroid/os/Debug;->getCallers(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 395
    invoke-static {v11, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    .end local v2    # "application":Landroid/app/Application;
    .end local v3    # "opPackageName":Ljava/lang/String;
    :cond_80
    iget-object v2, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mProviderHolder:Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;
    :try_end_82
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_82} :catch_a2

    move-object/from16 v15, p1

    :try_start_84
    invoke-virtual {v2, v15}, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;->getProvider(Landroid/content/ContentResolver;)Landroid/content/IContentProvider;

    move-result-object v2

    .line 401
    .local v2, "cp":Landroid/content/IContentProvider;
    invoke-virtual/range {p1 .. p1}, Landroid/content/ContentResolver;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v3

    iget-object v4, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mProviderHolder:Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;

    invoke-static {v4}, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;->-$$Nest$fgetmUri(Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;)Landroid/net/Uri;

    move-result-object v4

    .line 402
    invoke-virtual {v4}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mCallSetCommand:Ljava/lang/String;

    .line 401
    move-object/from16 v6, p2

    move-object v7, v0

    invoke-interface/range {v2 .. v7}, Landroid/content/IContentProvider;->call(Landroid/content/AttributionSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_9e
    .catch Landroid/os/RemoteException; {:try_start_84 .. :try_end_9e} :catch_a0

    .line 406
    nop

    .line 407
    .end local v0    # "arg":Landroid/os/Bundle;
    .end local v2    # "cp":Landroid/content/IContentProvider;
    return v14

    .line 403
    :catch_a0
    move-exception v0

    goto :goto_b1

    :catch_a2
    move-exception v0

    move-object/from16 v15, p1

    goto :goto_b1

    :catch_a6
    move-exception v0

    move-object/from16 v15, p1

    goto :goto_af

    :catch_aa
    move-exception v0

    move-object/from16 v15, p1

    move-object/from16 v12, p3

    :goto_af
    move/from16 v13, p6

    .line 404
    .local v0, "e":Landroid/os/RemoteException;
    :goto_b1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t set key "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mUri:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 405
    const/4 v2, 0x0

    return v2
.end method
