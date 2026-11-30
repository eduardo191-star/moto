.class final Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;
.super Ljava/lang/Object;
.source "SafetyCenterDataFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/SafetyCenterDataFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HighestSeverityIssueOnlyIssue"
.end annotation


# instance fields
.field private mSafetySourceIssue:Landroid/safetycenter/SafetySourceIssue;


# direct methods
.method static bridge synthetic -$$Nest$fgetmSafetySourceIssue(Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;)Landroid/safetycenter/SafetySourceIssue;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;->mSafetySourceIssue:Landroid/safetycenter/SafetySourceIssue;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmSafetySourceIssue(Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;Landroid/safetycenter/SafetySourceIssue;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;->mSafetySourceIssue:Landroid/safetycenter/SafetySourceIssue;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 1484
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1485
    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;->mSafetySourceIssue:Landroid/safetycenter/SafetySourceIssue;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/safetycenter/SafetyCenterDataFactory-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;-><init>()V

    return-void
.end method
