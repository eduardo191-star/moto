.class public Lcom/android/server/display/state/DisplayStateController;
.super Ljava/lang/Object;
.source "DisplayStateController.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

.field private mDozeStateOverride:I

.field private mDozeStateOverrideReason:I

.field private mPerformScreenOffTransition:Z

.field private final mWindowManagerPolicy:Lcom/android/server/policy/WindowManagerPolicy;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 39
    return-void
.end method

.method public constructor <init>(Lcom/android/server/display/DisplayPowerProximityStateController;)V
    .registers 3
    .param p1, "displayPowerProximityStateController"    # Lcom/android/server/display/DisplayPowerProximityStateController;

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/display/state/DisplayStateController;->mPerformScreenOffTransition:Z

    .line 42
    iput v0, p0, Lcom/android/server/display/state/DisplayStateController;->mDozeStateOverride:I

    .line 43
    iput v0, p0, Lcom/android/server/display/state/DisplayStateController;->mDozeStateOverrideReason:I

    .line 51
    iput-object p1, p0, Lcom/android/server/display/state/DisplayStateController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    .line 53
    const-class v0, Lcom/android/server/policy/WindowManagerPolicy;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/policy/WindowManagerPolicy;

    iput-object v0, p0, Lcom/android/server/display/state/DisplayStateController;->mWindowManagerPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    .line 55
    return-void
.end method


# virtual methods
.method public dumpsys(Ljava/io/PrintWriter;)V
    .registers 4
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 142
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 143
    const-string v0, "DisplayStateController:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mPerformScreenOffTransition:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/state/DisplayStateController;->mPerformScreenOffTransition:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mDozeStateOverride="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/state/DisplayStateController;->mDozeStateOverride:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 147
    new-instance v0, Landroid/util/IndentingPrintWriter;

    const-string v1, " "

    invoke-direct {v0, p1, v1}, Landroid/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 148
    .local v0, "ipw":Landroid/util/IndentingPrintWriter;
    iget-object v1, p0, Lcom/android/server/display/state/DisplayStateController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    if-eqz v1, :cond_44

    .line 149
    iget-object v1, p0, Lcom/android/server/display/state/DisplayStateController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    invoke-virtual {v1, v0}, Lcom/android/server/display/DisplayPowerProximityStateController;->dumpLocal(Ljava/io/PrintWriter;)V

    .line 151
    :cond_44
    return-void
.end method

.method public overrideDozeScreenState(II)V
    .registers 3
    .param p1, "displayState"    # I
    .param p2, "reason"    # I

    .line 125
    iput p1, p0, Lcom/android/server/display/state/DisplayStateController;->mDozeStateOverride:I

    .line 126
    iput p2, p0, Lcom/android/server/display/state/DisplayStateController;->mDozeStateOverrideReason:I

    .line 127
    return-void
.end method

.method public shouldPerformScreenOffTransition()Z
    .registers 2

    .line 133
    iget-boolean v0, p0, Lcom/android/server/display/state/DisplayStateController;->mPerformScreenOffTransition:Z

    return v0
.end method

.method public updateDisplayState(Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;ZZ)Landroid/util/Pair;
    .registers 9
    .param p1, "displayPowerRequest"    # Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;
    .param p2, "isDisplayEnabled"    # Z
    .param p3, "isDisplayInTransition"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;",
            "ZZ)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 72
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/display/state/DisplayStateController;->mPerformScreenOffTransition:Z

    .line 77
    const/4 v0, 0x1

    .line 78
    .local v0, "reason":I
    iget v1, p1, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    packed-switch v1, :pswitch_data_66

    .line 108
    const/4 v1, 0x2

    .local v1, "state":I
    goto :goto_45

    .line 85
    .end local v1    # "state":I
    :pswitch_b
    const/4 v1, 0x0

    .line 86
    .local v1, "tnWindowManagerPolicyEx":Lcom/android/server/policy/ITnWindowManagerPolicyEx;
    iget-object v2, p0, Lcom/android/server/display/state/DisplayStateController;->mWindowManagerPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    if-eqz v2, :cond_16

    .line 87
    iget-object v2, p0, Lcom/android/server/display/state/DisplayStateController;->mWindowManagerPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    invoke-interface {v2}, Lcom/android/server/policy/WindowManagerPolicy;->getTnServiceEx()Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    move-result-object v1

    .line 89
    :cond_16
    if-eqz v1, :cond_29

    invoke-interface {v1}, Lcom/android/server/policy/ITnWindowManagerPolicyEx;->isInPocket()Z

    move-result v2

    if-eqz v2, :cond_29

    .line 90
    const/4 v2, 0x1

    .line 91
    .local v2, "state":I
    const-string v3, "DisplayStateController"

    const-string/jumbo v4, "updatePowerStateInternal: isInPocket, set STATE_OFF"

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    move v1, v2

    goto :goto_45

    .line 95
    .end local v2    # "state":I
    :cond_29
    iget v2, p0, Lcom/android/server/display/state/DisplayStateController;->mDozeStateOverride:I

    if-eqz v2, :cond_33

    .line 96
    iget v2, p0, Lcom/android/server/display/state/DisplayStateController;->mDozeStateOverride:I

    .line 97
    .restart local v2    # "state":I
    iget v0, p0, Lcom/android/server/display/state/DisplayStateController;->mDozeStateOverrideReason:I

    move v1, v2

    goto :goto_45

    .line 98
    .end local v2    # "state":I
    :cond_33
    iget v2, p1, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenState:I

    if-eqz v2, :cond_3d

    .line 99
    iget v2, p1, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenState:I

    .line 100
    .restart local v2    # "state":I
    iget v0, p1, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenStateReason:I

    move v1, v2

    goto :goto_45

    .line 102
    .end local v2    # "state":I
    :cond_3d
    const/4 v2, 0x3

    .line 104
    .restart local v2    # "state":I
    move v1, v2

    goto :goto_45

    .line 80
    .end local v1    # "tnWindowManagerPolicyEx":Lcom/android/server/policy/ITnWindowManagerPolicyEx;
    .end local v2    # "state":I
    :pswitch_40
    const/4 v1, 0x1

    .line 81
    .local v1, "state":I
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/android/server/display/state/DisplayStateController;->mPerformScreenOffTransition:Z

    .line 82
    nop

    .line 111
    :goto_45
    nop

    .line 113
    iget-object v2, p0, Lcom/android/server/display/state/DisplayStateController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    invoke-virtual {v2, p1, v1}, Lcom/android/server/display/DisplayPowerProximityStateController;->updateProximityState(Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;I)V

    .line 115
    if-eqz p2, :cond_57

    if-nez p3, :cond_57

    iget-object v2, p0, Lcom/android/server/display/state/DisplayStateController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    .line 116
    invoke-virtual {v2}, Lcom/android/server/display/DisplayPowerProximityStateController;->isScreenOffBecauseOfProximity()Z

    move-result v2

    if-eqz v2, :cond_58

    .line 117
    :cond_57
    const/4 v1, 0x1

    .line 120
    :cond_58
    new-instance v2, Landroid/util/Pair;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    :pswitch_data_66
    .packed-switch 0x0
        :pswitch_40
        :pswitch_b
    .end packed-switch
.end method
