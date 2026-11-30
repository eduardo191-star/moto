.class final Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;
.super Ljava/lang/Object;
.source "SafetyCenterIssueDismissalRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "IssueData"
.end annotation


# instance fields
.field private mDismissCount:I

.field private mDismissedAt:Ljava/time/Instant;

.field private final mFirstSeenAt:Ljava/time/Instant;

.field private mHidden:Z

.field private mNotificationDismissedAt:Ljava/time/Instant;

.field private mResurfaceTimerStartTime:Ljava/time/Instant;


# direct methods
.method static bridge synthetic -$$Nest$mgetDismissCount(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->getDismissCount()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetDismissedAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Ljava/time/Instant;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->getDismissedAt()Ljava/time/Instant;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetFirstSeenAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Ljava/time/Instant;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->getFirstSeenAt()Ljava/time/Instant;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNotificationDismissedAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Ljava/time/Instant;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->getNotificationDismissedAt()Ljava/time/Instant;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetResurfaceTimerStartTime(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Ljava/time/Instant;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->getResurfaceTimerStartTime()Ljava/time/Instant;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misHidden(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->isHidden()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msetDismissCount(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->setDismissCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDismissedAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;Ljava/time/Instant;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->setDismissedAt(Ljava/time/Instant;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetHidden(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->setHidden(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNotificationDismissedAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;Ljava/time/Instant;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->setNotificationDismissedAt(Ljava/time/Instant;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetResurfaceTimerStartTime(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;Ljava/time/Instant;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->setResurfaceTimerStartTime(Ljava/time/Instant;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoPersistedIssueBuilder(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->toPersistedIssueBuilder()Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smfromPersistedIssue(Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->fromPersistedIssue(Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>(Ljava/time/Instant;)V
    .registers 3

    .line 539
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 535
    iput-boolean v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mHidden:Z

    .line 540
    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mFirstSeenAt:Ljava/time/Instant;

    return-void
.end method

.method synthetic constructor <init>(Ljava/time/Instant;Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;-><init>(Ljava/time/Instant;)V

    return-void
.end method

.method private static fromPersistedIssue(Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;
    .registers 3

    .line 520
    new-instance v0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    invoke-virtual {p0}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->getFirstSeenAt()Ljava/time/Instant;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;-><init>(Ljava/time/Instant;)V

    .line 521
    invoke-virtual {p0}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->getDismissedAt()Ljava/time/Instant;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->setDismissedAt(Ljava/time/Instant;)V

    .line 522
    invoke-virtual {p0}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->getDismissCount()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->setDismissCount(I)V

    .line 523
    invoke-virtual {p0}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->getNotificationDismissedAt()Ljava/time/Instant;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->setNotificationDismissedAt(Ljava/time/Instant;)V

    return-object v0
.end method

.method private getDismissCount()I
    .registers 1

    .line 557
    iget p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mDismissCount:I

    return p0
.end method

.method private getDismissedAt()Ljava/time/Instant;
    .registers 1

    .line 549
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mDismissedAt:Ljava/time/Instant;

    return-object p0
.end method

.method private getFirstSeenAt()Ljava/time/Instant;
    .registers 1

    .line 544
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mFirstSeenAt:Ljava/time/Instant;

    return-object p0
.end method

.method private getNotificationDismissedAt()Ljava/time/Instant;
    .registers 1

    .line 566
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mNotificationDismissedAt:Ljava/time/Instant;

    return-object p0
.end method

.method private getResurfaceTimerStartTime()Ljava/time/Instant;
    .registers 1

    .line 583
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mResurfaceTimerStartTime:Ljava/time/Instant;

    return-object p0
.end method

.method private isHidden()Z
    .registers 1

    .line 574
    iget-boolean p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mHidden:Z

    return p0
.end method

.method private setDismissCount(I)V
    .registers 2

    .line 561
    iput p1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mDismissCount:I

    return-void
.end method

.method private setDismissedAt(Ljava/time/Instant;)V
    .registers 2

    .line 553
    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mDismissedAt:Ljava/time/Instant;

    return-void
.end method

.method private setHidden(Z)V
    .registers 2

    .line 578
    iput-boolean p1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mHidden:Z

    return-void
.end method

.method private setNotificationDismissedAt(Ljava/time/Instant;)V
    .registers 2

    .line 570
    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mNotificationDismissedAt:Ljava/time/Instant;

    return-void
.end method

.method private setResurfaceTimerStartTime(Ljava/time/Instant;)V
    .registers 2

    .line 587
    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mResurfaceTimerStartTime:Ljava/time/Instant;

    return-void
.end method

.method private toPersistedIssueBuilder()Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;
    .registers 3

    .line 591
    new-instance v0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;

    invoke-direct {v0}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;-><init>()V

    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mFirstSeenAt:Ljava/time/Instant;

    .line 592
    invoke-virtual {v0, v1}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->setFirstSeenAt(Ljava/time/Instant;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mDismissedAt:Ljava/time/Instant;

    .line 593
    invoke-virtual {v0, v1}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->setDismissedAt(Ljava/time/Instant;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mDismissCount:I

    .line 594
    invoke-virtual {v0, v1}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->setDismissCount(I)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mNotificationDismissedAt:Ljava/time/Instant;

    .line 595
    invoke-virtual {v0, p0}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->setNotificationDismissedAt(Ljava/time/Instant;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 600
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SafetySourceIssueInfo{mFirstSeenAt="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mFirstSeenAt:Ljava/time/Instant;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDismissedAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mDismissedAt:Ljava/time/Instant;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDismissCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mDismissCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mNotificationDismissedAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->mNotificationDismissedAt:Ljava/time/Instant;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
