.class public final Lcom/android/safetycenter/data/SafetySourceDataFix;
.super Ljava/lang/Object;
.source "SafetySourceDataFix.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private final mDefaultActionOverrideFix:Lcom/android/safetycenter/data/DefaultActionOverrideFix;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/safetycenter/PendingIntentFactory;Lcom/android/safetycenter/SafetyCenterConfigReader;)V
    .registers 5

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/android/safetycenter/data/SafetySourceDataFix;->mContext:Landroid/content/Context;

    .line 43
    new-instance v0, Lcom/android/safetycenter/data/DefaultActionOverrideFix;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/safetycenter/data/DefaultActionOverrideFix;-><init>(Landroid/content/Context;Lcom/android/safetycenter/PendingIntentFactory;Lcom/android/safetycenter/SafetyCenterConfigReader;)V

    iput-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataFix;->mDefaultActionOverrideFix:Lcom/android/safetycenter/data/DefaultActionOverrideFix;

    return-void
.end method


# virtual methods
.method public maybeOverrideSafetySourceData(Ljava/lang/String;Landroid/safetycenter/SafetySourceData;Ljava/lang/String;I)Landroid/safetycenter/SafetySourceData;
    .registers 6

    if-nez p2, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 64
    :cond_4
    invoke-static {p1}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->shouldApplyFix(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 65
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataFix;->mContext:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->applyFix(Landroid/content/Context;Landroid/safetycenter/SafetySourceData;)Landroid/safetycenter/SafetySourceData;

    move-result-object p2

    .line 68
    :cond_10
    invoke-static {p1}, Lcom/android/safetycenter/data/DefaultActionOverrideFix;->shouldApplyFix(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 69
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceDataFix;->mDefaultActionOverrideFix:Lcom/android/safetycenter/data/DefaultActionOverrideFix;

    .line 70
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/safetycenter/data/DefaultActionOverrideFix;->applyFix(Ljava/lang/String;Landroid/safetycenter/SafetySourceData;Ljava/lang/String;I)Landroid/safetycenter/SafetySourceData;

    move-result-object p0

    return-object p0

    :cond_1d
    return-object p2
.end method
