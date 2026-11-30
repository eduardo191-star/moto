.class public Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;
.super Lcom/mediatek/boostfwk/scenario/BasicScenario;
.source "LaunchScenario.java"


# instance fields
.field private blacklist activity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mActivityName:Ljava/lang/String;

.field private blacklist mAttrs:Landroid/view/WindowManager$LayoutParams;

.field private blacklist mBoostStatus:I

.field private blacklist mHostingType:Ljava/lang/String;

.field private blacklist mIsComeFromIdle:Z

.field private blacklist mPkgName:Ljava/lang/String;

.field private blacklist mScenarioAction:I


# direct methods
.method public constructor blacklist <init>(IIILjava/lang/String;Landroid/view/WindowManager$LayoutParams;Z)V
    .registers 8
    .param p1, "scenario"    # I
    .param p2, "action"    # I
    .param p3, "boostStatus"    # I
    .param p4, "pkgName"    # Ljava/lang/String;
    .param p5, "attrs"    # Landroid/view/WindowManager$LayoutParams;
    .param p6, "isComeFromIdle"    # Z

    .line 84
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 56
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->activity:Ljava/lang/ref/WeakReference;

    .line 85
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mScenario:I

    .line 86
    iput p2, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mScenarioAction:I

    .line 87
    iput p3, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mBoostStatus:I

    .line 88
    iput-object p4, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mPkgName:Ljava/lang/String;

    .line 89
    iput-object p5, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    .line 90
    iput-boolean p6, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mIsComeFromIdle:Z

    .line 91
    return-void
.end method

.method public constructor blacklist <init>(IIILjava/lang/String;Ljava/lang/String;Z)V
    .registers 8
    .param p1, "scenario"    # I
    .param p2, "action"    # I
    .param p3, "boostStatus"    # I
    .param p4, "pkgName"    # Ljava/lang/String;
    .param p5, "activityName"    # Ljava/lang/String;
    .param p6, "isComeFromIdle"    # Z

    .line 74
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 56
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->activity:Ljava/lang/ref/WeakReference;

    .line 75
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mScenario:I

    .line 76
    iput p2, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mScenarioAction:I

    .line 77
    iput p3, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mBoostStatus:I

    .line 78
    iput-object p4, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mPkgName:Ljava/lang/String;

    .line 79
    iput-object p5, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mActivityName:Ljava/lang/String;

    .line 80
    iput-boolean p6, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mIsComeFromIdle:Z

    .line 81
    return-void
.end method

.method public constructor blacklist <init>(IILandroid/content/Context;)V
    .registers 5
    .param p1, "scenario"    # I
    .param p2, "action"    # I
    .param p3, "context"    # Landroid/content/Context;

    .line 67
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 56
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->activity:Ljava/lang/ref/WeakReference;

    .line 68
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mScenario:I

    .line 69
    iput p2, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mScenarioAction:I

    .line 70
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->activity:Ljava/lang/ref/WeakReference;

    .line 71
    return-void
.end method

.method public constructor blacklist <init>(IILjava/lang/String;ILjava/lang/String;)V
    .registers 7
    .param p1, "scenario"    # I
    .param p2, "action"    # I
    .param p3, "hostingType"    # Ljava/lang/String;
    .param p4, "boostStatus"    # I
    .param p5, "pkgName"    # Ljava/lang/String;

    .line 59
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 56
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->activity:Ljava/lang/ref/WeakReference;

    .line 60
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mScenario:I

    .line 61
    iput p2, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mScenarioAction:I

    .line 62
    iput-object p3, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mHostingType:Ljava/lang/String;

    .line 63
    iput p4, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mBoostStatus:I

    .line 64
    iput-object p5, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mPkgName:Ljava/lang/String;

    .line 65
    return-void
.end method


# virtual methods
.method public blacklist getActivity()Ljava/lang/ref/WeakReference;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->activity:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public blacklist getActivityName()Ljava/lang/String;
    .registers 2

    .line 114
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mActivityName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getAttrs()Landroid/view/WindowManager$LayoutParams;
    .registers 2

    .line 110
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method public blacklist getBoostStatus()I
    .registers 2

    .line 102
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mBoostStatus:I

    return v0
.end method

.method public blacklist getHostingType()Ljava/lang/String;
    .registers 2

    .line 106
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mHostingType:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getIsComeFromIdle()Z
    .registers 2

    .line 118
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mIsComeFromIdle:Z

    return v0
.end method

.method public blacklist getPackageName()Ljava/lang/String;
    .registers 2

    .line 98
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mPkgName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getScenarioAction()I
    .registers 2

    .line 94
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->mScenarioAction:I

    return v0
.end method
