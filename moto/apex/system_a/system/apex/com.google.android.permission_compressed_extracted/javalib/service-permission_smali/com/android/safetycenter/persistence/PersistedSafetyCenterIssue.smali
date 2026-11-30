.class public final Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;
.super Ljava/lang/Object;
.source "PersistedSafetyCenterIssue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;
    }
.end annotation


# instance fields
.field private final mDismissCount:I

.field private final mDismissedAt:Ljava/time/Instant;

.field private final mFirstSeenAt:Ljava/time/Instant;

.field private final mKey:Ljava/lang/String;

.field private final mNotificationDismissedAt:Ljava/time/Instant;


# direct methods
.method static bridge synthetic -$$Nest$smvalidateRequiredAttribute(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->validateRequiredAttribute(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/time/Instant;Ljava/time/Instant;ILjava/time/Instant;)V
    .registers 6

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mKey:Ljava/lang/String;

    .line 46
    iput-object p2, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mFirstSeenAt:Ljava/time/Instant;

    .line 47
    iput-object p3, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mDismissedAt:Ljava/time/Instant;

    .line 48
    iput p4, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mDismissCount:I

    .line 49
    iput-object p5, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mNotificationDismissedAt:Ljava/time/Instant;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/time/Instant;Ljava/time/Instant;ILjava/time/Instant;Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue-IA;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;-><init>(Ljava/lang/String;Ljava/time/Instant;Ljava/time/Instant;ILjava/time/Instant;)V

    return-void
.end method

.method private static validateRequiredAttribute(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 4

    if-eqz p0, :cond_3

    return-void

    .line 185
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Required attribute "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " missing"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 85
    :cond_4
    instance-of v1, p1, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 86
    :cond_a
    check-cast p1, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;

    .line 87
    iget-object v1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mKey:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mKey:Ljava/lang/String;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    iget-object v1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mFirstSeenAt:Ljava/time/Instant;

    iget-object v3, p1, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mFirstSeenAt:Ljava/time/Instant;

    .line 88
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    iget-object v1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mDismissedAt:Ljava/time/Instant;

    iget-object v3, p1, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mDismissedAt:Ljava/time/Instant;

    .line 89
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    iget v1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mDismissCount:I

    iget v3, p1, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mDismissCount:I

    if-ne v1, v3, :cond_3b

    iget-object p0, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mNotificationDismissedAt:Ljava/time/Instant;

    iget-object p1, p1, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mNotificationDismissedAt:Ljava/time/Instant;

    .line 91
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3b

    return v0

    :cond_3b
    return v2
.end method

.method public getDismissCount()I
    .registers 1

    .line 70
    iget p0, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mDismissCount:I

    return p0
.end method

.method public getDismissedAt()Ljava/time/Instant;
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mDismissedAt:Ljava/time/Instant;

    return-object p0
.end method

.method public getFirstSeenAt()Ljava/time/Instant;
    .registers 1

    .line 59
    iget-object p0, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mFirstSeenAt:Ljava/time/Instant;

    return-object p0
.end method

.method public getKey()Ljava/lang/String;
    .registers 1

    .line 54
    iget-object p0, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mKey:Ljava/lang/String;

    return-object p0
.end method

.method public getNotificationDismissedAt()Ljava/time/Instant;
    .registers 1

    .line 79
    iget-object p0, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mNotificationDismissedAt:Ljava/time/Instant;

    return-object p0
.end method

.method public hashCode()I
    .registers 5

    .line 96
    iget-object v0, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mFirstSeenAt:Ljava/time/Instant;

    iget-object v2, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mDismissedAt:Ljava/time/Instant;

    iget v3, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mDismissCount:I

    .line 97
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object p0, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mNotificationDismissedAt:Ljava/time/Instant;

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 96
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PersistedSafetyCenterIssue{mKey="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mFirstSeenAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mFirstSeenAt:Ljava/time/Instant;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDismissedAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mDismissedAt:Ljava/time/Instant;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDismissCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mDismissCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mNotificationDismissedAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->mNotificationDismissedAt:Ljava/time/Instant;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
