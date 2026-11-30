.class public Lcom/mediatek/mbrainlocalservice/screen/ScreenIntentReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ScreenIntentReceiver.java"


# instance fields
.field private final TAG:Ljava/lang/String;

.field private mMbrainWrapperChecker:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mMbrainWrapperGetter:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/function/Supplier;Ljava/util/function/Supplier;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljava/util/function/Supplier<",
            "Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;",
            ">;)V"
        }
    .end annotation

    .line 23
    .local p1, "mbrainWrapperChecker":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/lang/Boolean;>;"
    .local p2, "mbrainWrapperGetter":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;>;"
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 18
    const-string v0, "ScreenIntentReceiver"

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/screen/ScreenIntentReceiver;->TAG:Ljava/lang/String;

    .line 24
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/screen/ScreenIntentReceiver;->mMbrainWrapperChecker:Ljava/util/function/Supplier;

    .line 25
    iput-object p2, p0, Lcom/mediatek/mbrainlocalservice/screen/ScreenIntentReceiver;->mMbrainWrapperGetter:Ljava/util/function/Supplier;

    .line 26
    return-void
.end method

.method private notifyChange(I)V
    .registers 5
    .param p1, "screen"    # I

    .line 40
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/screen/ScreenIntentReceiver;->mMbrainWrapperChecker:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const-string v1, "ScreenIntentReceiver"

    if-eqz v0, :cond_2d

    .line 42
    :try_start_10
    invoke-static {p1}, Lcom/mediatek/mbrainlocalservice/helper/NotifyMessageHelper;->generateScreenChangeNotifyMsg(I)Ljava/lang/String;

    move-result-object v0

    .line 43
    .local v0, "notifyMsg":Ljava/lang/String;
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 45
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/screen/ScreenIntentReceiver;->mMbrainWrapperGetter:Ljava/util/function/Supplier;

    invoke-interface {v2}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-virtual {v2, v0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyScreenChangeToService(Ljava/lang/String;)V
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_25} :catch_26

    goto :goto_2c

    .line 47
    .end local v0    # "notifyMsg":Ljava/lang/String;
    :catch_26
    move-exception v0

    .line 48
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "notifyChange RemoteException"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2c
    :goto_2c
    goto :goto_32

    .line 51
    :cond_2d
    const-string v0, "notifyChange failed"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    :goto_32
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 29
    if-nez p2, :cond_3

    .line 30
    return-void

    .line 32
    :cond_3
    invoke-static {p2}, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper;->updateInfo(Landroid/content/Intent;)Z

    move-result v0

    .line 33
    .local v0, "isNeedToNotify":Z
    if-eqz v0, :cond_13

    .line 34
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper;->getScreen()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/mediatek/mbrainlocalservice/screen/ScreenIntentReceiver;->notifyChange(I)V

    .line 35
    invoke-static {p1}, Lcom/mediatek/mbrainlocalservice/helper/MtkLoggerHelper;->screenStatusChanged(Landroid/content/Context;)V

    .line 37
    :cond_13
    return-void
.end method
