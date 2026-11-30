.class public abstract Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;
.super Ljava/lang/Object;
.source "BiometricStateListener_wrap.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap$AuthenticationState;,
        Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap$State;
    }
.end annotation


# static fields
.field public static final STATE_AUTH_OTHER:I = 0x4

.field public static final STATE_BP_AUTH:I = 0x3

.field public static final STATE_ENROLLING:I = 0x1

.field public static final STATE_IDLE:I = 0x0

.field public static final STATE_KEYGUARD_AUTH:I = 0x2

.field public static final STATE_NEW:I = 0x0

.field public static final STATE_PRE_STARTED:I = 0xa

.field public static final STATE_PRE_STOPPED:I = 0xb

.field public static final STATE_STARTED:I = 0x1

.field public static final STATE_STARTED_PAUSED:I = 0x2

.field public static final STATE_STARTED_PAUSED_ATTEMPTED:I = 0x3

.field public static final STATE_STOPPED:I = 0x4

.field public static final STATE_TAP_GESTURE_STARTED:I = 0xc

.field public static final STATE_TAP_GESTURE_STOPPED:I = 0xd


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    return-void
.end method

.method public static authenticationStateToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "state"    # I

    .line 127
    packed-switch p0, :pswitch_data_22

    .line 147
    :pswitch_3
    const-string v0, "UNKNOWN STATE"

    return-object v0

    .line 145
    :pswitch_6
    const-string v0, "STATE_TAP_GESTURE_STOPPED"

    return-object v0

    .line 143
    :pswitch_9
    const-string v0, "STATE_TAP_GESTURE_STARTED"

    return-object v0

    .line 133
    :pswitch_c
    const-string v0, "STATE_PRE_STOPPED"

    return-object v0

    .line 131
    :pswitch_f
    const-string v0, "STATE_PRE_STARTED"

    return-object v0

    .line 141
    :pswitch_12
    const-string v0, "STATE_STOPPED"

    return-object v0

    .line 139
    :pswitch_15
    const-string v0, "STATE_STARTED_PAUSED_ATTEMPTED"

    return-object v0

    .line 137
    :pswitch_18
    const-string v0, "STATE_STARTED_PAUSED"

    return-object v0

    .line 135
    :pswitch_1b
    const-string v0, "STATE_STARTED"

    return-object v0

    .line 129
    :pswitch_1e
    const-string v0, "STATE_NEW"

    return-object v0

    nop

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method public static stateToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "state"    # I

    .line 106
    packed-switch p0, :pswitch_data_16

    .line 118
    const-string v0, "UNKNOWN STATE"

    return-object v0

    .line 116
    :pswitch_6
    const-string v0, "STATE_AUTH_OTHER"

    return-object v0

    .line 114
    :pswitch_9
    const-string v0, "STATE_BP_AUTH"

    return-object v0

    .line 112
    :pswitch_c
    const-string v0, "STATE_KEYGUARD_AUTH"

    return-object v0

    .line 110
    :pswitch_f
    const-string v0, "STATE_ENROLLING"

    return-object v0

    .line 108
    :pswitch_12
    const-string v0, "STATE_IDLE"

    return-object v0

    nop

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method


# virtual methods
.method public onAuthenticationStateChanged(I)V
    .registers 2
    .param p1, "newState"    # I

    .line 87
    return-void
.end method

.method public onBiometricAction(I)V
    .registers 2
    .param p1, "action"    # I

    .line 94
    return-void
.end method

.method public onEnrollmentsChanged(IIZ)V
    .registers 4
    .param p1, "userId"    # I
    .param p2, "sensorId"    # I
    .param p3, "hasEnrollments"    # Z

    .line 100
    return-void
.end method

.method public onStateChanged(I)V
    .registers 2
    .param p1, "newState"    # I

    .line 80
    return-void
.end method
