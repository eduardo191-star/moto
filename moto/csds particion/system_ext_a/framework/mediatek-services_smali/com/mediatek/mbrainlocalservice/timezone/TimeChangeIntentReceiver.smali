.class public Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver;
.super Landroid/content/BroadcastReceiver;
.source "TimeChangeIntentReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;
    }
.end annotation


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

.field private mTimeChangeStatus:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;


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

    .line 25
    .local p1, "mbrainWrapperChecker":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/lang/Boolean;>;"
    .local p2, "mbrainWrapperGetter":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;>;"
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 19
    const-string v0, "TimeChangeIntentReceiver"

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver;->TAG:Ljava/lang/String;

    .line 23
    sget-object v0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver;->mTimeChangeStatus:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    .line 26
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver;->mMbrainWrapperChecker:Ljava/util/function/Supplier;

    .line 27
    iput-object p2, p0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver;->mMbrainWrapperGetter:Ljava/util/function/Supplier;

    .line 28
    return-void
.end method

.method private notifyChange()V
    .registers 5

    .line 47
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver;->mMbrainWrapperChecker:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const-string v1, "TimeChangeIntentReceiver"

    if-eqz v0, :cond_3b

    .line 49
    :try_start_10
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver;->mTimeChangeStatus:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    .line 50
    invoke-virtual {v0}, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->getValue()I

    move-result v0

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeHelper;->getTimeZoneId()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeHelper;->getCurrentDateAndTime()Ljava/lang/String;

    move-result-object v3

    .line 49
    invoke-static {v0, v2, v3}, Lcom/mediatek/mbrainlocalservice/helper/NotifyMessageHelper;->generateTimeChangeNotifyMsg(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 51
    .local v0, "notifyMsg":Ljava/lang/String;
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 53
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver;->mMbrainWrapperGetter:Ljava/util/function/Supplier;

    invoke-interface {v2}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-virtual {v2, v0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyTimeChangeToService(Ljava/lang/String;)V
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_33} :catch_34

    goto :goto_3a

    .line 55
    .end local v0    # "notifyMsg":Ljava/lang/String;
    :catch_34
    move-exception v0

    .line 56
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "notifyChange RemoteException"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_3a
    :goto_3a
    goto :goto_40

    .line 59
    :cond_3b
    const-string v0, "notifyChange failed"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    :goto_40
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 31
    if-nez p2, :cond_3

    .line 32
    return-void

    .line 35
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 36
    .local v0, "action":Ljava/lang/String;
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 37
    sget-object v1, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->TIMEZONE:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    iput-object v1, p0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver;->mTimeChangeStatus:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    goto :goto_20

    .line 38
    :cond_14
    const-string v1, "android.intent.action.TIME_SET"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 39
    sget-object v1, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->TIME:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    iput-object v1, p0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver;->mTimeChangeStatus:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    .line 42
    :cond_20
    :goto_20
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeHelper;->updateTimeZone()V

    .line 43
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver;->notifyChange()V

    .line 44
    return-void
.end method
