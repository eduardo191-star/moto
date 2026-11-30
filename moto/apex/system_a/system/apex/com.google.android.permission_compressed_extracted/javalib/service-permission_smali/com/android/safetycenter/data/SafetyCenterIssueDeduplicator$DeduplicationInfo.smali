.class final Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;
.super Ljava/lang/Object;
.source "SafetyCenterIssueDeduplicator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DeduplicationInfo"
.end annotation


# instance fields
.field private final mDeduplicatedIssues:Ljava/util/List;

.field private final mFilteredOutDuplicates:Ljava/util/List;

.field private final mIssueToGroup:Ljava/util/Map;

.field private final mIssueToSourceIds:Ljava/util/Map;


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V
    .registers 5

    .line 396
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 397
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mDeduplicatedIssues:Ljava/util/List;

    .line 398
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mFilteredOutDuplicates:Ljava/util/List;

    .line 399
    invoke-static {p3}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mIssueToGroup:Ljava/util/Map;

    .line 400
    invoke-static {p4}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mIssueToSourceIds:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 450
    :cond_4
    instance-of v1, p1, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 451
    :cond_a
    check-cast p1, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    .line 452
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mDeduplicatedIssues:Ljava/util/List;

    iget-object v3, p1, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mDeduplicatedIssues:Ljava/util/List;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mFilteredOutDuplicates:Ljava/util/List;

    iget-object v3, p1, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mFilteredOutDuplicates:Ljava/util/List;

    .line 453
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mIssueToGroup:Ljava/util/Map;

    iget-object v3, p1, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mIssueToGroup:Ljava/util/Map;

    .line 454
    invoke-interface {v1, v3}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mIssueToSourceIds:Ljava/util/Map;

    iget-object p1, p1, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mIssueToSourceIds:Ljava/util/Map;

    .line 455
    invoke-interface {p0, p1}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_35

    return v0

    :cond_35
    return v2
.end method

.method getDeduplicatedIssues()Ljava/util/List;
    .registers 1

    .line 429
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mDeduplicatedIssues:Ljava/util/List;

    return-object p0
.end method

.method getFilteredOutDuplicateIssues()Ljava/util/List;
    .registers 1

    .line 409
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mFilteredOutDuplicates:Ljava/util/List;

    return-object p0
.end method

.method getIssueToGroupMapping()Ljava/util/Map;
    .registers 1

    .line 424
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mIssueToGroup:Ljava/util/Map;

    return-object p0
.end method

.method getIssueToSafetySourceIdsMapping()Ljava/util/Map;
    .registers 1

    .line 444
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mIssueToSourceIds:Ljava/util/Map;

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 460
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mDeduplicatedIssues:Ljava/util/List;

    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mFilteredOutDuplicates:Ljava/util/List;

    iget-object v2, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mIssueToGroup:Ljava/util/Map;

    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mIssueToSourceIds:Ljava/util/Map;

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 466
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DeduplicationInfo:\n\tDeduplicatedIssues:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    move v2, v1

    .line 469
    :goto_9
    iget-object v3, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mDeduplicatedIssues:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const-string v4, "\n\t\tSafetySourceIssueInfo="

    if-ge v2, v3, :cond_22

    .line 470
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mDeduplicatedIssues:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 473
    :cond_22
    const-string v2, "\n\tFilteredOutDuplicates:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 474
    :goto_27
    iget-object v2, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mFilteredOutDuplicates:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3e

    .line 475
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mFilteredOutDuplicates:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_27

    .line 478
    :cond_3e
    const-string v1, "\n\tIssueToGroupMapping"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 479
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mIssueToGroup:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, ","

    const-string v4, "\n\t\tSafetyCenterIssueKey="

    if-eqz v2, :cond_8f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 480
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 481
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    invoke-static {v4}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " maps to groups: "

    .line 482
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_7c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 484
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7c

    .line 488
    :cond_8f
    const-string v1, "\n\tIssueToSourceIdsMapping"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 490
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->mIssueToSourceIds:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_dc

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 491
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 492
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    invoke-static {v2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " maps to safety source IDs: "

    .line 493
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 494
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 495
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_c9

    .line 499
    :cond_dc
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
