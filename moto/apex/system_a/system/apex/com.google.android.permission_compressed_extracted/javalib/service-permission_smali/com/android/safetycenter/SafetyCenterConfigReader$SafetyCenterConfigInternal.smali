.class final Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;
.super Ljava/lang/Object;
.source "SafetyCenterConfigReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/SafetyCenterConfigReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SafetyCenterConfigInternal"
.end annotation


# instance fields
.field private final mBroadcasts:Ljava/util/List;

.field private final mConfig:Landroid/safetycenter/config/SafetyCenterConfig;

.field private final mExternalSafetySources:Landroid/util/ArrayMap;

.field private final mLoggableSourcesGroups:Ljava/util/List;


# direct methods
.method static bridge synthetic -$$Nest$mgetBroadcasts(Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->getBroadcasts()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetExternalSafetySources(Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;)Landroid/util/ArrayMap;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->getExternalSafetySources()Landroid/util/ArrayMap;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetLoggableSourcesGroups(Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->getLoggableSourcesGroups()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetSafetyCenterConfig(Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;)Landroid/safetycenter/config/SafetyCenterConfig;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->getSafetyCenterConfig()Landroid/safetycenter/config/SafetyCenterConfig;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smfrom(Landroid/safetycenter/config/SafetyCenterConfig;)Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->from(Landroid/safetycenter/config/SafetyCenterConfig;)Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>(Landroid/safetycenter/config/SafetyCenterConfig;Landroid/util/ArrayMap;Ljava/util/List;Ljava/util/List;)V
    .registers 5

    .line 275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 276
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mConfig:Landroid/safetycenter/config/SafetyCenterConfig;

    .line 277
    iput-object p2, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mExternalSafetySources:Landroid/util/ArrayMap;

    .line 278
    iput-object p3, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mLoggableSourcesGroups:Ljava/util/List;

    .line 279
    iput-object p4, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mBroadcasts:Ljava/util/List;

    return-void
.end method

.method private static extractBroadcasts(Landroid/safetycenter/config/SafetyCenterConfig;)Ljava/util/List;
    .registers 11

    .line 393
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 394
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 396
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetyCenterConfig;->getSafetySourcesGroups()Ljava/util/List;

    move-result-object p0

    const/4 v2, 0x0

    move v3, v2

    .line 397
    :goto_10
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_bf

    .line 398
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/safetycenter/config/SafetySourcesGroup;

    .line 400
    invoke-virtual {v4}, Landroid/safetycenter/config/SafetySourcesGroup;->getSafetySources()Ljava/util/List;

    move-result-object v4

    move v5, v2

    .line 401
    :goto_21
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_bb

    .line 402
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/safetycenter/config/SafetySource;

    .line 404
    invoke-static {v6}, Lcom/android/safetycenter/SafetySources;->isExternal(Landroid/safetycenter/config/SafetySource;)Z

    move-result v7

    if-nez v7, :cond_35

    goto/16 :goto_b7

    .line 408
    :cond_35
    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySource;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;

    if-nez v7, :cond_55

    .line 410
    new-instance v7, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;

    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySource;->getPackageName()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    invoke-direct {v7, v8, v9}, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;-><init>(Ljava/lang/String;Lcom/android/safetycenter/SafetyCenterConfigReader-IA;)V

    .line 411
    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySource;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 412
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 414
    :cond_55
    invoke-static {v7}, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->-$$Nest$fgetmSourceIdsForProfileParent(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;)Ljava/util/List;

    move-result-object v8

    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 415
    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySource;->isRefreshOnPageOpenAllowed()Z

    move-result v8

    if-eqz v8, :cond_71

    .line 416
    invoke-static {v7}, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->-$$Nest$fgetmSourceIdsForProfileParentOnPageOpen(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;)Ljava/util/List;

    move-result-object v8

    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_71
    const/4 v8, 0x1

    .line 419
    invoke-static {v6, v8}, Lcom/android/safetycenter/SafetySources;->supportsProfileType(Landroid/safetycenter/config/SafetySource;I)Z

    move-result v8

    if-eqz v8, :cond_94

    .line 421
    invoke-static {v7}, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->-$$Nest$fgetmSourceIdsForManagedProfiles(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;)Ljava/util/List;

    move-result-object v8

    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 422
    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySource;->isRefreshOnPageOpenAllowed()Z

    move-result v8

    if-eqz v8, :cond_94

    .line 423
    invoke-static {v7}, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->-$$Nest$fgetmSourceIdsForManagedProfilesOnPageOpen(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;)Ljava/util/List;

    move-result-object v8

    .line 424
    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v9

    .line 423
    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_94
    const/4 v8, 0x2

    .line 432
    invoke-static {v6, v8}, Lcom/android/safetycenter/SafetySources;->supportsProfileType(Landroid/safetycenter/config/SafetySource;I)Z

    move-result v8

    if-eqz v8, :cond_b7

    .line 434
    invoke-static {v7}, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->-$$Nest$fgetmSourceIdsForPrivateProfile(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;)Ljava/util/List;

    move-result-object v8

    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 435
    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySource;->isRefreshOnPageOpenAllowed()Z

    move-result v8

    if-eqz v8, :cond_b7

    .line 436
    invoke-static {v7}, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->-$$Nest$fgetmSourceIdsForPrivateProfileOnPageOpen(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;)Ljava/util/List;

    move-result-object v7

    .line 437
    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v6

    .line 436
    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b7
    :goto_b7
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_21

    :cond_bb
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_10

    :cond_bf
    return-object v1
.end method

.method private static extractExternalSafetySources(Landroid/safetycenter/config/SafetyCenterConfig;)Landroid/util/ArrayMap;
    .registers 12

    .line 335
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 337
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetyCenterConfig;->getSafetySourcesGroups()Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x0

    move v2, v1

    .line 338
    :goto_b
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_52

    .line 339
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/safetycenter/config/SafetySourcesGroup;

    .line 341
    invoke-virtual {v3}, Landroid/safetycenter/config/SafetySourcesGroup;->getSafetySources()Ljava/util/List;

    move-result-object v4

    move v5, v1

    .line 342
    :goto_1c
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_4f

    .line 343
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/safetycenter/config/SafetySource;

    .line 345
    invoke-static {v6}, Lcom/android/safetycenter/SafetySources;->isExternal(Landroid/safetycenter/config/SafetySource;)Z

    move-result v7

    if-nez v7, :cond_2f

    goto :goto_4c

    .line 350
    :cond_2f
    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySource;->getType()I

    move-result v7

    const/4 v8, 0x2

    if-ne v7, v8, :cond_3e

    .line 351
    invoke-virtual {v3}, Landroid/safetycenter/config/SafetySourcesGroup;->getType()I

    move-result v7

    const/4 v8, 0x1

    if-ne v7, v8, :cond_3e

    goto :goto_3f

    :cond_3e
    move v8, v1

    .line 356
    :goto_3f
    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v7

    new-instance v9, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;

    const/4 v10, 0x0

    invoke-direct {v9, v6, v8, v10}, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;-><init>(Landroid/safetycenter/config/SafetySource;ZLcom/android/safetycenter/SafetyCenterConfigReader-IA;)V

    .line 355
    invoke-virtual {v0, v7, v9}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_4c
    add-int/lit8 v5, v5, 0x1

    goto :goto_1c

    :cond_4f
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_52
    return-object v0
.end method

.method private static extractLoggableSafetySourcesGroups(Landroid/safetycenter/config/SafetyCenterConfig;)Ljava/util/List;
    .registers 9

    .line 366
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetyCenterConfig;->getSafetySourcesGroups()Ljava/util/List;

    move-result-object p0

    .line 367
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    move v2, v1

    .line 369
    :goto_f
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_50

    .line 370
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/safetycenter/config/SafetySourcesGroup;

    .line 373
    invoke-static {v3}, Lcom/android/safetycenter/SafetySourcesGroups;->copyToBuilderWithoutSources(Landroid/safetycenter/config/SafetySourcesGroup;)Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    move-result-object v4

    .line 374
    invoke-virtual {v3}, Landroid/safetycenter/config/SafetySourcesGroup;->getSafetySources()Ljava/util/List;

    move-result-object v3

    move v5, v1

    .line 375
    :goto_24
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_3c

    .line 376
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/safetycenter/config/SafetySource;

    .line 378
    invoke-static {v6}, Lcom/android/safetycenter/SafetySources;->isLoggable(Landroid/safetycenter/config/SafetySource;)Z

    move-result v7

    if-eqz v7, :cond_39

    .line 379
    invoke-virtual {v4, v6}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;->addSafetySource(Landroid/safetycenter/config/SafetySource;)Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    :cond_39
    add-int/lit8 v5, v5, 0x1

    goto :goto_24

    .line 383
    :cond_3c
    invoke-virtual {v4}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;->build()Landroid/safetycenter/config/SafetySourcesGroup;

    move-result-object v3

    .line 384
    invoke-virtual {v3}, Landroid/safetycenter/config/SafetySourcesGroup;->getSafetySources()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4d

    .line 385
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4d
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_50
    return-object v0
.end method

.method private static from(Landroid/safetycenter/config/SafetyCenterConfig;)Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;
    .registers 5

    .line 326
    new-instance v0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    .line 328
    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->extractExternalSafetySources(Landroid/safetycenter/config/SafetyCenterConfig;)Landroid/util/ArrayMap;

    move-result-object v1

    .line 329
    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->extractLoggableSafetySourcesGroups(Landroid/safetycenter/config/SafetyCenterConfig;)Ljava/util/List;

    move-result-object v2

    .line 330
    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->extractBroadcasts(Landroid/safetycenter/config/SafetyCenterConfig;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;-><init>(Landroid/safetycenter/config/SafetyCenterConfig;Landroid/util/ArrayMap;Ljava/util/List;Ljava/util/List;)V

    return-object v0
.end method

.method private getBroadcasts()Ljava/util/List;
    .registers 1

    .line 295
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mBroadcasts:Ljava/util/List;

    return-object p0
.end method

.method private getExternalSafetySources()Landroid/util/ArrayMap;
    .registers 1

    .line 287
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mExternalSafetySources:Landroid/util/ArrayMap;

    return-object p0
.end method

.method private getLoggableSourcesGroups()Ljava/util/List;
    .registers 1

    .line 291
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mLoggableSourcesGroups:Ljava/util/List;

    return-object p0
.end method

.method private getSafetyCenterConfig()Landroid/safetycenter/config/SafetyCenterConfig;
    .registers 1

    .line 283
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mConfig:Landroid/safetycenter/config/SafetyCenterConfig;

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 301
    :cond_4
    instance-of v0, p1, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 302
    :cond_a
    check-cast p1, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;

    .line 303
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mConfig:Landroid/safetycenter/config/SafetyCenterConfig;

    iget-object p1, p1, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mConfig:Landroid/safetycenter/config/SafetyCenterConfig;

    invoke-virtual {p0, p1}, Landroid/safetycenter/config/SafetyCenterConfig;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 308
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mConfig:Landroid/safetycenter/config/SafetyCenterConfig;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 313
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SafetyCenterConfigInternal{mConfig="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mConfig:Landroid/safetycenter/config/SafetyCenterConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mExternalSafetySources="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mExternalSafetySources:Landroid/util/ArrayMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mLoggableSourcesGroups="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mLoggableSourcesGroups:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mBroadcasts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$SafetyCenterConfigInternal;->mBroadcasts:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
