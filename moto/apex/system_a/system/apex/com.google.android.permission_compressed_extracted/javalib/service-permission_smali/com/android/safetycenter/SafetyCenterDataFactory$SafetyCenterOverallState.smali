.class final Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;
.super Ljava/lang/Object;
.source "SafetyCenterDataFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/SafetyCenterDataFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SafetyCenterOverallState"
.end annotation


# instance fields
.field private mEntriesOverallSeverityLevel:I

.field private mIssuesOverallSeverityLevel:I


# direct methods
.method static bridge synthetic -$$Nest$maddEntryOverallSeverityLevel(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->addEntryOverallSeverityLevel(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$maddIssueOverallSeverityLevel(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->addIssueOverallSeverityLevel(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetOverallSeverityLevel(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->getOverallSeverityLevel()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhasSettingsToReview(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->hasSettingsToReview()Z

    move-result p0

    return p0
.end method

.method private constructor <init>()V
    .registers 2

    .line 1403
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x44c

    .line 1405
    iput v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->mIssuesOverallSeverityLevel:I

    .line 1408
    iput v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->mEntriesOverallSeverityLevel:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/safetycenter/SafetyCenterDataFactory-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;-><init>()V

    return-void
.end method

.method private addEntryOverallSeverityLevel(I)V
    .registers 3

    .line 1440
    iget v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->mEntriesOverallSeverityLevel:I

    .line 1441
    invoke-static {v0, p1}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->mergeOverallSeverityLevels(II)I

    move-result p1

    iput p1, p0, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->mEntriesOverallSeverityLevel:I

    return-void
.end method

.method private addIssueOverallSeverityLevel(I)V
    .registers 3

    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_5

    return-void

    .line 1426
    :cond_5
    iget v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->mIssuesOverallSeverityLevel:I

    .line 1427
    invoke-static {v0, p1}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->mergeOverallSeverityLevels(II)I

    move-result p1

    iput p1, p0, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->mIssuesOverallSeverityLevel:I

    return-void
.end method

.method private getOverallSeverityLevel()I
    .registers 4

    .line 1455
    iget v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->mEntriesOverallSeverityLevel:I

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_d

    iget v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->mIssuesOverallSeverityLevel:I

    const/16 v2, 0x44c

    if-gt v0, v2, :cond_d

    return v1

    .line 1460
    :cond_d
    iget p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->mIssuesOverallSeverityLevel:I

    return p0
.end method

.method private hasSettingsToReview()Z
    .registers 3

    .line 1468
    iget v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->mEntriesOverallSeverityLevel:I

    const/16 v1, 0x3e8

    if-eq v0, v1, :cond_d

    iget p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->mIssuesOverallSeverityLevel:I

    if-le v0, p0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p0, 0x0

    return p0

    :cond_d
    :goto_d
    const/4 p0, 0x1

    return p0
.end method

.method private static mergeOverallSeverityLevels(II)I
    .registers 3

    const/16 v0, 0x3e8

    if-eq p0, v0, :cond_c

    if-ne p1, v0, :cond_7

    goto :goto_c

    .line 1480
    :cond_7
    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :cond_c
    :goto_c
    return v0
.end method
