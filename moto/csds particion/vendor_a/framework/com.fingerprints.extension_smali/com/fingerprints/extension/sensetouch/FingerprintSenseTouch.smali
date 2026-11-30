.class public Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;
.super Ljava/lang/Object;
.source "FingerprintSenseTouch.java"

# interfaces
.implements Lcom/fingerprints/extension/IFpcExtServiceCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch$AuthMode;
    }
.end annotation


# static fields
.field private static final MAX_FORCE:I = 0xff

.field private static final NUMBER_AVERAGE_VALUES:I = 0x14

.field private static final SENSE_TOUCH:Ljava/lang/String; = "com.fingerprints.extension.sensetouch.IFingerprintSenseTouch"

.field public static key:Ljava/lang/String;


# instance fields
.field private volatile mCancel:Z

.field private mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

.field private mLogger:Lcom/fingerprints/extension/util/Logger;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 29
    const-string v0, "SenseTouch"

    sput-object v0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->key:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 60
    const-string v1, "FingerprintSenseTouch"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 61
    invoke-static {}, Lcom/fingerprints/extension/FpcExtService;->getInstance()Lcom/fingerprints/extension/FpcExtService;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    .line 62
    if-eqz v0, :cond_2a

    .line 65
    sget-object v2, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->key:Ljava/lang/String;

    invoke-virtual {v0, v2, p0}, Lcom/fingerprints/extension/FpcExtService;->setCallback(Ljava/lang/String;Lcom/fingerprints/extension/IFpcExtServiceCallback;)V

    .line 66
    iget-object v0, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 67
    return-void

    .line 63
    :cond_2a
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "Could not get FpcExtService service"

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getAverage(Ljava/util/ArrayList;)F
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;)F"
        }
    .end annotation

    .line 181
    .local p1, "values":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Float;>;"
    const/4 v0, 0x0

    .line 182
    .local v0, "value":F
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    .line 183
    .local v2, "f":Ljava/lang/Float;
    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v3

    add-float/2addr v0, v3

    .line 184
    .end local v2    # "f":Ljava/lang/Float;
    goto :goto_5

    .line 185
    :cond_17
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v0, v1

    move v0, v1

    return v1
.end method

.method private getForce()F
    .registers 5

    .line 147
    iget-object v0, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "getForce"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 148
    const/4 v0, 0x1

    new-array v0, v0, [B

    .line 149
    .local v0, "force":[B
    iget-object v2, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v2, :cond_13

    .line 150
    const/16 v3, 0x1f5

    invoke-virtual {v2, v3, v0}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 152
    :cond_13
    iget-object v2, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v2, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 153
    const/4 v1, 0x0

    aget-byte v1, v0, v1

    int-to-float v1, v1

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v1, v2

    return v1
.end method


# virtual methods
.method public calibrate(JFFLcom/fingerprints/extension/sensetouch/CalibrationCallback;)F
    .registers 19
    .param p1, "time"    # J
    .param p3, "sensitivity"    # F
    .param p4, "minimumValue"    # F
    .param p5, "callback"    # Lcom/fingerprints/extension/sensetouch/CalibrationCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/fingerprints/extension/common/CanceledException;
        }
    .end annotation

    .line 102
    move-object v0, p0

    const/4 v1, 0x0

    .line 103
    .local v1, "previousNormalizedValue":F
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 105
    .local v2, "startTime":J
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 107
    .local v4, "mValues":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Float;>;"
    const/4 v5, 0x0

    iput-boolean v5, v0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mCancel:Z

    .line 109
    :goto_e
    iget-boolean v6, v0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mCancel:Z

    if-nez v6, :cond_54

    .line 110
    invoke-direct {p0}, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->getForce()F

    move-result v6

    .line 112
    .local v6, "normalizedValue":F
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/16 v8, 0x14

    if-le v7, v8, :cond_28

    .line 114
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 117
    :cond_28
    invoke-direct {p0, v4}, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->getAverage(Ljava/util/ArrayList;)F

    move-result v7

    .line 119
    .local v7, "value":F
    sub-float v8, v1, v7

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpl-float v8, v8, p3

    if-gtz v8, :cond_3a

    cmpg-float v8, v7, p4

    if-gez v8, :cond_3e

    .line 120
    :cond_3a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 123
    :cond_3e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v2

    .line 125
    .local v8, "timePassed":J
    cmp-long v10, v8, p1

    if-ltz v10, :cond_4b

    .line 126
    invoke-interface/range {p5 .. p5}, Lcom/fingerprints/extension/sensetouch/CalibrationCallback;->onDone()V

    .line 127
    return v7

    .line 129
    :cond_4b
    sub-long v10, p1, v8

    move-object/from16 v12, p5

    invoke-interface {v12, v7, v10, v11}, Lcom/fingerprints/extension/sensetouch/CalibrationCallback;->onUpdate(FJ)V

    .line 132
    move v1, v6

    .line 133
    .end local v6    # "normalizedValue":F
    .end local v8    # "timePassed":J
    goto :goto_e

    .line 135
    .end local v7    # "value":F
    :cond_54
    move-object/from16 v12, p5

    iget-boolean v5, v0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mCancel:Z

    if-nez v5, :cond_5c

    .line 139
    const/4 v5, 0x0

    return v5

    .line 136
    :cond_5c
    new-instance v5, Lcom/fingerprints/extension/common/CanceledException;

    invoke-direct {v5}, Lcom/fingerprints/extension/common/CanceledException;-><init>()V

    throw v5
.end method

.method public cancelCalibration()V
    .registers 2

    .line 143
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mCancel:Z

    .line 144
    return-void
.end method

.method public finishCalibration(FF)Z
    .registers 10
    .param p1, "ground"    # F
    .param p2, "threshold"    # F

    .line 167
    iget-object v0, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "finishCalibration(ground: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", threshold: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 168
    const/4 v0, 0x0

    .line 169
    .local v0, "status":Z
    const/16 v1, 0x8

    new-array v1, v1, [B

    .line 170
    .local v1, "paramBuffer":[B
    const/high16 v3, 0x437f0000    # 255.0f

    mul-float v4, p1, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v4}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x4

    invoke-static {v4, v5, v1, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 171
    mul-float/2addr v3, p2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v3

    invoke-static {v3, v5, v1, v6, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 172
    iget-object v3, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v3, :cond_53

    .line 173
    const/16 v4, 0x1f7

    invoke-virtual {v3, v4, v1}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 175
    :cond_53
    invoke-static {v1, v5}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v3

    if-nez v3, :cond_5a

    const/4 v5, 0x1

    :cond_5a
    move v0, v5

    .line 176
    iget-object v3, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "finishCalibration(status: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 177
    return v0
.end method

.method public isSupported()Z
    .registers 7

    .line 157
    iget-object v0, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "isSupported"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 158
    const/4 v0, 0x1

    new-array v1, v0, [B

    .line 159
    .local v1, "supported":[B
    iget-object v2, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v2, :cond_13

    .line 160
    const/16 v3, 0x1f6

    invoke-virtual {v2, v3, v1}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 162
    :cond_13
    iget-object v2, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isSupported:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x0

    aget-byte v5, v1, v4

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 163
    aget-byte v2, v1, v4

    if-ne v2, v0, :cond_33

    goto :goto_34

    :cond_33
    move v0, v4

    :goto_34
    return v0
.end method

.method public onServiceCallback(I[B[B)V
    .registers 4
    .param p1, "requestId"    # I
    .param p2, "result1"    # [B
    .param p3, "result2"    # [B

    .line 34
    return-void
.end method

.method public onServiceDied()V
    .registers 3

    .line 38
    iget-object v0, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "FingerprintSenseTouch:onServiceDied"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 39
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    .line 40
    iget-object v0, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 41
    return-void
.end method

.method public readConfig(Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;)Z
    .registers 7
    .param p1, "senseTouchConfig"    # Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;

    .line 189
    iget-object v0, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "readConfig(SenseTouchConfig)"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 190
    const/4 v0, 0x0

    .line 191
    .local v0, "status":Z
    const/16 v1, 0x20

    new-array v1, v1, [B

    .line 192
    .local v1, "configs":[B
    iget-object v2, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v2, :cond_2c

    .line 193
    const/16 v3, 0x1f9

    invoke-virtual {v2, v3, v1}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 194
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v3

    if-eqz v3, :cond_1d

    const/4 v2, 0x1

    :cond_1d
    move v0, v2

    .line 195
    if-eqz v0, :cond_24

    .line 196
    invoke-virtual {p1, v1}, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->set([B)V

    goto :goto_33

    .line 198
    :cond_24
    iget-object v2, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v3, "Fail to read config"

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/util/Logger;->e(Ljava/lang/String;)V

    goto :goto_33

    .line 201
    :cond_2c
    iget-object v2, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v3, "Error, no sense touch extension found!"

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/util/Logger;->e(Ljava/lang/String;)V

    .line 203
    :goto_33
    iget-object v2, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "readConfig(status: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 204
    return v0
.end method

.method public setAuthMode(Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch$AuthMode;I)Z
    .registers 8
    .param p1, "mode"    # Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch$AuthMode;
    .param p2, "buttonTimeoutMs"    # I

    .line 77
    const/4 v0, -0x1

    .line 78
    .local v0, "status":I
    const/16 v1, 0x8

    new-array v1, v1, [B

    .line 79
    .local v1, "paramsData":[B
    invoke-virtual {p1}, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch$AuthMode;->ordinal()I

    move-result v2

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x4

    invoke-static {v2, v3, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 80
    invoke-static {p2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    invoke-static {v2, v3, v1, v4, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 81
    iget-object v2, p0, Lcom/fingerprints/extension/sensetouch/FingerprintSenseTouch;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v2, :cond_22

    .line 82
    const/16 v4, 0x1f8

    invoke-virtual {v2, v4, v1}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 84
    :cond_22
    invoke-static {v1, v3}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v0

    .line 85
    if-nez v0, :cond_29

    const/4 v3, 0x1

    :cond_29
    return v3
.end method
