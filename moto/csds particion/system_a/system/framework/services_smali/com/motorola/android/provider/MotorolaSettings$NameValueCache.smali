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
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation
.end field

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

    .line 0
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

    if-eqz v0, :cond_1c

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

    goto :goto_1c

    .line 501
    .end local v0    # "generationTracker":Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;
    :catchall_1a
    move-exception v0

    goto :goto_1e

    :cond_1c
    :goto_1c
    monitor-exit p0

    .line 502
    return-void

    .line 501
    :goto_1e
    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_1a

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
    if-eqz v11, :cond_4b

    .line 415
    monitor-enter p0

    .line 416
    :try_start_15
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    if-eqz v0, :cond_46

    .line 417
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    invoke-virtual {v0}, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->isGenerationChanged()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 423
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mValues:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    goto :goto_3b

    .line 431
    :catchall_27
    move-exception v0

    goto :goto_49

    .line 424
    :cond_29
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mValues:Landroid/util/ArrayMap;

    invoke-virtual {v0, v8}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 425
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mValues:Landroid/util/ArrayMap;

    invoke-virtual {v0, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    monitor-exit p0

    return-object v0

    .line 427
    :cond_3b
    :goto_3b
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    if-eqz v0, :cond_46

    .line 428
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    invoke-virtual {v0}, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->getCurrentGeneration()I

    move-result v0

    move v2, v0

    .line 431
    :cond_46
    monitor-exit p0

    move v12, v2

    goto :goto_4c

    :goto_49
    monitor-exit p0
    :try_end_4a
    .catchall {:try_start_15 .. :try_end_4a} :catchall_27

    throw v0

    .line 413
    :cond_4b
    move v12, v2

    .line 437
    .end local v2    # "currentGeneration":I
    .local v12, "currentGeneration":I
    :goto_4c
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mProviderHolder:Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;

    move-object/from16 v13, p1

    invoke-virtual {v0, v13}, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;->getProvider(Landroid/content/ContentResolver;)Landroid/content/IContentProvider;

    move-result-object v14

    .line 443
    .local v14, "cp":Landroid/content/IContentProvider;
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mCallGetCommand:Ljava/lang/String;

    const/4 v15, 0x0

    if-eqz v0, :cond_10a

    .line 445
    const/4 v0, 0x0

    .line 446
    .local v0, "args":Landroid/os/Bundle;
    if-nez v11, :cond_6c

    .line 447
    :try_start_5c
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    move-object v0, v2

    .line 448
    const-string v2, "_user"

    invoke-virtual {v0, v2, v9}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    move-object v2, v0

    goto :goto_6d

    .line 520
    .end local v0    # "args":Landroid/os/Bundle;
    :catch_69
    move-exception v0

    goto/16 :goto_10a

    .line 446
    .restart local v0    # "args":Landroid/os/Bundle;
    :cond_6c
    move-object v2, v0

    .line 450
    .end local v0    # "args":Landroid/os/Bundle;
    .local v2, "args":Landroid/os/Bundle;
    :goto_6d
    const/4 v3, 0x0

    .line 451
    .local v3, "needsGenerationTracker":Z
    monitor-enter p0
    :try_end_6f
    .catch Landroid/os/RemoteException; {:try_start_5c .. :try_end_6f} :catch_69

    .line 452
    if-eqz v11, :cond_8c

    :try_start_71
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    if-nez v0, :cond_8c

    .line 453
    const/4 v3, 0x1

    .line 454
    if-nez v2, :cond_82

    .line 455
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v2, v0

    goto :goto_82

    .line 464
    :catchall_7f
    move-exception v0

    goto/16 :goto_108

    .line 457
    :cond_82
    :goto_82
    const-string v0, "_track_generation"

    invoke-virtual {v2, v0, v15}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_87
    .catchall {:try_start_71 .. :try_end_87} :catchall_7f

    move-object/from16 v16, v2

    move/from16 v17, v3

    goto :goto_90

    .line 464
    :cond_8c
    move-object/from16 v16, v2

    move/from16 v17, v3

    .end local v2    # "args":Landroid/os/Bundle;
    .end local v3    # "needsGenerationTracker":Z
    .local v16, "args":Landroid/os/Bundle;
    .local v17, "needsGenerationTracker":Z
    :goto_90
    :try_start_90
    monitor-exit p0
    :try_end_91
    .catchall {:try_start_90 .. :try_end_91} :catchall_103

    .line 465
    :try_start_91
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
    if-eqz v2, :cond_101

    .line 468
    const-string v0, "value"

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    .line 470
    .local v3, "value":Ljava/lang/String;
    if-eqz v11, :cond_100

    .line 471
    monitor-enter p0
    :try_end_b7
    .catch Landroid/os/RemoteException; {:try_start_91 .. :try_end_b7} :catch_69

    .line 472
    if-eqz v17, :cond_eb

    .line 473
    :try_start_b9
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
    if-eqz v0, :cond_eb

    if-ltz v4, :cond_eb

    .line 478
    const-string v5, "_generation"

    invoke-virtual {v2, v5, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 486
    .local v5, "generation":I
    iget-object v6, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    if-eqz v6, :cond_de

    .line 487
    iget-object v6, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    invoke-virtual {v6}, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->destroy()V

    goto :goto_de

    .line 510
    .end local v0    # "array":Landroid/util/MemoryIntArray;
    .end local v4    # "index":I
    .end local v5    # "generation":I
    :catchall_dc
    move-exception v0

    goto :goto_fe

    .line 489
    .restart local v0    # "array":Landroid/util/MemoryIntArray;
    .restart local v4    # "index":I
    .restart local v5    # "generation":I
    :cond_de
    :goto_de
    new-instance v6, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    new-instance v7, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache$$ExternalSyntheticLambda0;

    invoke-direct {v7, v1}, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;)V

    invoke-direct {v6, v0, v4, v5, v7}, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;-><init>(Landroid/util/MemoryIntArray;IILjava/lang/Runnable;)V

    iput-object v6, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    .line 503
    move v12, v5

    .line 506
    .end local v0    # "array":Landroid/util/MemoryIntArray;
    .end local v4    # "index":I
    .end local v5    # "generation":I
    :cond_eb
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    if-eqz v0, :cond_fc

    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    .line 507
    invoke-virtual {v0}, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->getCurrentGeneration()I

    move-result v0

    if-ne v12, v0, :cond_fc

    .line 508
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mValues:Landroid/util/ArrayMap;

    invoke-virtual {v0, v8, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    :cond_fc
    monitor-exit p0

    goto :goto_100

    :goto_fe
    monitor-exit p0
    :try_end_ff
    .catchall {:try_start_b9 .. :try_end_ff} :catchall_dc

    .end local v11    # "isSelf":Z
    .end local v12    # "currentGeneration":I
    .end local v14    # "cp":Landroid/content/IContentProvider;
    .end local p0    # "this":Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;
    .end local p1    # "cr":Landroid/content/ContentResolver;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "userHandle":I
    :try_start_ff
    throw v0
    :try_end_100
    .catch Landroid/os/RemoteException; {:try_start_ff .. :try_end_100} :catch_69

    .line 516
    .restart local v11    # "isSelf":Z
    .restart local v12    # "currentGeneration":I
    .restart local v14    # "cp":Landroid/content/IContentProvider;
    .restart local p0    # "this":Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;
    .restart local p1    # "cr":Landroid/content/ContentResolver;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "userHandle":I
    :cond_100
    :goto_100
    return-object v3

    .line 467
    .end local v3    # "value":Ljava/lang/String;
    :cond_101
    nop

    .line 523
    .end local v2    # "b":Landroid/os/Bundle;
    .end local v16    # "args":Landroid/os/Bundle;
    .end local v17    # "needsGenerationTracker":Z
    goto :goto_10a

    .line 464
    .restart local v16    # "args":Landroid/os/Bundle;
    .restart local v17    # "needsGenerationTracker":Z
    :catchall_103
    move-exception v0

    move-object/from16 v2, v16

    move/from16 v3, v17

    .end local v16    # "args":Landroid/os/Bundle;
    .end local v17    # "needsGenerationTracker":Z
    .local v2, "args":Landroid/os/Bundle;
    .local v3, "needsGenerationTracker":Z
    :goto_108
    :try_start_108
    monitor-exit p0
    :try_end_109
    .catchall {:try_start_108 .. :try_end_109} :catchall_7f

    .end local v11    # "isSelf":Z
    .end local v12    # "currentGeneration":I
    .end local v14    # "cp":Landroid/content/IContentProvider;
    .end local p0    # "this":Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;
    .end local p1    # "cr":Landroid/content/ContentResolver;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "userHandle":I
    :try_start_109
    throw v0
    :try_end_10a
    .catch Landroid/os/RemoteException; {:try_start_109 .. :try_end_10a} :catch_69

    .line 526
    .end local v2    # "args":Landroid/os/Bundle;
    .end local v3    # "needsGenerationTracker":Z
    .restart local v11    # "isSelf":Z
    .restart local v12    # "currentGeneration":I
    .restart local v14    # "cp":Landroid/content/IContentProvider;
    .restart local p0    # "this":Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;
    .restart local p1    # "cr":Landroid/content/ContentResolver;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "userHandle":I
    :cond_10a
    :goto_10a
    const/16 v16, 0x0

    .line 528
    .local v16, "c":Landroid/database/Cursor;
    :try_start_10c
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
    :try_end_124
    .catch Landroid/os/RemoteException; {:try_start_10c .. :try_end_124} :catch_182
    .catchall {:try_start_10c .. :try_end_124} :catchall_180

    move-object v2, v0

    .line 532
    .end local v16    # "c":Landroid/database/Cursor;
    .local v2, "c":Landroid/database/Cursor;
    if-nez v2, :cond_156

    .line 533
    :try_start_127
    const-string v0, "MotorolaSettings"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Can\'t get key "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mUri:Landroid/net/Uri;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_147
    .catch Landroid/os/RemoteException; {:try_start_127 .. :try_end_147} :catch_152
    .catchall {:try_start_127 .. :try_end_147} :catchall_14e

    .line 534
    nop

    .line 553
    if-eqz v2, :cond_14d

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 534
    :cond_14d
    return-object v15

    .line 553
    .end local v6    # "queryArgs":Landroid/os/Bundle;
    :catchall_14e
    move-exception v0

    move-object/from16 v16, v2

    goto :goto_1ab

    .line 549
    :catch_152
    move-exception v0

    move-object/from16 v16, v2

    goto :goto_183

    .line 537
    .restart local v6    # "queryArgs":Landroid/os/Bundle;
    :cond_156
    :try_start_156
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_161

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_162

    :cond_161
    move-object v0, v15

    :goto_162
    move-object v3, v0

    .line 538
    .local v3, "value":Ljava/lang/String;
    monitor-enter p0
    :try_end_164
    .catch Landroid/os/RemoteException; {:try_start_156 .. :try_end_164} :catch_152
    .catchall {:try_start_156 .. :try_end_164} :catchall_14e

    .line 539
    :try_start_164
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    if-eqz v0, :cond_178

    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mGenerationTracker:Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;

    .line 540
    invoke-virtual {v0}, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->getCurrentGeneration()I

    move-result v0

    if-ne v12, v0, :cond_178

    .line 541
    iget-object v0, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mValues:Landroid/util/ArrayMap;

    invoke-virtual {v0, v8, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_178

    .line 543
    :catchall_176
    move-exception v0

    goto :goto_17e

    :cond_178
    :goto_178
    monitor-exit p0
    :try_end_179
    .catchall {:try_start_164 .. :try_end_179} :catchall_176

    .line 548
    nop

    .line 553
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 548
    return-object v3

    .line 543
    :goto_17e
    :try_start_17e
    monitor-exit p0
    :try_end_17f
    .catchall {:try_start_17e .. :try_end_17f} :catchall_176

    .end local v2    # "c":Landroid/database/Cursor;
    .end local v11    # "isSelf":Z
    .end local v12    # "currentGeneration":I
    .end local v14    # "cp":Landroid/content/IContentProvider;
    .end local p0    # "this":Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;
    .end local p1    # "cr":Landroid/content/ContentResolver;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "userHandle":I
    :try_start_17f
    throw v0
    :try_end_180
    .catch Landroid/os/RemoteException; {:try_start_17f .. :try_end_180} :catch_152
    .catchall {:try_start_17f .. :try_end_180} :catchall_14e

    .line 553
    .end local v3    # "value":Ljava/lang/String;
    .end local v6    # "queryArgs":Landroid/os/Bundle;
    .restart local v11    # "isSelf":Z
    .restart local v12    # "currentGeneration":I
    .restart local v14    # "cp":Landroid/content/IContentProvider;
    .restart local v16    # "c":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;
    .restart local p1    # "cr":Landroid/content/ContentResolver;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "userHandle":I
    :catchall_180
    move-exception v0

    goto :goto_1ab

    .line 549
    :catch_182
    move-exception v0

    :goto_183
    nop

    .line 550
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_184
    const-string v2, "MotorolaSettings"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Can\'t get key "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mUri:Landroid/net/Uri;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1a4
    .catchall {:try_start_184 .. :try_end_1a4} :catchall_180

    .line 551
    nop

    .line 553
    if-eqz v16, :cond_1aa

    invoke-interface/range {v16 .. v16}, Landroid/database/Cursor;->close()V

    .line 551
    :cond_1aa
    return-object v15

    .line 553
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1ab
    if-eqz v16, :cond_1b0

    invoke-interface/range {v16 .. v16}, Landroid/database/Cursor;->close()V

    .line 554
    :cond_1b0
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
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_11} :catch_a5

    move-object/from16 v12, p3

    :try_start_13
    invoke-virtual {v0, v2, v12}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    const-string v2, "_user"
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_18} :catch_9f

    move/from16 v13, p6

    :try_start_1a
    invoke-virtual {v0, v2, v13}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 384
    if-eqz v9, :cond_2a

    .line 385
    const-string v2, "_tag"

    invoke-virtual {v0, v2, v9}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2a

    .line 403
    .end local v0    # "arg":Landroid/os/Bundle;
    :catch_25
    move-exception v0

    move-object/from16 v15, p1

    goto/16 :goto_ab

    .line 387
    .restart local v0    # "arg":Landroid/os/Bundle;
    :cond_2a
    :goto_2a
    const/4 v14, 0x1

    if-eqz p5, :cond_32

    .line 388
    const-string v2, "_make_default"

    invoke-virtual {v0, v2, v14}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 391
    :cond_32
    sget-boolean v2, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz v2, :cond_7d

    .line 392
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v2

    .line 393
    .local v2, "application":Landroid/app/Application;
    if-eqz v2, :cond_41

    .line 394
    invoke-virtual {v2}, Landroid/app/Application;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    goto :goto_43

    :cond_41
    const-string v3, ""

    :goto_43
    nop

    .line 395
    .local v3, "opPackageName":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Set key "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " with arg: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mUri:Landroid/net/Uri;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " by ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ") callers="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 397
    const/4 v5, 0x5

    invoke-static {v5}, Landroid/os/Debug;->getCallers(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 395
    invoke-static {v11, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    .end local v2    # "application":Landroid/app/Application;
    .end local v3    # "opPackageName":Ljava/lang/String;
    :cond_7d
    iget-object v2, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mProviderHolder:Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;
    :try_end_7f
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_7f} :catch_25

    move-object/from16 v15, p1

    :try_start_81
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
    :try_end_9b
    .catch Landroid/os/RemoteException; {:try_start_81 .. :try_end_9b} :catch_9d

    .line 406
    nop

    .line 407
    .end local v0    # "arg":Landroid/os/Bundle;
    .end local v2    # "cp":Landroid/content/IContentProvider;
    return v14

    .line 403
    :catch_9d
    move-exception v0

    goto :goto_ab

    :catch_9f
    move-exception v0

    move-object/from16 v15, p1

    :goto_a2
    move/from16 v13, p6

    goto :goto_ab

    :catch_a5
    move-exception v0

    move-object/from16 v15, p1

    move-object/from16 v12, p3

    goto :goto_a2

    :goto_ab
    nop

    .line 404
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t set key "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->mUri:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 405
    const/4 v2, 0x0

    return v2
.end method
