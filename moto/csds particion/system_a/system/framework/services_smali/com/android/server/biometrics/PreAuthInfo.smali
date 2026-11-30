.class Lcom/android/server/biometrics/PreAuthInfo;
.super Ljava/lang/Object;
.source "PreAuthInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/biometrics/PreAuthInfo$AuthenticatorStatus;
    }
.end annotation


# static fields
.field static final AUTHENTICATOR_OK:I = 0x1

.field static final BIOMETRIC_DISABLED_BY_DEVICE_POLICY:I = 0x3

.field static final BIOMETRIC_HARDWARE_NOT_DETECTED:I = 0x6

.field static final BIOMETRIC_INSUFFICIENT_STRENGTH:I = 0x4

.field static final BIOMETRIC_INSUFFICIENT_STRENGTH_AFTER_DOWNGRADE:I = 0x5

.field static final BIOMETRIC_LOCKOUT_PERMANENT:I = 0xb

.field static final BIOMETRIC_LOCKOUT_TIMED:I = 0xa

.field static final BIOMETRIC_NOT_ENABLED_FOR_APPS:I = 0x8

.field static final BIOMETRIC_NOT_ENROLLED:I = 0x7

.field static final BIOMETRIC_NO_HARDWARE:I = 0x2

.field static final BIOMETRIC_SENSOR_PRIVACY_ENABLED:I = 0xc

.field static final CREDENTIAL_NOT_ENROLLED:I = 0x9

.field private static final TAG:Ljava/lang/String; = "BiometricService/PreAuthInfo"


# instance fields
.field final confirmationRequested:Z

.field final context:Landroid/content/Context;

.field final credentialAvailable:Z

.field final credentialRequested:Z

.field final eligibleSensors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/server/biometrics/BiometricSensor;",
            ">;"
        }
    .end annotation
.end field

.field final ignoreEnrollmentState:Z

.field final ineligibleSensors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lcom/android/server/biometrics/BiometricSensor;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mBiometricCameraManager:Lcom/android/server/biometrics/BiometricCameraManager;

.field private final mBiometricRequested:Z

.field private final mBiometricStrengthRequested:I

.field final userId:I


# direct methods
.method private constructor <init>(ZIZLjava/util/List;Ljava/util/List;ZZZILandroid/content/Context;Lcom/android/server/biometrics/BiometricCameraManager;)V
    .registers 12
    .param p1, "biometricRequested"    # Z
    .param p2, "biometricStrengthRequested"    # I
    .param p3, "credentialRequested"    # Z
    .param p6, "credentialAvailable"    # Z
    .param p7, "confirmationRequested"    # Z
    .param p8, "ignoreEnrollmentState"    # Z
    .param p9, "userId"    # I
    .param p10, "context"    # Landroid/content/Context;
    .param p11, "biometricCameraManager"    # Lcom/android/server/biometrics/BiometricCameraManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZIZ",
            "Ljava/util/List<",
            "Lcom/android/server/biometrics/BiometricSensor;",
            ">;",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lcom/android/server/biometrics/BiometricSensor;",
            "Ljava/lang/Integer;",
            ">;>;ZZZI",
            "Landroid/content/Context;",
            "Lcom/android/server/biometrics/BiometricCameraManager;",
            ")V"
        }
    .end annotation

    .line 81
    .local p4, "eligibleSensors":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/biometrics/BiometricSensor;>;"
    .local p5, "ineligibleSensors":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-boolean p1, p0, Lcom/android/server/biometrics/PreAuthInfo;->mBiometricRequested:Z

    .line 83
    iput p2, p0, Lcom/android/server/biometrics/PreAuthInfo;->mBiometricStrengthRequested:I

    .line 84
    iput-object p11, p0, Lcom/android/server/biometrics/PreAuthInfo;->mBiometricCameraManager:Lcom/android/server/biometrics/BiometricCameraManager;

    .line 85
    iput-boolean p3, p0, Lcom/android/server/biometrics/PreAuthInfo;->credentialRequested:Z

    .line 87
    iput-object p4, p0, Lcom/android/server/biometrics/PreAuthInfo;->eligibleSensors:Ljava/util/List;

    .line 88
    iput-object p5, p0, Lcom/android/server/biometrics/PreAuthInfo;->ineligibleSensors:Ljava/util/List;

    .line 89
    iput-boolean p6, p0, Lcom/android/server/biometrics/PreAuthInfo;->credentialAvailable:Z

    .line 90
    iput-boolean p7, p0, Lcom/android/server/biometrics/PreAuthInfo;->confirmationRequested:Z

    .line 91
    iput-boolean p8, p0, Lcom/android/server/biometrics/PreAuthInfo;->ignoreEnrollmentState:Z

    .line 92
    iput p9, p0, Lcom/android/server/biometrics/PreAuthInfo;->userId:I

    .line 93
    iput-object p10, p0, Lcom/android/server/biometrics/PreAuthInfo;->context:Landroid/content/Context;

    .line 94
    return-void
.end method

.method private calculateErrorByPriority()Landroid/util/Pair;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Lcom/android/server/biometrics/BiometricSensor;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 274
    const/4 v0, 0x0

    .line 275
    .local v0, "sensorNotEnrolled":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .line 276
    .local v1, "sensorLockout":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;"
    const/4 v2, 0x0

    .line 277
    .local v2, "hardwareNotDetected":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;"
    iget-object v3, p0, Lcom/android/server/biometrics/PreAuthInfo;->ineligibleSensors:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    .line 278
    .local v4, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;"
    iget-object v5, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 279
    .local v5, "status":I
    const/16 v6, 0xa

    if-eq v5, v6, :cond_25

    const/16 v6, 0xb

    if-ne v5, v6, :cond_26

    .line 280
    :cond_25
    move-object v1, v4

    .line 282
    :cond_26
    const/4 v6, 0x7

    if-ne v5, v6, :cond_2a

    .line 283
    move-object v0, v4

    .line 285
    :cond_2a
    const/4 v6, 0x6

    if-ne v5, v6, :cond_2e

    .line 286
    move-object v2, v4

    .line 288
    .end local v4    # "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;"
    .end local v5    # "status":I
    :cond_2e
    goto :goto_9

    .line 292
    :cond_2f
    if-eqz v1, :cond_32

    .line 293
    return-object v1

    .line 296
    :cond_32
    if-eqz v2, :cond_35

    .line 297
    return-object v2

    .line 303
    :cond_35
    if-eqz v0, :cond_38

    .line 304
    return-object v0

    .line 306
    :cond_38
    iget-object v3, p0, Lcom/android/server/biometrics/PreAuthInfo;->ineligibleSensors:Ljava/util/List;

    const/4 v4, 0x0

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    return-object v3
.end method

.method static create(Landroid/app/trust/ITrustManager;Landroid/app/admin/DevicePolicyManager;Lcom/android/server/biometrics/BiometricService$SettingObserver;Ljava/util/List;ILandroid/hardware/biometrics/PromptInfo;Ljava/lang/String;ZLandroid/content/Context;Lcom/android/server/biometrics/BiometricCameraManager;)Lcom/android/server/biometrics/PreAuthInfo;
    .registers 30
    .param p0, "trustManager"    # Landroid/app/trust/ITrustManager;
    .param p1, "devicePolicyManager"    # Landroid/app/admin/DevicePolicyManager;
    .param p2, "settingObserver"    # Lcom/android/server/biometrics/BiometricService$SettingObserver;
    .param p4, "userId"    # I
    .param p5, "promptInfo"    # Landroid/hardware/biometrics/PromptInfo;
    .param p6, "opPackageName"    # Ljava/lang/String;
    .param p7, "checkDevicePolicyManager"    # Z
    .param p8, "context"    # Landroid/content/Context;
    .param p9, "biometricCameraManager"    # Lcom/android/server/biometrics/BiometricCameraManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/trust/ITrustManager;",
            "Landroid/app/admin/DevicePolicyManager;",
            "Lcom/android/server/biometrics/BiometricService$SettingObserver;",
            "Ljava/util/List<",
            "Lcom/android/server/biometrics/BiometricSensor;",
            ">;I",
            "Landroid/hardware/biometrics/PromptInfo;",
            "Ljava/lang/String;",
            "Z",
            "Landroid/content/Context;",
            "Lcom/android/server/biometrics/BiometricCameraManager;",
            ")",
            "Lcom/android/server/biometrics/PreAuthInfo;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 105
    .local p3, "sensors":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/biometrics/BiometricSensor;>;"
    invoke-virtual/range {p5 .. p5}, Landroid/hardware/biometrics/PromptInfo;->isConfirmationRequested()Z

    move-result v12

    .line 106
    .local v12, "confirmationRequested":Z
    invoke-static/range {p5 .. p5}, Lcom/android/server/biometrics/Utils;->isBiometricRequested(Landroid/hardware/biometrics/PromptInfo;)Z

    move-result v13

    .line 107
    .local v13, "biometricRequested":Z
    invoke-static/range {p5 .. p5}, Lcom/android/server/biometrics/Utils;->getPublicBiometricStrength(Landroid/hardware/biometrics/PromptInfo;)I

    move-result v14

    .line 108
    .local v14, "requestedStrength":I
    invoke-static/range {p5 .. p5}, Lcom/android/server/biometrics/Utils;->isCredentialRequested(Landroid/hardware/biometrics/PromptInfo;)Z

    move-result v15

    .line 110
    .local v15, "credentialRequested":Z
    nop

    .line 111
    invoke-virtual/range {p8 .. p8}, Landroid/content/Context;->getDeviceId()I

    move-result v0

    .line 110
    move-object/from16 v11, p0

    move/from16 v10, p4

    invoke-interface {v11, v10, v0}, Landroid/app/trust/ITrustManager;->isDeviceSecure(II)Z

    move-result v16

    .line 119
    .local v16, "credentialAvailable":Z
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v9, v0

    .line 120
    .local v9, "eligibleSensors":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/biometrics/BiometricSensor;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v0

    .line 122
    .local v8, "ineligibleSensors":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;>;"
    if-eqz v13, :cond_b8

    .line 123
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_2f
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b1

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/android/server/biometrics/BiometricSensor;

    .line 125
    .local v7, "sensor":Lcom/android/server/biometrics/BiometricSensor;
    nop

    .line 128
    invoke-virtual/range {p5 .. p5}, Landroid/hardware/biometrics/PromptInfo;->getAllowedSensorIds()Ljava/util/List;

    move-result-object v18

    .line 129
    invoke-virtual/range {p5 .. p5}, Landroid/hardware/biometrics/PromptInfo;->isIgnoreEnrollmentState()Z

    move-result v19

    .line 125
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object v2, v7

    move/from16 v3, p4

    move-object/from16 v4, p6

    move/from16 v5, p7

    move v6, v14

    move-object v10, v7

    .end local v7    # "sensor":Lcom/android/server/biometrics/BiometricSensor;
    .local v10, "sensor":Lcom/android/server/biometrics/BiometricSensor;
    move-object/from16 v7, v18

    move-object v11, v8

    .end local v8    # "ineligibleSensors":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;>;"
    .local v11, "ineligibleSensors":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;>;"
    move/from16 v8, v19

    move/from16 v18, v12

    move-object v12, v9

    .end local v9    # "eligibleSensors":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/biometrics/BiometricSensor;>;"
    .local v12, "eligibleSensors":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/biometrics/BiometricSensor;>;"
    .local v18, "confirmationRequested":Z
    move-object/from16 v9, p9

    invoke-static/range {v0 .. v9}, Lcom/android/server/biometrics/PreAuthInfo;->getStatusForBiometricAuthenticator(Landroid/app/admin/DevicePolicyManager;Lcom/android/server/biometrics/BiometricService$SettingObserver;Lcom/android/server/biometrics/BiometricSensor;ILjava/lang/String;ZILjava/util/List;ZLcom/android/server/biometrics/BiometricCameraManager;)I

    move-result v0

    .line 132
    .local v0, "status":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Package: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v9, p6

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Sensor ID: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v10, Lcom/android/server/biometrics/BiometricSensor;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Modality: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v10, Lcom/android/server/biometrics/BiometricSensor;->modality:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Status: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BiometricService/PreAuthInfo"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    const/4 v1, 0x1

    if-ne v0, v1, :cond_9b

    .line 145
    invoke-interface {v12, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a7

    .line 147
    :cond_9b
    new-instance v1, Landroid/util/Pair;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v1, v10, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    .end local v0    # "status":I
    .end local v10    # "sensor":Lcom/android/server/biometrics/BiometricSensor;
    :goto_a7
    move/from16 v10, p4

    move-object v8, v11

    move-object v9, v12

    move/from16 v12, v18

    move-object/from16 v11, p0

    goto/16 :goto_2f

    .line 123
    .end local v11    # "ineligibleSensors":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;>;"
    .end local v18    # "confirmationRequested":Z
    .restart local v8    # "ineligibleSensors":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;>;"
    .restart local v9    # "eligibleSensors":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/biometrics/BiometricSensor;>;"
    .local v12, "confirmationRequested":Z
    :cond_b1
    move-object v11, v8

    move/from16 v18, v12

    move-object v12, v9

    move-object/from16 v9, p6

    .end local v8    # "ineligibleSensors":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;>;"
    .end local v9    # "eligibleSensors":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/biometrics/BiometricSensor;>;"
    .restart local v11    # "ineligibleSensors":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;>;"
    .local v12, "eligibleSensors":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/biometrics/BiometricSensor;>;"
    .restart local v18    # "confirmationRequested":Z
    goto :goto_be

    .line 122
    .end local v11    # "ineligibleSensors":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;>;"
    .end local v18    # "confirmationRequested":Z
    .restart local v8    # "ineligibleSensors":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;>;"
    .restart local v9    # "eligibleSensors":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/biometrics/BiometricSensor;>;"
    .local v12, "confirmationRequested":Z
    :cond_b8
    move-object v11, v8

    move/from16 v18, v12

    move-object v12, v9

    move-object/from16 v9, p6

    .line 152
    .end local v8    # "ineligibleSensors":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;>;"
    .end local v9    # "eligibleSensors":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/biometrics/BiometricSensor;>;"
    .restart local v11    # "ineligibleSensors":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;>;"
    .local v12, "eligibleSensors":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/biometrics/BiometricSensor;>;"
    .restart local v18    # "confirmationRequested":Z
    :goto_be
    new-instance v17, Lcom/android/server/biometrics/PreAuthInfo;

    .line 154
    invoke-virtual/range {p5 .. p5}, Landroid/hardware/biometrics/PromptInfo;->isIgnoreEnrollmentState()Z

    move-result v8

    move-object/from16 v0, v17

    move v1, v13

    move v2, v14

    move v3, v15

    move-object v4, v12

    move-object v5, v11

    move/from16 v6, v16

    move/from16 v7, v18

    move/from16 v9, p4

    move-object/from16 v10, p8

    move-object/from16 v19, v11

    .end local v11    # "ineligibleSensors":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;>;"
    .local v19, "ineligibleSensors":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;>;"
    move-object/from16 v11, p9

    invoke-direct/range {v0 .. v11}, Lcom/android/server/biometrics/PreAuthInfo;-><init>(ZIZLjava/util/List;Ljava/util/List;ZZZILandroid/content/Context;Lcom/android/server/biometrics/BiometricCameraManager;)V

    .line 152
    return-object v17
.end method

.method private getInternalStatus()Landroid/util/Pair;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 319
    const/4 v0, 0x0

    .line 321
    .local v0, "modality":I
    const/4 v1, 0x0

    .line 322
    .local v1, "cameraPrivacyEnabled":Z
    iget-object v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->mBiometricCameraManager:Lcom/android/server/biometrics/BiometricCameraManager;

    if-eqz v2, :cond_c

    .line 323
    iget-object v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->mBiometricCameraManager:Lcom/android/server/biometrics/BiometricCameraManager;

    invoke-interface {v2}, Lcom/android/server/biometrics/BiometricCameraManager;->isCameraPrivacyEnabled()Z

    move-result v1

    .line 326
    :cond_c
    iget-boolean v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->mBiometricRequested:Z

    const-string v3, "BiometricService/PreAuthInfo"

    const/16 v4, 0x8

    if-eqz v2, :cond_70

    iget-boolean v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->credentialRequested:Z

    if-eqz v2, :cond_70

    .line 327
    iget-boolean v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->credentialAvailable:Z

    if-nez v2, :cond_24

    iget-object v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->eligibleSensors:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_25

    :cond_24
    goto :goto_48

    .line 347
    :cond_25
    iget-object v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->ineligibleSensors:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_42

    .line 348
    invoke-direct {p0}, Lcom/android/server/biometrics/PreAuthInfo;->calculateErrorByPriority()Landroid/util/Pair;

    move-result-object v2

    .line 349
    .local v2, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;"
    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Lcom/android/server/biometrics/BiometricSensor;

    iget v4, v4, Lcom/android/server/biometrics/BiometricSensor;->modality:I

    or-int/2addr v0, v4

    .line 350
    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 351
    .local v2, "status":I
    goto/16 :goto_d0

    .line 352
    .end local v2    # "status":I
    :cond_42
    or-int/lit8 v0, v0, 0x1

    .line 353
    const/16 v2, 0x9

    .restart local v2    # "status":I
    goto/16 :goto_d0

    .line 328
    .end local v2    # "status":I
    :goto_48
    iget-object v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->eligibleSensors:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/biometrics/BiometricSensor;

    .line 329
    .local v5, "sensor":Lcom/android/server/biometrics/BiometricSensor;
    iget v6, v5, Lcom/android/server/biometrics/BiometricSensor;->modality:I

    or-int/2addr v0, v6

    .line 330
    .end local v5    # "sensor":Lcom/android/server/biometrics/BiometricSensor;
    goto :goto_4e

    .line 332
    :cond_5e
    iget-boolean v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->credentialAvailable:Z

    if-eqz v2, :cond_67

    .line 333
    or-int/lit8 v0, v0, 0x1

    .line 334
    const/4 v2, 0x1

    .restart local v2    # "status":I
    goto/16 :goto_d0

    .line 335
    .end local v2    # "status":I
    :cond_67
    if-ne v0, v4, :cond_6e

    if-eqz v1, :cond_6e

    .line 341
    const/16 v2, 0xc

    .restart local v2    # "status":I
    goto :goto_d0

    .line 343
    .end local v2    # "status":I
    :cond_6e
    const/4 v2, 0x1

    .restart local v2    # "status":I
    goto :goto_d0

    .line 356
    .end local v2    # "status":I
    :cond_70
    iget-boolean v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->mBiometricRequested:Z

    if-eqz v2, :cond_bb

    .line 357
    iget-object v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->eligibleSensors:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9b

    .line 358
    iget-object v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->eligibleSensors:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_82
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_92

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/biometrics/BiometricSensor;

    .line 359
    .restart local v5    # "sensor":Lcom/android/server/biometrics/BiometricSensor;
    iget v6, v5, Lcom/android/server/biometrics/BiometricSensor;->modality:I

    or-int/2addr v0, v6

    .line 360
    .end local v5    # "sensor":Lcom/android/server/biometrics/BiometricSensor;
    goto :goto_82

    .line 361
    :cond_92
    if-ne v0, v4, :cond_99

    if-eqz v1, :cond_99

    .line 366
    const/16 v2, 0xc

    .restart local v2    # "status":I
    goto :goto_d0

    .line 368
    .end local v2    # "status":I
    :cond_99
    const/4 v2, 0x1

    .restart local v2    # "status":I
    goto :goto_d0

    .line 372
    .end local v2    # "status":I
    :cond_9b
    iget-object v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->ineligibleSensors:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b7

    .line 373
    invoke-direct {p0}, Lcom/android/server/biometrics/PreAuthInfo;->calculateErrorByPriority()Landroid/util/Pair;

    move-result-object v2

    .line 374
    .local v2, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;"
    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Lcom/android/server/biometrics/BiometricSensor;

    iget v4, v4, Lcom/android/server/biometrics/BiometricSensor;->modality:I

    or-int/2addr v0, v4

    .line 375
    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 376
    .local v2, "status":I
    goto :goto_d0

    .line 377
    .end local v2    # "status":I
    :cond_b7
    or-int/lit8 v0, v0, 0x0

    .line 378
    const/4 v2, 0x2

    .restart local v2    # "status":I
    goto :goto_d0

    .line 381
    .end local v2    # "status":I
    :cond_bb
    iget-boolean v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->credentialRequested:Z

    if-eqz v2, :cond_ca

    .line 382
    or-int/lit8 v0, v0, 0x1

    .line 383
    iget-boolean v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->credentialAvailable:Z

    if-eqz v2, :cond_c7

    const/4 v2, 0x1

    goto :goto_c9

    :cond_c7
    const/16 v2, 0x9

    .restart local v2    # "status":I
    :goto_c9
    goto :goto_d0

    .line 387
    .end local v2    # "status":I
    :cond_ca
    const-string v2, "No authenticators requested"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    const/4 v2, 0x2

    .line 390
    .restart local v2    # "status":I
    :goto_d0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "getCanAuthenticateInternal Modality: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " AuthenticatorStatus: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    new-instance v3, Landroid/util/Pair;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v3
.end method

.method private static getStatusForBiometricAuthenticator(Landroid/app/admin/DevicePolicyManager;Lcom/android/server/biometrics/BiometricService$SettingObserver;Lcom/android/server/biometrics/BiometricSensor;ILjava/lang/String;ZILjava/util/List;ZLcom/android/server/biometrics/BiometricCameraManager;)I
    .registers 16
    .param p0, "devicePolicyManager"    # Landroid/app/admin/DevicePolicyManager;
    .param p1, "settingObserver"    # Lcom/android/server/biometrics/BiometricService$SettingObserver;
    .param p2, "sensor"    # Lcom/android/server/biometrics/BiometricSensor;
    .param p3, "userId"    # I
    .param p4, "opPackageName"    # Ljava/lang/String;
    .param p5, "checkDevicePolicyManager"    # Z
    .param p6, "requestedStrength"    # I
    .param p7    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p8, "ignoreEnrollmentState"    # Z
    .param p9, "biometricCameraManager"    # Lcom/android/server/biometrics/BiometricCameraManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/admin/DevicePolicyManager;",
            "Lcom/android/server/biometrics/BiometricService$SettingObserver;",
            "Lcom/android/server/biometrics/BiometricSensor;",
            "I",
            "Ljava/lang/String;",
            "ZI",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z",
            "Lcom/android/server/biometrics/BiometricCameraManager;",
            ")I"
        }
    .end annotation

    .line 173
    .local p7, "requestedSensorIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p7}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_14

    iget v0, p2, Lcom/android/server/biometrics/BiometricSensor;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p7, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 174
    return v1

    .line 177
    :cond_14
    iget v0, p2, Lcom/android/server/biometrics/BiometricSensor;->modality:I

    const/4 v2, 0x6

    const/16 v3, 0x8

    if-ne v0, v3, :cond_22

    invoke-interface {p9}, Lcom/android/server/biometrics/BiometricCameraManager;->isAnyCameraUnavailable()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 178
    return v2

    .line 181
    :cond_22
    iget v0, p2, Lcom/android/server/biometrics/BiometricSensor;->oemStrength:I

    .line 182
    invoke-static {v0, p6}, Lcom/android/server/biometrics/Utils;->isAtLeastStrength(II)Z

    move-result v0

    .line 183
    .local v0, "wasStrongEnough":Z
    nop

    .line 184
    invoke-virtual {p2}, Lcom/android/server/biometrics/BiometricSensor;->getCurrentStrength()I

    move-result v4

    invoke-static {v4, p6}, Lcom/android/server/biometrics/Utils;->isAtLeastStrength(II)Z

    move-result v4

    .line 186
    .local v4, "isStrongEnough":Z
    if-eqz v0, :cond_37

    if-nez v4, :cond_37

    .line 187
    const/4 v1, 0x5

    return v1

    .line 188
    :cond_37
    if-nez v0, :cond_3b

    .line 189
    const/4 v1, 0x4

    return v1

    .line 193
    :cond_3b
    :try_start_3b
    iget-object v5, p2, Lcom/android/server/biometrics/BiometricSensor;->impl:Landroid/hardware/biometrics/IBiometricAuthenticator;

    invoke-interface {v5, p4}, Landroid/hardware/biometrics/IBiometricAuthenticator;->isHardwareDetected(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_44

    .line 194
    return v2

    .line 197
    :cond_44
    iget-object v5, p2, Lcom/android/server/biometrics/BiometricSensor;->impl:Landroid/hardware/biometrics/IBiometricAuthenticator;

    invoke-interface {v5, p3, p4}, Landroid/hardware/biometrics/IBiometricAuthenticator;->hasEnrolledTemplates(ILjava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_50

    if-nez p8, :cond_50

    .line 199
    const/4 v1, 0x7

    return v1

    .line 202
    :cond_50
    if-eqz p9, :cond_61

    iget v5, p2, Lcom/android/server/biometrics/BiometricSensor;->modality:I

    if-ne v5, v3, :cond_61

    .line 203
    invoke-interface {p9}, Lcom/android/server/biometrics/BiometricCameraManager;->isCameraPrivacyEnabled()Z

    move-result v5

    if-eqz v5, :cond_61

    .line 205
    const/16 v1, 0xc

    return v1

    .line 216
    :catch_5f
    move-exception v1

    goto :goto_8a

    .line 209
    :cond_61
    iget-object v5, p2, Lcom/android/server/biometrics/BiometricSensor;->impl:Landroid/hardware/biometrics/IBiometricAuthenticator;

    .line 210
    invoke-interface {v5, p3}, Landroid/hardware/biometrics/IBiometricAuthenticator;->getLockoutModeForUser(I)I

    move-result v2
    :try_end_67
    .catch Landroid/os/RemoteException; {:try_start_3b .. :try_end_67} :catch_5f

    .line 211
    .local v2, "lockoutMode":I
    const/4 v5, 0x1

    if-ne v2, v5, :cond_6d

    .line 212
    const/16 v1, 0xa

    return v1

    .line 213
    :cond_6d
    if-ne v2, v1, :cond_72

    .line 214
    const/16 v1, 0xb

    return v1

    .line 213
    :cond_72
    nop

    .line 218
    .end local v2    # "lockoutMode":I
    nop

    .line 220
    iget v1, p2, Lcom/android/server/biometrics/BiometricSensor;->modality:I

    invoke-static {p1, v1, p3}, Lcom/android/server/biometrics/PreAuthInfo;->isEnabledForApp(Lcom/android/server/biometrics/BiometricService$SettingObserver;II)Z

    move-result v1

    if-nez v1, :cond_7d

    .line 221
    return v3

    .line 224
    :cond_7d
    if-eqz p5, :cond_89

    .line 225
    iget v1, p2, Lcom/android/server/biometrics/BiometricSensor;->modality:I

    invoke-static {p0, v1, p3}, Lcom/android/server/biometrics/PreAuthInfo;->isBiometricDisabledByDevicePolicy(Landroid/app/admin/DevicePolicyManager;II)Z

    move-result v1

    if-eqz v1, :cond_89

    .line 226
    const/4 v1, 0x3

    return v1

    .line 230
    :cond_89
    return v5

    .line 216
    :goto_8a
    nop

    .line 217
    .local v1, "e":Landroid/os/RemoteException;
    return v2
.end method

.method private static isBiometricDisabledByDevicePolicy(Landroid/app/admin/DevicePolicyManager;II)Z
    .registers 8
    .param p0, "devicePolicyManager"    # Landroid/app/admin/DevicePolicyManager;
    .param p1, "modality"    # I
    .param p2, "effectiveUserId"    # I

    .line 241
    invoke-static {p1}, Lcom/android/server/biometrics/PreAuthInfo;->mapModalityToDevicePolicyType(I)I

    move-result v0

    .line 242
    .local v0, "biometricToCheck":I
    if-eqz v0, :cond_3b

    .line 245
    nop

    .line 246
    const/4 v1, 0x0

    invoke-virtual {p0, v1, p2}, Landroid/app/admin/DevicePolicyManager;->getKeyguardDisabledFeatures(Landroid/content/ComponentName;I)I

    move-result v1

    .line 247
    .local v1, "devicePolicyDisabledFeatures":I
    and-int v2, v0, v1

    if-eqz v2, :cond_12

    const/4 v2, 0x1

    goto :goto_13

    :cond_12
    const/4 v2, 0x0

    .line 249
    .local v2, "isBiometricDisabled":Z
    :goto_13
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "isBiometricDisabledByDevicePolicy("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ")="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "BiometricService/PreAuthInfo"

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    return v2

    .line 243
    .end local v1    # "devicePolicyDisabledFeatures":I
    .end local v2    # "isBiometricDisabled":Z
    :cond_3b
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Modality unknown to devicePolicyManager: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static isEnabledForApp(Lcom/android/server/biometrics/BiometricService$SettingObserver;II)Z
    .registers 4
    .param p0, "settingObserver"    # Lcom/android/server/biometrics/BiometricService$SettingObserver;
    .param p1, "modality"    # I
    .param p2, "userId"    # I

    .line 235
    invoke-virtual {p0, p2}, Lcom/android/server/biometrics/BiometricService$SettingObserver;->getEnabledForApps(I)Z

    move-result v0

    return v0
.end method

.method private static mapModalityToDevicePolicyType(I)I
    .registers 3
    .param p0, "modality"    # I

    .line 260
    sparse-switch p0, :sswitch_data_24

    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error modality="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BiometricService/PreAuthInfo"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    const/4 v0, 0x0

    return v0

    .line 266
    :sswitch_1b
    const/16 v0, 0x80

    return v0

    .line 264
    :sswitch_1e
    const/16 v0, 0x100

    return v0

    .line 262
    :sswitch_21
    const/16 v0, 0x20

    return v0

    :sswitch_data_24
    .sparse-switch
        0x2 -> :sswitch_21
        0x4 -> :sswitch_1e
        0x8 -> :sswitch_1b
    .end sparse-switch
.end method


# virtual methods
.method getCanAuthenticateResult()I
    .registers 2

    .line 402
    nop

    .line 404
    invoke-direct {p0}, Lcom/android/server/biometrics/PreAuthInfo;->getInternalStatus()Landroid/util/Pair;

    move-result-object v0

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 403
    invoke-static {v0}, Lcom/android/server/biometrics/Utils;->authenticatorStatusToBiometricConstant(I)I

    move-result v0

    .line 402
    invoke-static {v0}, Lcom/android/server/biometrics/Utils;->biometricConstantsToBiometricManager(I)I

    move-result v0

    return v0
.end method

.method getEligibleModalities()I
    .registers 5

    .line 455
    const/4 v0, 0x0

    .line 456
    .local v0, "modalities":I
    iget-object v1, p0, Lcom/android/server/biometrics/PreAuthInfo;->eligibleSensors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/biometrics/BiometricSensor;

    .line 457
    .local v2, "sensor":Lcom/android/server/biometrics/BiometricSensor;
    iget v3, v2, Lcom/android/server/biometrics/BiometricSensor;->modality:I

    or-int/2addr v0, v3

    .line 458
    .end local v2    # "sensor":Lcom/android/server/biometrics/BiometricSensor;
    goto :goto_7

    .line 460
    :cond_17
    iget-boolean v1, p0, Lcom/android/server/biometrics/PreAuthInfo;->credentialRequested:Z

    if-eqz v1, :cond_21

    iget-boolean v1, p0, Lcom/android/server/biometrics/PreAuthInfo;->credentialAvailable:Z

    if-eqz v1, :cond_21

    .line 461
    or-int/lit8 v0, v0, 0x1

    .line 463
    :cond_21
    return v0
.end method

.method getPreAuthenticateStatus()Landroid/util/Pair;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 415
    invoke-direct {p0}, Lcom/android/server/biometrics/PreAuthInfo;->getInternalStatus()Landroid/util/Pair;

    move-result-object v0

    .line 417
    .local v0, "internalStatus":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/biometrics/Utils;->authenticatorStatusToBiometricConstant(I)I

    move-result v1

    .line 418
    .local v1, "publicError":I
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 419
    .local v2, "modality":I
    iget-object v3, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    packed-switch v3, :pswitch_data_34

    .line 435
    :pswitch_23
    const/4 v2, 0x0

    goto :goto_26

    .line 429
    :pswitch_25
    nop

    .line 439
    :goto_26
    new-instance v3, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v3

    :pswitch_data_34
    .packed-switch 0x1
        :pswitch_25
        :pswitch_25
        :pswitch_23
        :pswitch_23
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_23
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
    .end packed-switch
.end method

.method numSensorsWaitingForCookie()I
    .registers 6

    .line 467
    const/4 v0, 0x0

    .line 468
    .local v0, "numWaiting":I
    iget-object v1, p0, Lcom/android/server/biometrics/PreAuthInfo;->eligibleSensors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_41

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/biometrics/BiometricSensor;

    .line 469
    .local v2, "sensor":Lcom/android/server/biometrics/BiometricSensor;
    invoke-virtual {v2}, Lcom/android/server/biometrics/BiometricSensor;->getSensorState()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_40

    .line 470
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Sensor ID: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v2, Lcom/android/server/biometrics/BiometricSensor;->id:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " Waiting for cookie: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 471
    invoke-virtual {v2}, Lcom/android/server/biometrics/BiometricSensor;->getCookie()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 470
    const-string v4, "BiometricService/PreAuthInfo"

    invoke-static {v4, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 472
    add-int/lit8 v0, v0, 0x1

    .line 474
    .end local v2    # "sensor":Lcom/android/server/biometrics/BiometricSensor;
    :cond_40
    goto :goto_7

    .line 475
    :cond_41
    return v0
.end method

.method shouldShowCredential()Z
    .registers 2

    .line 446
    iget-boolean v0, p0, Lcom/android/server/biometrics/PreAuthInfo;->credentialRequested:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/android/server/biometrics/PreAuthInfo;->credentialAvailable:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    .line 480
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BiometricRequested: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->mBiometricRequested:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", StrengthRequested: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->mBiometricStrengthRequested:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", CredentialRequested: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->credentialRequested:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 484
    .local v0, "string":Ljava/lang/StringBuilder;
    const-string v1, ", Eligible:{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 485
    iget-object v1, p0, Lcom/android/server/biometrics/PreAuthInfo;->eligibleSensors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_37
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, " "

    if-eqz v2, :cond_4e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/biometrics/BiometricSensor;

    .line 486
    .local v2, "sensor":Lcom/android/server/biometrics/BiometricSensor;
    iget v4, v2, Lcom/android/server/biometrics/BiometricSensor;->id:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 487
    .end local v2    # "sensor":Lcom/android/server/biometrics/BiometricSensor;
    goto :goto_37

    .line 488
    :cond_4e
    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 490
    const-string v2, ", Ineligible:{"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 491
    iget-object v2, p0, Lcom/android/server/biometrics/PreAuthInfo;->ineligibleSensors:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    .line 492
    .local v4, "ineligible":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;"
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 493
    .end local v4    # "ineligible":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/biometrics/BiometricSensor;Ljava/lang/Integer;>;"
    goto :goto_5f

    .line 494
    :cond_7e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 496
    const-string v1, ", CredentialAvailable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/biometrics/PreAuthInfo;->credentialAvailable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 497
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 498
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
