.class public Lcom/mediatek/ims/internal/MtkImsConfig;
.super Ljava/lang/Object;
.source "MtkImsConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ims/internal/MtkImsConfig$WfcModeFeatureValueConstants;,
        Lcom/mediatek/ims/internal/MtkImsConfig$ConfigConstants;
    }
.end annotation


# static fields
.field public static final blacklist MTK_CONFIG_START:I = 0x3e8

.field private static final blacklist TAG:Ljava/lang/String; = "MtkImsConfig"


# instance fields
.field private blacklist DBG:Z

.field private blacklist mContext:Landroid/content/Context;

.field private final blacklist miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/ims/internal/IMtkImsConfig;Landroid/content/Context;)V
    .registers 4
    .param p1, "iconfig"    # Lcom/mediatek/ims/internal/IMtkImsConfig;
    .param p2, "context"    # Landroid/content/Context;

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->DBG:Z

    .line 108
    iput-object p1, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    .line 109
    iput-object p2, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->mContext:Landroid/content/Context;

    .line 110
    return-void
.end method


# virtual methods
.method public blacklist getFeatureValue(IILcom/android/ims/ImsConfigListener;)V
    .registers 8
    .param p1, "feature"    # I
    .param p2, "network"    # I
    .param p3, "listener"    # Lcom/android/ims/ImsConfigListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 216
    iget-boolean v0, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->DBG:Z

    if-eqz v0, :cond_30

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getFeatureValue: feature = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", network ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", listener ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsConfig"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    :cond_30
    :try_start_30
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    invoke-interface {v0, p1, p2, p3}, Lcom/mediatek/ims/internal/IMtkImsConfig;->getFeatureValue(IILcom/android/ims/ImsConfigListener;)V
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_30 .. :try_end_35} :catch_37

    .line 225
    nop

    .line 226
    return-void

    .line 222
    :catch_37
    move-exception v0

    .line 223
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "getFeatureValue()"

    const/16 v3, 0x83

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist getImsResCapability(I)I
    .registers 7
    .param p1, "feature"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 294
    const/4 v0, 0x0

    .line 296
    .local v0, "capability":I
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    invoke-interface {v1, p1}, Lcom/mediatek/ims/internal/IMtkImsConfig;->getImsResCapability(I)I

    move-result v1
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_7} :catch_a

    move v0, v1

    .line 300
    nop

    .line 301
    return v0

    .line 297
    :catch_a
    move-exception v1

    .line 298
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "getImsResCapability()"

    const/16 v4, 0x83

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist getProvisionedStringValue(I)Ljava/lang/String;
    .registers 7
    .param p1, "item"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 145
    const-string v0, "Unknown"

    .line 147
    .local v0, "ret":Ljava/lang/String;
    :try_start_2
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    invoke-interface {v1, p1}, Lcom/mediatek/ims/internal/IMtkImsConfig;->getProvisionedStringValue(I)Ljava/lang/String;

    move-result-object v1
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_8} :catch_31

    move-object v0, v1

    .line 151
    nop

    .line 152
    iget-boolean v1, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->DBG:Z

    if-eqz v1, :cond_30

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getProvisionedStringValue(): item = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", ret ="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkImsConfig"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    :cond_30
    return-object v0

    .line 148
    :catch_31
    move-exception v1

    .line 149
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "getProvisionedStringValue()"

    const/16 v4, 0x83

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist getProvisionedValue(I)I
    .registers 7
    .param p1, "item"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 123
    const/4 v0, 0x0

    .line 125
    .local v0, "ret":I
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    invoke-interface {v1, p1}, Lcom/mediatek/ims/internal/IMtkImsConfig;->getProvisionedValue(I)I

    move-result v1
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_7} :catch_30

    move v0, v1

    .line 129
    nop

    .line 130
    iget-boolean v1, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->DBG:Z

    if-eqz v1, :cond_2f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getProvisionedValue(): item = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", ret ="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkImsConfig"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    :cond_2f
    return v0

    .line 126
    :catch_30
    move-exception v1

    .line 127
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "getValue()"

    const/16 v4, 0x83

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist setFeatureValue(IIILcom/android/ims/ImsConfigListener;)V
    .registers 9
    .param p1, "feature"    # I
    .param p2, "network"    # I
    .param p3, "value"    # I
    .param p4, "listener"    # Lcom/android/ims/ImsConfigListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 242
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/mediatek/ims/internal/IMtkImsConfig;->setFeatureValue(IIILcom/android/ims/ImsConfigListener;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 246
    nop

    .line 247
    return-void

    .line 243
    :catch_7
    move-exception v0

    .line 244
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "setFeatureValue()"

    const/16 v3, 0x83

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist setImsResCapability(II)V
    .registers 7
    .param p1, "feature"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 280
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    invoke-interface {v0, p1, p2}, Lcom/mediatek/ims/internal/IMtkImsConfig;->setImsResCapability(II)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 284
    nop

    .line 285
    return-void

    .line 281
    :catch_7
    move-exception v0

    .line 282
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "setImsResCapability()"

    const/16 v3, 0x83

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist setModemImsCfg([Ljava/lang/String;[Ljava/lang/String;I)[I
    .registers 9
    .param p1, "keys"    # [Ljava/lang/String;
    .param p2, "values"    # [Ljava/lang/String;
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 340
    const/4 v0, 0x0

    .line 342
    .local v0, "result":[I
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    invoke-interface {v1, p1, p2, p3}, Lcom/mediatek/ims/internal/IMtkImsConfig;->setModemImsCfg([Ljava/lang/String;[Ljava/lang/String;I)[I

    move-result-object v1
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_7} :catch_a

    move-object v0, v1

    .line 346
    nop

    .line 347
    return-object v0

    .line 343
    :catch_a
    move-exception v1

    .line 344
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "setModemImsCfg()"

    const/16 v4, 0x83

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist setModemImsIwlanCfg([Ljava/lang/String;[Ljava/lang/String;I)[I
    .registers 9
    .param p1, "keys"    # [Ljava/lang/String;
    .param p2, "values"    # [Ljava/lang/String;
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 376
    const/4 v0, 0x0

    .line 378
    .local v0, "result":[I
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    invoke-interface {v1, p1, p2, p3}, Lcom/mediatek/ims/internal/IMtkImsConfig;->setModemImsIwlanCfg([Ljava/lang/String;[Ljava/lang/String;I)[I

    move-result-object v1
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_7} :catch_a

    move-object v0, v1

    .line 382
    nop

    .line 383
    return-object v0

    .line 379
    :catch_a
    move-exception v1

    .line 380
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "setImsModemIwlanCfg()"

    const/16 v4, 0x83

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist setModemImsWoCfg([Ljava/lang/String;[Ljava/lang/String;I)[I
    .registers 9
    .param p1, "keys"    # [Ljava/lang/String;
    .param p2, "values"    # [Ljava/lang/String;
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 358
    const/4 v0, 0x0

    .line 360
    .local v0, "result":[I
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    invoke-interface {v1, p1, p2, p3}, Lcom/mediatek/ims/internal/IMtkImsConfig;->setModemImsWoCfg([Ljava/lang/String;[Ljava/lang/String;I)[I

    move-result-object v1
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_7} :catch_a

    move-object v0, v1

    .line 364
    nop

    .line 365
    return-object v0

    .line 361
    :catch_a
    move-exception v1

    .line 362
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "setModemImsWoCfg()"

    const/16 v4, 0x83

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist setMultiFeatureValues([I[I[ILcom/android/ims/ImsConfigListener;)V
    .registers 9
    .param p1, "feature"    # [I
    .param p2, "network"    # [I
    .param p3, "value"    # [I
    .param p4, "listener"    # Lcom/android/ims/ImsConfigListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 263
    const-string v0, "setMultiFeatureValues()"

    :try_start_2
    const-string v1, "MtkImsConfig"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    invoke-interface {v1, p1, p2, p3, p4}, Lcom/mediatek/ims/internal/IMtkImsConfig;->setMultiFeatureValues([I[I[ILcom/android/ims/ImsConfigListener;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_c} :catch_e

    .line 269
    nop

    .line 270
    return-void

    .line 266
    :catch_e
    move-exception v1

    .line 267
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const/16 v3, 0x83

    invoke-direct {v2, v0, v1, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist setProvisionedStringValue(ILjava/lang/String;)I
    .registers 8
    .param p1, "item"    # I
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 194
    const/4 v0, -0x1

    .line 196
    .local v0, "ret":I
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    invoke-interface {v1, p1, p2}, Lcom/mediatek/ims/internal/IMtkImsConfig;->setProvisionedStringValue(ILjava/lang/String;)I

    move-result v1
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_7} :catch_a

    move v0, v1

    .line 200
    nop

    .line 201
    return v0

    .line 197
    :catch_a
    move-exception v1

    .line 198
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "setProvisionedStringValue()"

    const/16 v4, 0x83

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist setProvisionedValue(II)I
    .registers 8
    .param p1, "item"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 170
    const/4 v0, -0x1

    .line 172
    .local v0, "ret":I
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    invoke-interface {v1, p1, p2}, Lcom/mediatek/ims/internal/IMtkImsConfig;->setProvisionedValue(II)I

    move-result v1
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_7} :catch_a

    move v0, v1

    .line 176
    nop

    .line 177
    return v0

    .line 173
    :catch_a
    move-exception v1

    .line 174
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "setProvisionedValue()"

    const/16 v4, 0x83

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method public blacklist setVoltePreference(I)V
    .registers 6
    .param p1, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 325
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    invoke-interface {v0, p1}, Lcom/mediatek/ims/internal/IMtkImsConfig;->setVoltePreference(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 329
    nop

    .line 330
    return-void

    .line 326
    :catch_7
    move-exception v0

    .line 327
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "setVoltePreference()"

    const/16 v3, 0x83

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist setWfcMode(I)V
    .registers 6
    .param p1, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 311
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsConfig;->miConfig:Lcom/mediatek/ims/internal/IMtkImsConfig;

    invoke-interface {v0, p1}, Lcom/mediatek/ims/internal/IMtkImsConfig;->setWfcMode(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 315
    nop

    .line 316
    return-void

    .line 312
    :catch_7
    move-exception v0

    .line 313
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "setWfcMode()"

    const/16 v3, 0x83

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method
