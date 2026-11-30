.class public Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;
.super Lcom/mediatek/boostfwk/scenario/scroll/ViewScenario;
.source "ScrollScenario.java"


# instance fields
.field private blacklist mBoostStatus:I

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mDuration:I

.field private blacklist mEvent:Landroid/view/MotionEvent;

.field private blacklist mIsSFPEnable:Z

.field private blacklist mObject:Ljava/lang/Object;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 51
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/scroll/ViewScenario;-><init>()V

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mIsSFPEnable:Z

    .line 52
    const/4 v0, 0x1

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mScenario:I

    .line 53
    return-void
.end method

.method public constructor blacklist <init>(IIILandroid/content/Context;)V
    .registers 6
    .param p1, "scenario"    # I
    .param p2, "action"    # I
    .param p3, "boostStatus"    # I
    .param p4, "context"    # Landroid/content/Context;

    .line 56
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/scroll/ViewScenario;-><init>()V

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mIsSFPEnable:Z

    .line 57
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mScenario:I

    .line 58
    iput p2, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mScenarioAction:I

    .line 59
    iput p3, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mBoostStatus:I

    .line 60
    iput-object p4, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mContext:Landroid/content/Context;

    .line 61
    return-void
.end method

.method public constructor blacklist <init>(IIILandroid/content/Context;Ljava/lang/Object;)V
    .registers 7
    .param p1, "scenario"    # I
    .param p2, "action"    # I
    .param p3, "boostStatus"    # I
    .param p4, "context"    # Landroid/content/Context;
    .param p5, "object"    # Ljava/lang/Object;

    .line 71
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/scroll/ViewScenario;-><init>()V

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mIsSFPEnable:Z

    .line 72
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mScenario:I

    .line 73
    iput p2, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mScenarioAction:I

    .line 74
    iput p3, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mBoostStatus:I

    .line 75
    iput-object p4, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mContext:Landroid/content/Context;

    .line 76
    iput-object p5, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mObject:Ljava/lang/Object;

    .line 77
    return-void
.end method

.method public constructor blacklist <init>(IILandroid/content/Context;Ljava/lang/Object;)V
    .registers 6
    .param p1, "scenario"    # I
    .param p2, "action"    # I
    .param p3, "context"    # Landroid/content/Context;
    .param p4, "object"    # Ljava/lang/Object;

    .line 63
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/scroll/ViewScenario;-><init>()V

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mIsSFPEnable:Z

    .line 64
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mScenario:I

    .line 65
    iput p2, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mScenarioAction:I

    .line 66
    iput-object p3, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mContext:Landroid/content/Context;

    .line 67
    iput-object p4, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mObject:Ljava/lang/Object;

    .line 68
    return-void
.end method

.method public constructor blacklist <init>(IILandroid/view/MotionEvent;Landroid/content/Context;)V
    .registers 6
    .param p1, "scenario"    # I
    .param p2, "action"    # I
    .param p3, "event"    # Landroid/view/MotionEvent;
    .param p4, "context"    # Landroid/content/Context;

    .line 80
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/scroll/ViewScenario;-><init>()V

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mIsSFPEnable:Z

    .line 81
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mScenario:I

    .line 82
    iput p2, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mScenarioAction:I

    .line 83
    iput-object p3, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mEvent:Landroid/view/MotionEvent;

    .line 84
    iput-object p4, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mContext:Landroid/content/Context;

    .line 85
    return-void
.end method


# virtual methods
.method public blacklist getBoostStatus()I
    .registers 2

    .line 127
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mBoostStatus:I

    return v0
.end method

.method public blacklist getDuration()I
    .registers 2

    .line 103
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mDuration:I

    return v0
.end method

.method public blacklist getScenarioContext()Landroid/content/Context;
    .registers 2

    .line 131
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public blacklist getScenarioInputEvent()Landroid/view/MotionEvent;
    .registers 2

    .line 135
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mEvent:Landroid/view/MotionEvent;

    return-object v0
.end method

.method public blacklist getScenarioObj()Ljava/lang/Object;
    .registers 2

    .line 139
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mObject:Ljava/lang/Object;

    return-object v0
.end method

.method public blacklist isSFPEnable()Z
    .registers 2

    .line 143
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mIsSFPEnable:Z

    return v0
.end method

.method public blacklist setAction(I)Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;
    .registers 2
    .param p1, "action"    # I

    .line 88
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mScenarioAction:I

    .line 89
    return-object p0
.end method

.method public blacklist setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;
    .registers 2
    .param p1, "boostStatus"    # I

    .line 107
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mBoostStatus:I

    .line 108
    return-object p0
.end method

.method public blacklist setContext(Landroid/content/Context;)Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 112
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mContext:Landroid/content/Context;

    .line 113
    return-object p0
.end method

.method public blacklist setDuration(I)Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;
    .registers 2
    .param p1, "duration"    # I

    .line 98
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mDuration:I

    .line 99
    return-object p0
.end method

.method public blacklist setMotionEvent(Landroid/view/MotionEvent;)Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;
    .registers 2
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 93
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mEvent:Landroid/view/MotionEvent;

    .line 94
    return-object p0
.end method

.method public blacklist setObject(Ljava/lang/Object;)Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;
    .registers 2
    .param p1, "object"    # Ljava/lang/Object;

    .line 117
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mObject:Ljava/lang/Object;

    .line 118
    return-object p0
.end method

.method public blacklist setSFPEnable(Z)Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;
    .registers 2
    .param p1, "enable"    # Z

    .line 122
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->mIsSFPEnable:Z

    .line 123
    return-object p0
.end method
