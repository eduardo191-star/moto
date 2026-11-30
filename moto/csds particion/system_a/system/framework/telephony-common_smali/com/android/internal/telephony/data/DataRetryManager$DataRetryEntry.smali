.class public Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;
.super Ljava/lang/Object;
.source "DataRetryManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/data/DataRetryManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataRetryEntry"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;
    }
.end annotation


# static fields
.field public static final blacklist RETRY_STATE_CANCELLED:I = 0x4

.field public static final blacklist RETRY_STATE_FAILED:I = 0x2

.field public static final blacklist RETRY_STATE_NOT_RETRIED:I = 0x1

.field public static final blacklist RETRY_STATE_SUCCEEDED:I = 0x3


# instance fields
.field public final blacklist appliedDataRetryRule:Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field protected blacklist mRetryState:I

.field protected blacklist mRetryStateTimestamp:J

.field public final blacklist retryDelayMillis:J

.field public final blacklist retryElapsedTime:J


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;J)V
    .registers 6
    .param p1    # Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 630
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 618
    iput v0, p0, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->mRetryState:I

    .line 631
    iput-object p1, p0, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->appliedDataRetryRule:Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;

    .line 632
    iput-wide p2, p0, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->retryDelayMillis:J

    .line 634
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->mRetryStateTimestamp:J

    add-long/2addr v0, p2

    .line 635
    iput-wide v0, p0, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->retryElapsedTime:J

    return-void
.end method

.method public static blacklist retryStateToString(I)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2c

    const/4 v0, 0x2

    if-eq p0, v0, :cond_29

    const/4 v0, 0x3

    if-eq p0, v0, :cond_26

    const/4 v0, 0x4

    if-eq p0, v0, :cond_23

    .line 668
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2e

    .line 667
    :cond_23
    const-string p0, "CANCELLED"

    goto :goto_2e

    .line 666
    :cond_26
    const-string p0, "SUCCEEDED"

    goto :goto_2e

    .line 665
    :cond_29
    const-string p0, "FAILED"

    goto :goto_2e

    .line 664
    :cond_2c
    const-string p0, "NOT_RETRIED"

    :goto_2e
    return-object p0
.end method


# virtual methods
.method public blacklist getState()I
    .registers 1

    .line 653
    iget p0, p0, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->mRetryState:I

    return p0
.end method

.method public blacklist setState(I)V
    .registers 4

    .line 644
    iput p1, p0, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->mRetryState:I

    .line 645
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->mRetryStateTimestamp:J

    return-void
.end method
