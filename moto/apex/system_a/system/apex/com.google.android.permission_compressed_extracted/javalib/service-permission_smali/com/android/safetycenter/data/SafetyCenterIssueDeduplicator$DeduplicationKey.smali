.class final Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;
.super Ljava/lang/Object;
.source "SafetyCenterIssueDeduplicator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DeduplicationKey"
.end annotation


# instance fields
.field private final mDeduplicationGroup:Ljava/lang/String;

.field private final mDeduplicationId:Ljava/lang/String;

.field private final mUserId:I


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    .line 510
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 511
    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;->mDeduplicationGroup:Ljava/lang/String;

    .line 512
    iput-object p2, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;->mDeduplicationId:Ljava/lang/String;

    .line 513
    iput p3, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;->mUserId:I

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;ILcom/android/safetycenter/data/SafetyCenterIssueDeduplicator-IA;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 524
    :cond_4
    instance-of v1, p1, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 525
    :cond_a
    check-cast p1, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;

    .line 526
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;->mDeduplicationGroup:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;->mDeduplicationGroup:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;->mDeduplicationId:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;->mDeduplicationId:Ljava/lang/String;

    .line 527
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    iget p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;->mUserId:I

    iget p1, p1, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;->mUserId:I

    if-ne p0, p1, :cond_27

    return v0

    :cond_27
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 518
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;->mDeduplicationGroup:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;->mDeduplicationId:Ljava/lang/String;

    iget p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;->mUserId:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
