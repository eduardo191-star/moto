.class public Lcom/mediatek/boostfwk/identify/message/MsgIdentify;
.super Lcom/mediatek/boostfwk/identify/BaseIdentify;
.source "MsgIdentify.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/identify/message/MsgIdentify$AudioStateListener;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MsgIdentify"

.field private static blacklist sInstance:Lcom/mediatek/boostfwk/identify/message/MsgIdentify;

.field private static blacklist slock:Ljava/lang/Object;


# instance fields
.field private blacklist mAudioStateListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mediatek/boostfwk/identify/message/MsgIdentify$AudioStateListener;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mIsAudioMsgBegin:Z

.field private final blacklist mSpAudioMsgViewList:[Ljava/lang/String;

.field private blacklist mSpAudioStepList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 54
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/message/MsgIdentify;

    .line 55
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->slock:Ljava/lang/Object;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 85
    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/BaseIdentify;-><init>()V

    .line 56
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mIsAudioMsgBegin:Z

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mSpAudioStepList:Ljava/util/List;

    .line 58
    const-string v0, "SoundWaveView"

    const-string v1, "LanguageChoiceLayout"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mSpAudioMsgViewList:[Ljava/lang/String;

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mAudioStateListeners:Ljava/util/List;

    .line 86
    return-void
.end method

.method private blacklist audioMsgUpdate(I)Z
    .registers 3
    .param p1, "visibilityMask"    # I

    .line 139
    if-nez p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/identify/message/MsgIdentify;
    .registers 2

    .line 64
    sget-object v0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/message/MsgIdentify;

    if-nez v0, :cond_17

    .line 65
    sget-object v0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->slock:Ljava/lang/Object;

    monitor-enter v0

    .line 66
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/message/MsgIdentify;

    if-nez v1, :cond_12

    .line 67
    new-instance v1, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/message/MsgIdentify;

    .line 69
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 71
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/message/MsgIdentify;

    return-object v0
.end method

.method private blacklist specialAudioMsgUpdate(Ljava/lang/String;I)Z
    .registers 9
    .param p1, "viewName"    # Ljava/lang/String;
    .param p2, "visibilityMask"    # I

    .line 143
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_26

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "specialAudioMsgUpdate. viewName = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " visibilityMask = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MsgIdentify"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    :cond_26
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mIsAudioMsgBegin:Z

    const/16 v1, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_59

    .line 149
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mSpAudioMsgViewList:[Ljava/lang/String;

    aget-object v4, v4, v2

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4d

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mSpAudioStepList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v4, 0x3

    if-lt v0, v4, :cond_4d

    if-ne p2, v1, :cond_4d

    .line 151
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mSpAudioStepList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 152
    return v3

    .line 153
    :cond_4d
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mSpAudioMsgViewList:[Ljava/lang/String;

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 155
    return v2

    .line 160
    :cond_59
    const/4 v0, 0x0

    .line 161
    .local v0, "enabled":Z
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mSpAudioMsgViewList:[Ljava/lang/String;

    aget-object v5, v5, v3

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_b2

    .line 162
    iget-object v4, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mSpAudioStepList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    packed-switch v4, :pswitch_data_b4

    goto :goto_b2

    .line 174
    :pswitch_72
    if-nez p2, :cond_b2

    iget-object v3, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mSpAudioStepList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v1, :cond_b2

    .line 175
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mSpAudioStepList:Ljava/util/List;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 176
    const/4 v0, 0x1

    goto :goto_b2

    .line 169
    :pswitch_8d
    if-ne p2, v1, :cond_b2

    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mSpAudioStepList:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_b2

    .line 170
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mSpAudioStepList:Ljava/util/List;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b2

    .line 164
    :pswitch_a7
    if-nez p2, :cond_b2

    .line 165
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mSpAudioStepList:Ljava/util/List;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    :cond_b2
    :goto_b2
    return v0

    nop

    :pswitch_data_b4
    .packed-switch 0x0
        :pswitch_a7
        :pswitch_8d
        :pswitch_72
    .end packed-switch
.end method


# virtual methods
.method public blacklist audioMsgStatusUpdate(Lcom/mediatek/boostfwk/scenario/message/MessageScenario;)V
    .registers 8
    .param p1, "scenario"    # Lcom/mediatek/boostfwk/scenario/message/MessageScenario;

    .line 118
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;->getViewName()Ljava/lang/String;

    move-result-object v0

    .line 119
    .local v0, "viewName":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;->getVisibilityMask()I

    move-result v1

    .line 120
    .local v1, "visibilityMask":I
    const/4 v2, 0x0

    .line 121
    .local v2, "enabled":Z
    sget-object v3, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;->mAudioMsgViewList:[Ljava/lang/String;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 122
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->audioMsgUpdate(I)Z

    move-result v2

    goto :goto_28

    .line 123
    :cond_19
    sget-object v3, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;->mAudioMsgViewList:[Ljava/lang/String;

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 124
    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->specialAudioMsgUpdate(Ljava/lang/String;I)Z

    move-result v2

    .line 127
    :cond_28
    :goto_28
    iget-boolean v3, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mIsAudioMsgBegin:Z

    if-eq v3, v2, :cond_64

    .line 128
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mIsAudioMsgBegin:Z

    .line 129
    iget-object v3, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mAudioStateListeners:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_34
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_46

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/boostfwk/identify/message/MsgIdentify$AudioStateListener;

    .line 130
    .local v4, "audioStateListener":Lcom/mediatek/boostfwk/identify/message/MsgIdentify$AudioStateListener;
    iget-boolean v5, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mIsAudioMsgBegin:Z

    invoke-interface {v4, v5}, Lcom/mediatek/boostfwk/identify/message/MsgIdentify$AudioStateListener;->onAudioMsgStatusUpdate(Z)V

    .line 131
    .end local v4    # "audioStateListener":Lcom/mediatek/boostfwk/identify/message/MsgIdentify$AudioStateListener;
    goto :goto_34

    .line 132
    :cond_46
    sget-boolean v3, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v3, :cond_64

    .line 133
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "audioMsgStatusUpdate. status = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mIsAudioMsgBegin:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MsgIdentify"

    invoke-static {v4, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    :cond_64
    return-void
.end method

.method public blacklist dispatchScenario(Lcom/mediatek/boostfwk/scenario/BasicScenario;)Z
    .registers 7
    .param p1, "basicScenario"    # Lcom/mediatek/boostfwk/scenario/BasicScenario;

    .line 95
    const-string v0, "MsgIdentify"

    if-nez p1, :cond_b

    .line 96
    const-string v1, "No message scenario to dispatcher."

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogw(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    const/4 v0, 0x0

    return v0

    .line 99
    :cond_b
    move-object v1, p1

    check-cast v1, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;

    .line 100
    .local v1, "scenario":Lcom/mediatek/boostfwk/scenario/message/MessageScenario;
    invoke-virtual {v1}, Lcom/mediatek/boostfwk/scenario/message/MessageScenario;->getScenarioAction()I

    move-result v2

    .line 102
    .local v2, "action":I
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v3

    if-eqz v3, :cond_2e

    .line 103
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Message action dispatcher to = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    :cond_2e
    packed-switch v2, :pswitch_data_3e

    .line 110
    const-string v3, "Not found dispatcher message action."

    invoke-static {v0, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogw(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3b

    .line 107
    :pswitch_37
    invoke-virtual {p0, v1}, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->audioMsgStatusUpdate(Lcom/mediatek/boostfwk/scenario/message/MessageScenario;)V

    .line 108
    nop

    .line 113
    :goto_3b
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_37
    .end packed-switch
.end method

.method public blacklist registerAudioStateListener(Lcom/mediatek/boostfwk/identify/message/MsgIdentify$AudioStateListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/mediatek/boostfwk/identify/message/MsgIdentify$AudioStateListener;

    .line 79
    if-nez p1, :cond_3

    .line 80
    return-void

    .line 82
    :cond_3
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/message/MsgIdentify;->mAudioStateListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    return-void
.end method
