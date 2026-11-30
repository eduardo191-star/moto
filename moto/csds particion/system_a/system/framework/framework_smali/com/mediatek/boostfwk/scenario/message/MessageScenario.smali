.class public Lcom/mediatek/boostfwk/scenario/message/MessageScenario;
.super Lcom/mediatek/boostfwk/scenario/BasicScenario;
.source "MessageScenario.java"


# static fields
.field public static final blacklist mAudioMsgViewList:[Ljava/lang/String;


# instance fields
.field protected blacklist mScenarioAction:I

.field private blacklist mViewName:Ljava/lang/String;

.field private blacklist mVisibilityMask:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 45
    const-string v0, "com.tencent.mobileqq.activity.aio.audiopanel.AudioPanel"

    const-string v1, "com.tencent.mm.plugin.transvoice.ui"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;->mAudioMsgViewList:[Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 51
    return-void
.end method

.method public static blacklist isAudioMsgView(Ljava/lang/String;)Z
    .registers 7
    .param p0, "viewMsgName"    # Ljava/lang/String;

    .line 73
    const/4 v0, 0x0

    .line 74
    .local v0, "isAudioMsgView":Z
    sget-object v1, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;->mAudioMsgViewList:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v2, :cond_1a

    aget-object v4, v1, v3

    .line 75
    .local v4, "audioMsgViewName":Ljava/lang/String;
    if-eqz p0, :cond_17

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_17

    .line 76
    const/4 v0, 0x1

    .line 77
    goto :goto_1a

    .line 74
    .end local v4    # "audioMsgViewName":Ljava/lang/String;
    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 80
    :cond_1a
    :goto_1a
    return v0
.end method


# virtual methods
.method public blacklist getScenarioAction()I
    .registers 2

    .line 54
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;->mScenarioAction:I

    return v0
.end method

.method public blacklist getViewName()Ljava/lang/String;
    .registers 2

    .line 62
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;->mViewName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getVisibilityMask()I
    .registers 2

    .line 58
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;->mVisibilityMask:I

    return v0
.end method

.method public blacklist setScenarioInfo(IILjava/lang/String;I)V
    .registers 5
    .param p1, "scenario"    # I
    .param p2, "action"    # I
    .param p3, "viewName"    # Ljava/lang/String;
    .param p4, "visibilityMask"    # I

    .line 66
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;->mScenario:I

    .line 67
    iput p2, p0, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;->mScenarioAction:I

    .line 68
    iput-object p3, p0, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;->mViewName:Ljava/lang/String;

    .line 69
    iput p4, p0, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;->mVisibilityMask:I

    .line 70
    return-void
.end method
