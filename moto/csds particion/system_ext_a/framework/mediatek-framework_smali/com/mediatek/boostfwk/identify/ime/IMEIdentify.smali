.class public Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;
.super Lcom/mediatek/boostfwk/identify/BaseIdentify;
.source "IMEIdentify.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;
    }
.end annotation


# static fields
.field private static final blacklist LOCK:Ljava/lang/Object;

.field private static final blacklist TAG:Ljava/lang/String; = "IMEIdentify"

.field private static blacklist mInstance:Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;


# instance fields
.field private blacklist mIMEStateListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mImeShow:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 54
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->LOCK:Ljava/lang/Object;

    .line 56
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->mInstance:Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 72
    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/BaseIdentify;-><init>()V

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->mIMEStateListeners:Ljava/util/List;

    .line 59
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->mImeShow:Z

    .line 73
    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;
    .registers 2

    .line 62
    sget-object v0, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->mInstance:Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;

    if-nez v0, :cond_17

    .line 63
    sget-object v0, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 64
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->mInstance:Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;

    if-nez v1, :cond_12

    .line 65
    new-instance v1, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->mInstance:Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;

    .line 67
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 69
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->mInstance:Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;

    return-object v0
.end method

.method private blacklist notifyIMEInit(Landroid/view/Window;)V
    .registers 4
    .param p1, "window"    # Landroid/view/Window;

    .line 112
    if-eqz p1, :cond_18

    .line 113
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->mIMEStateListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;

    .line 114
    .local v1, "imeStateListener":Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;
    invoke-interface {v1, p1}, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;->onInit(Landroid/view/Window;)V

    .line 115
    .end local v1    # "imeStateListener":Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;
    goto :goto_8

    .line 117
    :cond_18
    return-void
.end method

.method private blacklist notifyVisibilityChange(Z)V
    .registers 4
    .param p1, "show"    # Z

    .line 120
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->mImeShow:Z

    if-ne v0, p1, :cond_5

    .line 121
    return-void

    .line 123
    :cond_5
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->mImeShow:Z

    .line 124
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->mIMEStateListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;

    .line 125
    .local v1, "imeStateListener":Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;
    invoke-interface {v1, p1}, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;->onVisibilityChange(Z)V

    .line 126
    .end local v1    # "imeStateListener":Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;
    goto :goto_d

    .line 127
    :cond_1d
    return-void
.end method


# virtual methods
.method public blacklist dispatchScenario(Lcom/mediatek/boostfwk/scenario/BasicScenario;)Z
    .registers 7
    .param p1, "basicScenario"    # Lcom/mediatek/boostfwk/scenario/BasicScenario;

    .line 87
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 88
    return v0

    .line 90
    :cond_4
    move-object v1, p1

    check-cast v1, Lcom/mediatek/boostfwk/scenario/ime/IMEScenario;

    .line 91
    .local v1, "scenario":Lcom/mediatek/boostfwk/scenario/ime/IMEScenario;
    invoke-virtual {v1}, Lcom/mediatek/boostfwk/scenario/ime/IMEScenario;->getScenarioAction()I

    move-result v2

    .line 92
    .local v2, "action":I
    const/4 v3, 0x1

    packed-switch v2, :pswitch_data_2e

    .line 103
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 104
    const-string v0, "IMEIdentify"

    const-string v4, "not support scnario action"

    invoke-static {v0, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2d

    .line 100
    :pswitch_1d
    invoke-virtual {v1}, Lcom/mediatek/boostfwk/scenario/ime/IMEScenario;->getWindowAndClear()Landroid/view/Window;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->notifyIMEInit(Landroid/view/Window;)V

    .line 101
    goto :goto_2d

    .line 97
    :pswitch_25
    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->notifyVisibilityChange(Z)V

    .line 98
    goto :goto_2d

    .line 94
    :pswitch_29
    invoke-direct {p0, v3}, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->notifyVisibilityChange(Z)V

    .line 95
    nop

    .line 108
    :cond_2d
    :goto_2d
    return v3

    :pswitch_data_2e
    .packed-switch 0x1
        :pswitch_29
        :pswitch_25
        :pswitch_1d
    .end packed-switch
.end method

.method public blacklist isMainThreadOnly()Z
    .registers 2

    .line 82
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist registerIMEStateListener(Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;

    .line 130
    if-nez p1, :cond_3

    .line 131
    return-void

    .line 133
    :cond_3
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->mIMEStateListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    return-void
.end method
