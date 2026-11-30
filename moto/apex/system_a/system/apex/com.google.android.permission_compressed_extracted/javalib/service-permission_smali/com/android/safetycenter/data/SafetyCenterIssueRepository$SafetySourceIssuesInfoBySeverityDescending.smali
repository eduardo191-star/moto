.class final Lcom/android/safetycenter/data/SafetyCenterIssueRepository$SafetySourceIssuesInfoBySeverityDescending;
.super Ljava/lang/Object;
.source "SafetyCenterIssueRepository.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/data/SafetyCenterIssueRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SafetySourceIssuesInfoBySeverityDescending"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 268
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/safetycenter/data/SafetyCenterIssueRepository-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository$SafetySourceIssuesInfoBySeverityDescending;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/android/safetycenter/SafetySourceIssueInfo;Lcom/android/safetycenter/SafetySourceIssueInfo;)I
    .registers 3

    .line 273
    invoke-virtual {p2}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object p0

    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result p0

    .line 274
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object p1

    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result p1

    .line 272
    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 265
    check-cast p1, Lcom/android/safetycenter/SafetySourceIssueInfo;

    check-cast p2, Lcom/android/safetycenter/SafetySourceIssueInfo;

    invoke-virtual {p0, p1, p2}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository$SafetySourceIssuesInfoBySeverityDescending;->compare(Lcom/android/safetycenter/SafetySourceIssueInfo;Lcom/android/safetycenter/SafetySourceIssueInfo;)I

    move-result p0

    return p0
.end method
