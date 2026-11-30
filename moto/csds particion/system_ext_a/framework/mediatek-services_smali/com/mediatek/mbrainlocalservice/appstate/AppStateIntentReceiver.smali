.class public Lcom/mediatek/mbrainlocalservice/appstate/AppStateIntentReceiver;
.super Landroid/content/BroadcastReceiver;
.source "AppStateIntentReceiver.java"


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
    const-string v0, "AppStateIntentReceiver"

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateIntentReceiver;->TAG:Ljava/lang/String;

    .line 24
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateIntentReceiver;->mMbrainWrapperChecker:Ljava/util/function/Supplier;

    .line 25
    iput-object p2, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateIntentReceiver;->mMbrainWrapperGetter:Ljava/util/function/Supplier;

    .line 26
    return-void
.end method

.method private notifyChange(IILjava/lang/String;)V
    .registers 7
    .param p1, "state"    # I
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;

    .line 39
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateIntentReceiver;->mMbrainWrapperChecker:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const-string v1, "AppStateIntentReceiver"

    if-eqz v0, :cond_3b

    const/4 v0, -0x1

    if-eq p2, v0, :cond_3b

    invoke-static {p3}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 41
    nop

    .line 42
    :try_start_1a
    invoke-static {p3}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->getVersionNameByPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 41
    invoke-static {p1, p2, p3, v0}, Lcom/mediatek/mbrainlocalservice/helper/NotifyMessageHelper;->generateAppStateChangeNotifyMsg(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 43
    .local v0, "notifyMsg":Ljava/lang/String;
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 45
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateIntentReceiver;->mMbrainWrapperGetter:Ljava/util/function/Supplier;

    invoke-interface {v2}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-virtual {v2, v0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyAppStateChangeToService(Ljava/lang/String;)V
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_33} :catch_34

    goto :goto_3a

    .line 47
    .end local v0    # "notifyMsg":Ljava/lang/String;
    :catch_34
    move-exception v0

    .line 48
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "notifyChange RemoteException"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_3a
    :goto_3a
    goto :goto_40

    .line 51
    :cond_3b
    const-string v0, "notifyChange failed"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    :goto_40
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 29
    if-nez p2, :cond_3

    .line 30
    return-void

    .line 32
    :cond_3
    new-instance v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;

    invoke-direct {v0}, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;-><init>()V

    .line 33
    .local v0, "appStateHelper":Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;
    invoke-virtual {v0, p2}, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;->updateInfo(Landroid/content/Intent;)Z

    .line 34
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->updateInstalledApplication()V

    .line 35
    invoke-virtual {v0}, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;->getState()I

    move-result v1

    invoke-virtual {v0}, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;->getUid()I

    move-result v2

    invoke-virtual {v0}, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/mediatek/mbrainlocalservice/appstate/AppStateIntentReceiver;->notifyChange(IILjava/lang/String;)V

    .line 36
    return-void
.end method
