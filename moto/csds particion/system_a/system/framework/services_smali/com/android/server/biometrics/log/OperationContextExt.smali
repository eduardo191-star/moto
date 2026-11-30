.class public Lcom/android/server/biometrics/log/OperationContextExt;
.super Ljava/lang/Object;
.source "OperationContextExt.java"


# instance fields
.field private final mAidlContext:Landroid/hardware/biometrics/common/OperationContext;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private mDockState:I

.field private mFoldState:I

.field private final mIsBP:Z

.field private mIsDisplayOn:Z

.field private mOrientation:I

.field private mSessionInfo:Lcom/android/server/biometrics/log/BiometricContextSessionInfo;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/hardware/biometrics/common/OperationContext;ZI)V
    .registers 6
    .param p1, "context"    # Landroid/hardware/biometrics/common/OperationContext;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "isBP"    # Z
    .param p3, "modality"    # I

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mIsDisplayOn:Z

    .line 49
    iput v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mDockState:I

    .line 50
    iput v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mOrientation:I

    .line 51
    iput v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mFoldState:I

    .line 66
    iput-object p1, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    .line 67
    iput-boolean p2, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mIsBP:Z

    .line 69
    const/4 v0, 0x2

    if-ne p3, v0, :cond_21

    .line 70
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    new-instance v1, Landroid/hardware/biometrics/common/OperationState$FingerprintOperationState;

    invoke-direct {v1}, Landroid/hardware/biometrics/common/OperationState$FingerprintOperationState;-><init>()V

    invoke-static {v1}, Landroid/hardware/biometrics/common/OperationState;->fingerprintOperationState(Landroid/hardware/biometrics/common/OperationState$FingerprintOperationState;)Landroid/hardware/biometrics/common/OperationState;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/biometrics/common/OperationContext;->operationState:Landroid/hardware/biometrics/common/OperationState;

    goto :goto_32

    .line 72
    :cond_21
    const/16 v0, 0x8

    if-ne p3, v0, :cond_32

    .line 73
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    new-instance v1, Landroid/hardware/biometrics/common/OperationState$FaceOperationState;

    invoke-direct {v1}, Landroid/hardware/biometrics/common/OperationState$FaceOperationState;-><init>()V

    invoke-static {v1}, Landroid/hardware/biometrics/common/OperationState;->faceOperationState(Landroid/hardware/biometrics/common/OperationState$FaceOperationState;)Landroid/hardware/biometrics/common/OperationState;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/biometrics/common/OperationContext;->operationState:Landroid/hardware/biometrics/common/OperationState;

    .line 76
    :cond_32
    :goto_32
    return-void
.end method

.method public constructor <init>(Z)V
    .registers 4
    .param p1, "isBP"    # Z

    .line 56
    new-instance v0, Landroid/hardware/biometrics/common/OperationContext;

    invoke-direct {v0}, Landroid/hardware/biometrics/common/OperationContext;-><init>()V

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/biometrics/log/OperationContextExt;-><init>(Landroid/hardware/biometrics/common/OperationContext;ZI)V

    .line 57
    return-void
.end method

.method public constructor <init>(ZI)V
    .registers 4
    .param p1, "isBP"    # Z
    .param p2, "modality"    # I

    .line 60
    new-instance v0, Landroid/hardware/biometrics/common/OperationContext;

    invoke-direct {v0}, Landroid/hardware/biometrics/common/OperationContext;-><init>()V

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/biometrics/log/OperationContextExt;-><init>(Landroid/hardware/biometrics/common/OperationContext;ZI)V

    .line 61
    return-void
.end method

.method private getAuthReason(Landroid/hardware/face/FaceAuthenticateOptions;)I
    .registers 3
    .param p1, "options"    # Landroid/hardware/face/FaceAuthenticateOptions;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/hardware/biometrics/common/AuthenticateReason$Face;
    .end annotation

    .line 155
    invoke-virtual {p1}, Landroid/hardware/face/FaceAuthenticateOptions;->getAuthenticateReason()I

    move-result v0

    packed-switch v0, :pswitch_data_20

    .line 177
    const/4 v0, 0x0

    return v0

    .line 175
    :pswitch_9
    const/16 v0, 0xa

    return v0

    .line 173
    :pswitch_c
    const/16 v0, 0x9

    return v0

    .line 171
    :pswitch_f
    const/16 v0, 0x8

    return v0

    .line 169
    :pswitch_12
    const/4 v0, 0x7

    return v0

    .line 167
    :pswitch_14
    const/4 v0, 0x6

    return v0

    .line 165
    :pswitch_16
    const/4 v0, 0x5

    return v0

    .line 163
    :pswitch_18
    const/4 v0, 0x4

    return v0

    .line 161
    :pswitch_1a
    const/4 v0, 0x3

    return v0

    .line 159
    :pswitch_1c
    const/4 v0, 0x2

    return v0

    .line 157
    :pswitch_1e
    const/4 v0, 0x1

    return v0

    :pswitch_data_20
    .packed-switch 0x1
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
        :pswitch_16
        :pswitch_14
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
    .end packed-switch
.end method

.method private getAuthReason(Landroid/hardware/fingerprint/FingerprintAuthenticateOptions;)I
    .registers 3
    .param p1, "options"    # Landroid/hardware/fingerprint/FingerprintAuthenticateOptions;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/hardware/biometrics/common/AuthenticateReason$Fingerprint;
    .end annotation

    .line 215
    const/4 v0, 0x0

    return v0
.end method

.method private getWakeReason(Landroid/hardware/face/FaceAuthenticateOptions;)I
    .registers 3
    .param p1, "options"    # Landroid/hardware/face/FaceAuthenticateOptions;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/hardware/biometrics/common/WakeReason;
    .end annotation

    .line 183
    invoke-virtual {p1}, Landroid/hardware/face/FaceAuthenticateOptions;->getWakeReason()I

    move-result v0

    sparse-switch v0, :sswitch_data_1c

    .line 209
    const/4 v0, 0x0

    return v0

    .line 199
    :sswitch_9
    const/16 v0, 0x9

    return v0

    .line 197
    :sswitch_c
    const/16 v0, 0x8

    return v0

    .line 195
    :sswitch_f
    const/4 v0, 0x7

    return v0

    .line 193
    :sswitch_11
    const/4 v0, 0x6

    return v0

    .line 191
    :sswitch_13
    const/4 v0, 0x4

    return v0

    .line 189
    :sswitch_15
    const/4 v0, 0x3

    return v0

    .line 187
    :sswitch_17
    const/4 v0, 0x2

    return v0

    .line 185
    :sswitch_19
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_1c
    .sparse-switch
        0x1 -> :sswitch_19
        0x4 -> :sswitch_17
        0x6 -> :sswitch_15
        0x7 -> :sswitch_13
        0xa -> :sswitch_11
        0xf -> :sswitch_f
        0x10 -> :sswitch_c
        0x11 -> :sswitch_9
    .end sparse-switch
.end method

.method private getWakeReason(Landroid/hardware/fingerprint/FingerprintAuthenticateOptions;)I
    .registers 3
    .param p1, "options"    # Landroid/hardware/fingerprint/FingerprintAuthenticateOptions;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/hardware/biometrics/common/WakeReason;
    .end annotation

    .line 220
    const/4 v0, 0x0

    return v0
.end method

.method private setFirstSessionId(Lcom/android/server/biometrics/log/BiometricContext;)V
    .registers 4
    .param p1, "biometricContext"    # Lcom/android/server/biometrics/log/BiometricContext;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 339
    iget-boolean v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mIsBP:Z

    if-eqz v0, :cond_1e

    .line 340
    invoke-interface {p1}, Lcom/android/server/biometrics/log/BiometricContext;->getBiometricPromptSessionInfo()Lcom/android/server/biometrics/log/BiometricContextSessionInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mSessionInfo:Lcom/android/server/biometrics/log/BiometricContextSessionInfo;

    .line 341
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mSessionInfo:Lcom/android/server/biometrics/log/BiometricContextSessionInfo;

    if-eqz v0, :cond_38

    .line 342
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    iget-object v1, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mSessionInfo:Lcom/android/server/biometrics/log/BiometricContextSessionInfo;

    invoke-virtual {v1}, Lcom/android/server/biometrics/log/BiometricContextSessionInfo;->getId()I

    move-result v1

    iput v1, v0, Landroid/hardware/biometrics/common/OperationContext;->id:I

    .line 343
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    const/4 v1, 0x1

    iput-byte v1, v0, Landroid/hardware/biometrics/common/OperationContext;->reason:B

    .line 344
    return-void

    .line 347
    :cond_1e
    invoke-interface {p1}, Lcom/android/server/biometrics/log/BiometricContext;->getKeyguardEntrySessionInfo()Lcom/android/server/biometrics/log/BiometricContextSessionInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mSessionInfo:Lcom/android/server/biometrics/log/BiometricContextSessionInfo;

    .line 348
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mSessionInfo:Lcom/android/server/biometrics/log/BiometricContextSessionInfo;

    if-eqz v0, :cond_38

    .line 349
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    iget-object v1, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mSessionInfo:Lcom/android/server/biometrics/log/BiometricContextSessionInfo;

    invoke-virtual {v1}, Lcom/android/server/biometrics/log/BiometricContextSessionInfo;->getId()I

    move-result v1

    iput v1, v0, Landroid/hardware/biometrics/common/OperationContext;->id:I

    .line 350
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    const/4 v1, 0x2

    iput-byte v1, v0, Landroid/hardware/biometrics/common/OperationContext;->reason:B

    .line 351
    return-void

    .line 356
    :cond_38
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    const/4 v1, 0x0

    iput v1, v0, Landroid/hardware/biometrics/common/OperationContext;->id:I

    .line 357
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    iput-byte v1, v0, Landroid/hardware/biometrics/common/OperationContext;->reason:B

    .line 358
    return-void
.end method

.method private static toAidlDisplayState(I)I
    .registers 2
    .param p0, "state"    # I
    .annotation build Landroid/hardware/biometrics/common/DisplayState;
    .end annotation

    .line 312
    packed-switch p0, :pswitch_data_e

    .line 322
    const/4 v0, 0x0

    return v0

    .line 314
    :pswitch_5
    const/4 v0, 0x4

    return v0

    .line 320
    :pswitch_7
    const/4 v0, 0x3

    return v0

    .line 318
    :pswitch_9
    const/4 v0, 0x2

    return v0

    .line 316
    :pswitch_b
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_e
    .packed-switch 0x1
        :pswitch_b
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private static toAidlFoldState(I)I
    .registers 2
    .param p0, "state"    # I
        .annotation build Landroid/hardware/biometrics/IBiometricContextListener$FoldState;
        .end annotation
    .end param
    .annotation build Landroid/hardware/biometrics/common/FoldState;
    .end annotation

    .line 327
    packed-switch p0, :pswitch_data_c

    .line 335
    const/4 v0, 0x0

    return v0

    .line 329
    :pswitch_5
    const/4 v0, 0x3

    return v0

    .line 331
    :pswitch_7
    const/4 v0, 0x2

    return v0

    .line 333
    :pswitch_9
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_c
    .packed-switch 0x1
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public getDisplayState()I
    .registers 2
    .annotation build Landroid/hardware/biometrics/common/DisplayState;
    .end annotation

    .line 259
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    iget v0, v0, Landroid/hardware/biometrics/common/OperationContext;->displayState:I

    return v0
.end method

.method public getDockState()I
    .registers 2

    .line 269
    iget v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mDockState:I

    return v0
.end method

.method public getFoldState()I
    .registers 2

    .line 274
    iget v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mFoldState:I

    return v0
.end method

.method public getId()I
    .registers 2

    .line 225
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    iget v0, v0, Landroid/hardware/biometrics/common/OperationContext;->id:I

    return v0
.end method

.method public getOperationState()Landroid/hardware/biometrics/common/OperationState;
    .registers 2

    .line 285
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    iget-object v0, v0, Landroid/hardware/biometrics/common/OperationContext;->operationState:Landroid/hardware/biometrics/common/OperationState;

    return-object v0
.end method

.method public getOrderAndIncrement()I
    .registers 3

    .line 230
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mSessionInfo:Lcom/android/server/biometrics/log/BiometricContextSessionInfo;

    .line 231
    .local v0, "info":Lcom/android/server/biometrics/log/BiometricContextSessionInfo;
    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/android/server/biometrics/log/BiometricContextSessionInfo;->getOrderAndIncrement()I

    move-result v1

    goto :goto_a

    :cond_9
    const/4 v1, -0x1

    :goto_a
    return v1
.end method

.method public getOrientation()I
    .registers 2

    .line 280
    iget v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mOrientation:I

    return v0
.end method

.method public getReason()B
    .registers 2
    .annotation build Landroid/hardware/biometrics/common/OperationReason;
    .end annotation

    .line 237
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    iget-byte v0, v0, Landroid/hardware/biometrics/common/OperationContext;->reason:B

    return v0
.end method

.method public getWakeReason()I
    .registers 2
    .annotation build Landroid/hardware/biometrics/common/WakeReason;
    .end annotation

    .line 243
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    iget v0, v0, Landroid/hardware/biometrics/common/OperationContext;->wakeReason:I

    return v0
.end method

.method public isAod()Z
    .registers 2

    .line 253
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    iget-boolean v0, v0, Landroid/hardware/biometrics/common/OperationContext;->isAod:Z

    return v0
.end method

.method public isCrypto()Z
    .registers 2

    .line 264
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    iget-boolean v0, v0, Landroid/hardware/biometrics/common/OperationContext;->isCrypto:Z

    return v0
.end method

.method public isDisplayOn()Z
    .registers 2

    .line 248
    iget-boolean v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mIsDisplayOn:Z

    return v0
.end method

.method public toAidlContext()Landroid/hardware/biometrics/common/OperationContext;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 94
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    return-object v0
.end method

.method public toAidlContext(Landroid/hardware/biometrics/AuthenticateOptions;)Landroid/hardware/biometrics/common/OperationContext;
    .registers 4
    .param p1, "options"    # Landroid/hardware/biometrics/AuthenticateOptions;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 106
    instance-of v0, p1, Landroid/hardware/face/FaceAuthenticateOptions;

    if-eqz v0, :cond_c

    .line 107
    move-object v0, p1

    check-cast v0, Landroid/hardware/face/FaceAuthenticateOptions;

    invoke-virtual {p0, v0}, Lcom/android/server/biometrics/log/OperationContextExt;->toAidlContext(Landroid/hardware/face/FaceAuthenticateOptions;)Landroid/hardware/biometrics/common/OperationContext;

    move-result-object v0

    return-object v0

    .line 109
    :cond_c
    instance-of v0, p1, Landroid/hardware/fingerprint/FingerprintAuthenticateOptions;

    if-eqz v0, :cond_18

    .line 110
    move-object v0, p1

    check-cast v0, Landroid/hardware/fingerprint/FingerprintAuthenticateOptions;

    invoke-virtual {p0, v0}, Lcom/android/server/biometrics/log/OperationContextExt;->toAidlContext(Landroid/hardware/fingerprint/FingerprintAuthenticateOptions;)Landroid/hardware/biometrics/common/OperationContext;

    move-result-object v0

    return-object v0

    .line 112
    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Authenticate options are invalid."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toAidlContext(Landroid/hardware/face/FaceAuthenticateOptions;)Landroid/hardware/biometrics/common/OperationContext;
    .registers 4
    .param p1, "options"    # Landroid/hardware/face/FaceAuthenticateOptions;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 124
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    .line 125
    invoke-direct {p0, p1}, Lcom/android/server/biometrics/log/OperationContextExt;->getAuthReason(Landroid/hardware/face/FaceAuthenticateOptions;)I

    move-result v1

    invoke-static {v1}, Landroid/hardware/biometrics/common/AuthenticateReason;->faceAuthenticateReason(I)Landroid/hardware/biometrics/common/AuthenticateReason;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/biometrics/common/OperationContext;->authenticateReason:Landroid/hardware/biometrics/common/AuthenticateReason;

    .line 126
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    invoke-direct {p0, p1}, Lcom/android/server/biometrics/log/OperationContextExt;->getWakeReason(Landroid/hardware/face/FaceAuthenticateOptions;)I

    move-result v1

    iput v1, v0, Landroid/hardware/biometrics/common/OperationContext;->wakeReason:I

    .line 128
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    return-object v0
.end method

.method public toAidlContext(Landroid/hardware/fingerprint/FingerprintAuthenticateOptions;)Landroid/hardware/biometrics/common/OperationContext;
    .registers 4
    .param p1, "options"    # Landroid/hardware/fingerprint/FingerprintAuthenticateOptions;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 140
    invoke-virtual {p1}, Landroid/hardware/fingerprint/FingerprintAuthenticateOptions;->getVendorReason()Landroid/hardware/biometrics/common/AuthenticateReason$Vendor;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 141
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    .line 142
    invoke-virtual {p1}, Landroid/hardware/fingerprint/FingerprintAuthenticateOptions;->getVendorReason()Landroid/hardware/biometrics/common/AuthenticateReason$Vendor;

    move-result-object v1

    invoke-static {v1}, Landroid/hardware/biometrics/common/AuthenticateReason;->vendorAuthenticateReason(Landroid/hardware/biometrics/common/AuthenticateReason$Vendor;)Landroid/hardware/biometrics/common/AuthenticateReason;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/biometrics/common/OperationContext;->authenticateReason:Landroid/hardware/biometrics/common/AuthenticateReason;

    goto :goto_1f

    .line 145
    :cond_13
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    .line 146
    invoke-direct {p0, p1}, Lcom/android/server/biometrics/log/OperationContextExt;->getAuthReason(Landroid/hardware/fingerprint/FingerprintAuthenticateOptions;)I

    move-result v1

    invoke-static {v1}, Landroid/hardware/biometrics/common/AuthenticateReason;->fingerprintAuthenticateReason(I)Landroid/hardware/biometrics/common/AuthenticateReason;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/biometrics/common/OperationContext;->authenticateReason:Landroid/hardware/biometrics/common/AuthenticateReason;

    .line 148
    :goto_1f
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    invoke-direct {p0, p1}, Lcom/android/server/biometrics/log/OperationContextExt;->getWakeReason(Landroid/hardware/fingerprint/FingerprintAuthenticateOptions;)I

    move-result v1

    iput v1, v0, Landroid/hardware/biometrics/common/OperationContext;->wakeReason:I

    .line 150
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    return-object v0
.end method

.method update(Lcom/android/server/biometrics/log/BiometricContext;Z)Lcom/android/server/biometrics/log/OperationContextExt;
    .registers 5
    .param p1, "biometricContext"    # Lcom/android/server/biometrics/log/BiometricContext;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "isCrypto"    # Z

    .line 290
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    invoke-interface {p1}, Lcom/android/server/biometrics/log/BiometricContext;->isAod()Z

    move-result v1

    iput-boolean v1, v0, Landroid/hardware/biometrics/common/OperationContext;->isAod:Z

    .line 291
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    invoke-interface {p1}, Lcom/android/server/biometrics/log/BiometricContext;->getDisplayState()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/biometrics/log/OperationContextExt;->toAidlDisplayState(I)I

    move-result v1

    iput v1, v0, Landroid/hardware/biometrics/common/OperationContext;->displayState:I

    .line 292
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    invoke-interface {p1}, Lcom/android/server/biometrics/log/BiometricContext;->getFoldState()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/biometrics/log/OperationContextExt;->toAidlFoldState(I)I

    move-result v1

    iput v1, v0, Landroid/hardware/biometrics/common/OperationContext;->foldState:I

    .line 293
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    iput-boolean p2, v0, Landroid/hardware/biometrics/common/OperationContext;->isCrypto:Z

    .line 295
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    iget-object v0, v0, Landroid/hardware/biometrics/common/OperationContext;->operationState:Landroid/hardware/biometrics/common/OperationState;

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    iget-object v0, v0, Landroid/hardware/biometrics/common/OperationContext;->operationState:Landroid/hardware/biometrics/common/OperationState;

    invoke-virtual {v0}, Landroid/hardware/biometrics/common/OperationState;->getTag()I

    move-result v0

    if-nez v0, :cond_42

    .line 297
    iget-object v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mAidlContext:Landroid/hardware/biometrics/common/OperationContext;

    iget-object v0, v0, Landroid/hardware/biometrics/common/OperationContext;->operationState:Landroid/hardware/biometrics/common/OperationState;

    invoke-virtual {v0}, Landroid/hardware/biometrics/common/OperationState;->getFingerprintOperationState()Landroid/hardware/biometrics/common/OperationState$FingerprintOperationState;

    move-result-object v0

    .line 298
    invoke-interface {p1}, Lcom/android/server/biometrics/log/BiometricContext;->isHardwareIgnoringTouches()Z

    move-result v1

    iput-boolean v1, v0, Landroid/hardware/biometrics/common/OperationState$FingerprintOperationState;->isHardwareIgnoringTouches:Z

    .line 300
    :cond_42
    invoke-direct {p0, p1}, Lcom/android/server/biometrics/log/OperationContextExt;->setFirstSessionId(Lcom/android/server/biometrics/log/BiometricContext;)V

    .line 302
    invoke-interface {p1}, Lcom/android/server/biometrics/log/BiometricContext;->isDisplayOn()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mIsDisplayOn:Z

    .line 303
    invoke-interface {p1}, Lcom/android/server/biometrics/log/BiometricContext;->getDockedState()I

    move-result v0

    iput v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mDockState:I

    .line 304
    invoke-interface {p1}, Lcom/android/server/biometrics/log/BiometricContext;->getFoldState()I

    move-result v0

    iput v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mFoldState:I

    .line 305
    invoke-interface {p1}, Lcom/android/server/biometrics/log/BiometricContext;->getCurrentRotation()I

    move-result v0

    iput v0, p0, Lcom/android/server/biometrics/log/OperationContextExt;->mOrientation:I

    .line 307
    return-object p0
.end method
