.class public Lcom/android/internal/telephony/RadioModemProxy;
.super Lcom/android/internal/telephony/RadioServiceProxy;
.source "RadioModemProxy.java"


# instance fields
.field private volatile blacklist mModemProxy:Landroid/hardware/radio/modem/IRadioModem;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 26
    invoke-direct {p0}, Lcom/android/internal/telephony/RadioServiceProxy;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-object v0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    return-void
.end method


# virtual methods
.method public blacklist clear()V
    .registers 2

    .line 66
    invoke-super {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->clear()V

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    return-void
.end method

.method public blacklist enableModem(IZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 86
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 87
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 88
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/modem/IRadioModem;->enableModem(IZ)V

    goto :goto_18

    .line 90
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->enableModem(IZ)V

    :goto_18
    return-void
.end method

.method public blacklist getAidl()Landroid/hardware/radio/modem/IRadioModem;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    return-object p0
.end method

.method public blacklist getBasebandVersion(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 100
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 101
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 102
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1}, Landroid/hardware/radio/modem/IRadioModem;->getBasebandVersion(I)V

    goto :goto_18

    .line 104
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getBasebandVersion(I)V

    :goto_18
    return-void
.end method

.method public blacklist getDeviceIdentity(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 114
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 115
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 116
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1}, Landroid/hardware/radio/modem/IRadioModem;->getDeviceIdentity(I)V

    goto :goto_18

    .line 118
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getDeviceIdentity(I)V

    :goto_18
    return-void
.end method

.method public blacklist getHardwareConfig(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 141
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 142
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 143
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1}, Landroid/hardware/radio/modem/IRadioModem;->getHardwareConfig(I)V

    goto :goto_18

    .line 145
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getHardwareConfig(I)V

    :goto_18
    return-void
.end method

.method public blacklist getImei(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 129
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 130
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 131
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1}, Landroid/hardware/radio/modem/IRadioModem;->getImei(I)V

    :cond_12
    return-void
.end method

.method public blacklist getModemActivityInfo(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 155
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 156
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 157
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1}, Landroid/hardware/radio/modem/IRadioModem;->getModemActivityInfo(I)V

    goto :goto_18

    .line 159
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getModemActivityInfo(I)V

    :goto_18
    return-void
.end method

.method public blacklist getModemStackStatus(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 169
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 170
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 171
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1}, Landroid/hardware/radio/modem/IRadioModem;->getModemStackStatus(I)V

    goto :goto_18

    .line 173
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getModemStackStatus(I)V

    :goto_18
    return-void
.end method

.method public blacklist getRadioCapability(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 183
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 184
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 185
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1}, Landroid/hardware/radio/modem/IRadioModem;->getRadioCapability(I)V

    goto :goto_18

    .line 187
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getRadioCapability(I)V

    :goto_18
    return-void
.end method

.method public blacklist isEmpty()Z
    .registers 2

    .line 76
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    if-nez v0, :cond_a

    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    if-nez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method public blacklist nvReadItem(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 198
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 199
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 200
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/modem/IRadioModem;->nvReadItem(II)V

    goto :goto_18

    .line 202
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->nvReadItem(II)V

    :goto_18
    return-void
.end method

.method public blacklist nvResetConfig(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 213
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 214
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 215
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalResetNvTypeAidl(I)I

    move-result p2

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/modem/IRadioModem;->nvResetConfig(II)V

    goto :goto_20

    .line 217
    :cond_17
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalResetNvType(I)I

    move-result p2

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->nvResetConfig(II)V

    :goto_20
    return-void
.end method

.method public blacklist nvWriteCdmaPrl(I[B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 228
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 229
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 230
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/modem/IRadioModem;->nvWriteCdmaPrl(I[B)V

    goto :goto_1c

    .line 232
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->nvWriteCdmaPrl(ILjava/util/ArrayList;)V

    :goto_1c
    return-void
.end method

.method public blacklist nvWriteItem(IILjava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 244
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 245
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 246
    new-instance v0, Landroid/hardware/radio/modem/NvWriteItem;

    invoke-direct {v0}, Landroid/hardware/radio/modem/NvWriteItem;-><init>()V

    .line 248
    iput p2, v0, Landroid/hardware/radio/modem/NvWriteItem;->itemId:I

    .line 249
    iput-object p3, v0, Landroid/hardware/radio/modem/NvWriteItem;->value:Ljava/lang/String;

    .line 250
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/modem/IRadioModem;->nvWriteItem(ILandroid/hardware/radio/modem/NvWriteItem;)V

    goto :goto_2a

    .line 252
    :cond_1c
    new-instance v0, Landroid/hardware/radio/V1_0/NvWriteItem;

    invoke-direct {v0}, Landroid/hardware/radio/V1_0/NvWriteItem;-><init>()V

    .line 254
    iput p2, v0, Landroid/hardware/radio/V1_0/NvWriteItem;->itemId:I

    .line 255
    iput-object p3, v0, Landroid/hardware/radio/V1_0/NvWriteItem;->value:Ljava/lang/String;

    .line 256
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/V1_4/IRadio;->nvWriteItem(ILandroid/hardware/radio/V1_0/NvWriteItem;)V

    :goto_2a
    return-void
.end method

.method public blacklist requestShutdown(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 266
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 267
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 268
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1}, Landroid/hardware/radio/modem/IRadioModem;->requestShutdown(I)V

    goto :goto_18

    .line 270
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->requestShutdown(I)V

    :goto_18
    return-void
.end method

.method public blacklist responseAcknowledgement()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 280
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 281
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 282
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0}, Landroid/hardware/radio/modem/IRadioModem;->responseAcknowledgement()V

    goto :goto_18

    .line 284
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0}, Landroid/hardware/radio/V1_4/IRadio;->responseAcknowledgement()V

    :goto_18
    return-void
.end method

.method public blacklist sendDeviceState(IIZ)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 297
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 298
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 299
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/modem/IRadioModem;->sendDeviceState(IIZ)V

    goto :goto_18

    .line 301
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/V1_4/IRadio;->sendDeviceState(IIZ)V

    :goto_18
    return-void
.end method

.method public blacklist setAidl(Lcom/android/internal/telephony/HalVersion;Landroid/hardware/radio/modem/IRadioModem;)Lcom/android/internal/telephony/HalVersion;
    .registers 7

    .line 39
    const-string v0, "RadioModemProxy"

    .line 41
    :try_start_2
    invoke-interface {p2}, Landroid/hardware/radio/modem/IRadioModem;->getInterfaceVersion()I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/telephony/RIL;->getServiceHalVersion(I)Lcom/android/internal/telephony/HalVersion;

    move-result-object p1
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_a} :catch_b

    goto :goto_20

    :catch_b
    move-exception v1

    .line 43
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setAidl: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    :goto_20
    iput-object p1, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 46
    iput-object p2, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    const/4 p1, 0x1

    .line 47
    iput-boolean p1, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mIsAidl:Z

    .line 49
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "AIDL initialized mHalVersion="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-object p0
.end method

.method public blacklist setRadioCapability(ILcom/android/internal/telephony/RadioCapability;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 313
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 314
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 315
    new-instance v0, Landroid/hardware/radio/modem/RadioCapability;

    invoke-direct {v0}, Landroid/hardware/radio/modem/RadioCapability;-><init>()V

    .line 317
    invoke-virtual {p2}, Lcom/android/internal/telephony/RadioCapability;->getSession()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/modem/RadioCapability;->session:I

    .line 318
    invoke-virtual {p2}, Lcom/android/internal/telephony/RadioCapability;->getPhase()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/modem/RadioCapability;->phase:I

    .line 319
    invoke-virtual {p2}, Lcom/android/internal/telephony/RadioCapability;->getRadioAccessFamily()I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertToHalRadioAccessFamilyAidl(I)I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/modem/RadioCapability;->raf:I

    .line 320
    invoke-virtual {p2}, Lcom/android/internal/telephony/RadioCapability;->getLogicalModemUuid()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/modem/RadioCapability;->logicalModemUuid:Ljava/lang/String;

    .line 321
    invoke-virtual {p2}, Lcom/android/internal/telephony/RadioCapability;->getStatus()I

    move-result p2

    iput p2, v0, Landroid/hardware/radio/modem/RadioCapability;->status:I

    .line 322
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/modem/IRadioModem;->setRadioCapability(ILandroid/hardware/radio/modem/RadioCapability;)V

    goto :goto_6e

    .line 324
    :cond_3e
    new-instance v0, Landroid/hardware/radio/V1_0/RadioCapability;

    invoke-direct {v0}, Landroid/hardware/radio/V1_0/RadioCapability;-><init>()V

    .line 326
    invoke-virtual {p2}, Lcom/android/internal/telephony/RadioCapability;->getSession()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_0/RadioCapability;->session:I

    .line 327
    invoke-virtual {p2}, Lcom/android/internal/telephony/RadioCapability;->getPhase()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_0/RadioCapability;->phase:I

    .line 328
    invoke-virtual {p2}, Lcom/android/internal/telephony/RadioCapability;->getRadioAccessFamily()I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertToHalRadioAccessFamily(I)I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_0/RadioCapability;->raf:I

    .line 329
    invoke-virtual {p2}, Lcom/android/internal/telephony/RadioCapability;->getLogicalModemUuid()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/V1_0/RadioCapability;->logicalModemUuid:Ljava/lang/String;

    .line 330
    invoke-virtual {p2}, Lcom/android/internal/telephony/RadioCapability;->getStatus()I

    move-result p2

    iput p2, v0, Landroid/hardware/radio/V1_0/RadioCapability;->status:I

    .line 331
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/V1_4/IRadio;->setRadioCapability(ILandroid/hardware/radio/V1_0/RadioCapability;)V

    :goto_6e
    return-void
.end method

.method public blacklist setRadioPower(IZZZ)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 348
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 349
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 350
    iget-object p0, p0, Lcom/android/internal/telephony/RadioModemProxy;->mModemProxy:Landroid/hardware/radio/modem/IRadioModem;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/modem/IRadioModem;->setRadioPower(IZZZ)V

    goto :goto_3c

    .line 351
    :cond_13
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 352
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/V1_6/IRadio;->setRadioPower_1_6(IZZZ)V

    goto :goto_3c

    .line 354
    :cond_25
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 355
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_5/IRadio;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/V1_5/IRadio;->setRadioPower_1_5(IZZZ)V

    goto :goto_3c

    .line 358
    :cond_37
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->setRadioPower(IZ)V

    :goto_3c
    return-void
.end method
