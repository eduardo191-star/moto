.class Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;
.super Lcom/android/internal/telephony/State;
.source "RadioManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/RadioManager$PowerSM;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PowerTurnOnState"
.end annotation


# instance fields
.field final synthetic blacklist this$1:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1984
    iput-object p1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;->this$1:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    invoke-direct {p0}, Lcom/android/internal/telephony/State;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;-><init>(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;)V

    return-void
.end method


# virtual methods
.method public blacklist enter()V
    .registers 4

    .line 1987
    const-string v0, "RadioManager"

    const-string v1, "PowerTurnOnState: enter"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1989
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;->this$1:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/RadioManager;->waitForReady(Z)Z

    move-result v0

    if-nez v0, :cond_50

    .line 1990
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkProxyController;->getInstance()Lcom/android/internal/telephony/ProxyController;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/MtkProxyController;

    .line 1991
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkProxyController;->isCapabilitySwitching()Z

    move-result v0

    if-nez v0, :cond_50

    .line 1992
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;->this$1:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$fgetmPowerSM(Lcom/mediatek/internal/telephony/RadioManager;)Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    move-result-object v0

    iput-boolean v1, v0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mCurrentModemPower:Z

    .line 1993
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;->this$1:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$fgetmPowerSM(Lcom/mediatek/internal/telephony/RadioManager;)Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;->this$1:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$fgetmPowerSM(Lcom/mediatek/internal/telephony/RadioManager;)Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->-$$Nest$fgetmDesiredModemCause(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;)I

    move-result v2

    invoke-static {v0, v2}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->-$$Nest$fputmCurrentModemCause(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;I)V

    .line 1994
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;->this$1:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;->this$1:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$fgetmPowerSM(Lcom/mediatek/internal/telephony/RadioManager;)Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    move-result-object v2

    iget v2, v2, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mPhoneBitMap:I

    invoke-static {v0, v1, v2}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$msetModemPower(Lcom/mediatek/internal/telephony/RadioManager;ZI)V

    .line 1996
    :cond_50
    return-void
.end method

.method public blacklist exit()V
    .registers 3

    .line 1999
    const-string v0, "RadioManager"

    const-string v1, "PowerTurnOnState: exit"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2000
    return-void
.end method

.method public blacklist processMessage(Landroid/os/Message;)Z
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 2003
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "processMessage: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager$PowerEvent;->print(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RadioManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2004
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_5c

    .line 2014
    :pswitch_24
    const-string v0, "un-expected event, stay at PowerTurnOnState"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5a

    .line 2011
    :pswitch_2a
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;->this$1:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$fgetmPowerSM(Lcom/mediatek/internal/telephony/RadioManager;)Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;->this$1:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$fgetmPowerSM(Lcom/mediatek/internal/telephony/RadioManager;)Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    move-result-object v1

    iget-object v1, v1, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mIdleState:Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerIdleState;

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->transitionTo(Lcom/android/internal/telephony/IState;)V

    .line 2012
    goto :goto_5a

    .line 2006
    :pswitch_40
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;->this$1:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iput-boolean v2, v0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mCurrentModemPower:Z

    .line 2007
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;->this$1:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$fgetmPowerSM(Lcom/mediatek/internal/telephony/RadioManager;)Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerTurnOnState;->this$1:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$fgetmPowerSM(Lcom/mediatek/internal/telephony/RadioManager;)Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    move-result-object v1

    iget-object v1, v1, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mIdleState:Lcom/mediatek/internal/telephony/RadioManager$PowerSM$PowerIdleState;

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->transitionTo(Lcom/android/internal/telephony/IState;)V

    .line 2008
    nop

    .line 2016
    :goto_5a
    return v2

    nop

    :pswitch_data_5c
    .packed-switch 0x3
        :pswitch_40
        :pswitch_2a
        :pswitch_24
        :pswitch_2a
    .end packed-switch
.end method
