.class Lcom/mediatek/internal/telephony/RadioManager$PowerSM;
.super Lcom/android/internal/telephony/StateMachine;
.source "RadioManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/RadioManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PowerSM"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerIdleState;,
        Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;,
        Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOffState;
    }
.end annotation


# instance fields
.field private blacklist mCurrentModemCause:I

.field public blacklist mCurrentModemPower:Z

.field private blacklist mDesiredModemCause:I

.field public blacklist mDesiredModemPower:Z

.field protected blacklist mIdleState:Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerIdleState;

.field protected blacklist mPhoneBitMap:I

.field protected blacklist mTurnOffState:Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOffState;

.field protected blacklist mTurnOnState:Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;

.field private blacklist self:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/RadioManager;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmDesiredModemCause(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemCause:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmCurrentModemCause(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mCurrentModemCause:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msendEvent(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->sendEvent(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mupdateModemPowerState(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;ZII)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->updateModemPowerState(ZII)V

    return-void
.end method

.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/RadioManager;Ljava/lang/String;)V
    .registers 4
    .param p2, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1843
    iput-object p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    .line 1844
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/StateMachine;-><init>(Ljava/lang/String;)V

    .line 1823
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->self:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    .line 1825
    new-instance v0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerIdleState;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerIdleState;-><init>(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerIdleState-IA;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mIdleState:Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerIdleState;

    .line 1826
    new-instance v0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;-><init>(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState-IA;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mTurnOnState:Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;

    .line 1827
    new-instance v0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOffState;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOffState;-><init>(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOffState-IA;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mTurnOffState:Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOffState;

    .line 1845
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mCurrentModemPower:Z

    .line 1846
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemPower:Z

    .line 1847
    const/4 p1, 0x0

    iput p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mCurrentModemCause:I

    .line 1848
    iput p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemCause:I

    .line 1851
    iget-object p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mIdleState:Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerIdleState;

    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->addState(Lcom/android/internal/telephony/State;)V

    .line 1852
    iget-object p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mTurnOnState:Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;

    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->addState(Lcom/android/internal/telephony/State;)V

    .line 1853
    iget-object p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mTurnOffState:Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOffState;

    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->addState(Lcom/android/internal/telephony/State;)V

    .line 1854
    iget-object p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mIdleState:Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerIdleState;

    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->setInitialState(Lcom/android/internal/telephony/State;)V

    .line 1855
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/RadioManager$PowerSM;
    .param p1, "x1"    # Ljava/lang/String;

    .line 1822
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist sendEvent(I)V
    .registers 4
    .param p1, "event"    # I

    .line 1910
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendEvent: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/mediatek/internal/telephony/RadioManager$PowerEvent;->print(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RadioManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1911
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    .line 1912
    .local v0, "msg":Landroid/os/Message;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1913
    return-void
.end method

.method private blacklist sendEvent(II)V
    .registers 5
    .param p1, "event"    # I
    .param p2, "arg1"    # I

    .line 1903
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendEvent: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/mediatek/internal/telephony/RadioManager$PowerEvent;->print(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RadioManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1904
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    .line 1905
    .local v0, "msg":Landroid/os/Message;
    iput p2, v0, Landroid/os/Message;->arg1:I

    .line 1906
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1907
    return-void
.end method

.method private blacklist updateModemPowerState(ZII)V
    .registers 9
    .param p1, "power"    # Z
    .param p2, "phoneBitMap"    # I
    .param p3, "cause"    # I

    .line 1859
    xor-int/lit8 v0, p1, 0x1

    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isUnderCryptKeeper()Z

    move-result v1

    and-int/2addr v0, v1

    if-eqz v0, :cond_f

    .line 1860
    const-string v0, "Skip MODEM_POWER_OFF due to CryptKeeper mode"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->log(Ljava/lang/String;)V

    .line 1861
    return-void

    .line 1863
    :cond_f
    iput p2, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mPhoneBitMap:I

    .line 1864
    const/4 v0, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, p3, :cond_3c

    .line 1865
    iget-object v4, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    iget-boolean v4, v4, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-ne v4, v3, :cond_35

    .line 1866
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemConfigEnabled()Z

    move-result v4

    if-eqz v4, :cond_35

    .line 1867
    iget v4, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemCause:I

    or-int/2addr v1, v4

    iput v1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemCause:I

    .line 1868
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$fgetmIsWifiOn(Lcom/mediatek/internal/telephony/RadioManager;)Z

    move-result v1

    if-eqz v1, :cond_33

    .line 1870
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemPower:Z

    goto :goto_35

    .line 1873
    :cond_33
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemPower:Z

    .line 1876
    :cond_35
    :goto_35
    if-eqz p1, :cond_38

    move v2, v3

    :cond_38
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->sendEvent(I)V

    goto :goto_81

    .line 1877
    :cond_3c
    if-ne v2, p3, :cond_4c

    .line 1879
    iget v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemCause:I

    or-int/2addr v0, v2

    iput v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemCause:I

    .line 1880
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemPower:Z

    .line 1881
    if-eqz p1, :cond_48

    move v2, v3

    :cond_48
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->sendEvent(I)V

    goto :goto_81

    .line 1882
    :cond_4c
    const/16 v1, 0x10

    if-ne v1, p3, :cond_5b

    .line 1884
    iget v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemCause:I

    or-int/2addr v0, v1

    iput v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemCause:I

    .line 1885
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemPower:Z

    .line 1886
    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->sendEvent(I)V

    goto :goto_81

    .line 1887
    :cond_5b
    const/16 v1, 0x8

    if-ne v1, p3, :cond_6d

    .line 1889
    iget v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemCause:I

    or-int/2addr v0, v1

    iput v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemCause:I

    .line 1890
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemPower:Z

    .line 1891
    if-eqz p1, :cond_69

    move v2, v3

    :cond_69
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->sendEvent(I)V

    goto :goto_81

    .line 1892
    :cond_6d
    const/16 v1, 0x40

    if-ne v1, p3, :cond_79

    .line 1894
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mCurrentModemPower:Z

    .line 1895
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemPower:Z

    .line 1896
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->sendEvent(I)V

    goto :goto_81

    .line 1897
    :cond_79
    const/16 v0, 0x80

    if-ne v0, p3, :cond_81

    .line 1898
    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->sendEvent(I)V

    .line 1900
    :cond_81
    :goto_81
    return-void
.end method
