.class public Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;
.super Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;
.source "MtkRadioExDataProxy.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MtkRadioExDataProxy"


# instance fields
.field private volatile blacklist mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 38
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;-><init>()V

    .line 40
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    return-void
.end method

.method private static blacklist convertToHalTrafficDescriptor(Lcom/mediatek/internal/telephony/TrafficDescriptor;)Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;
    .registers 8
    .param p0, "td"    # Lcom/mediatek/internal/telephony/TrafficDescriptor;

    .line 171
    const-string v0, "MtkRadioExDataProxy"

    const-string v1, "ISO-8859-1"

    const/4 v2, 0x0

    if-nez p0, :cond_8

    .line 172
    return-object v2

    .line 175
    :cond_8
    new-instance v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;

    invoke-direct {v3}, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;-><init>()V

    .line 176
    .local v3, "trafficDescriptor":Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getDnn()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->dnn:Ljava/lang/String;

    .line 177
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getOsAppId()Ljava/lang/String;

    move-result-object v4

    .line 178
    .local v4, "osAppId":Ljava/lang/String;
    if-nez v4, :cond_1c

    .line 179
    iput-object v2, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->osAppId:Landroid/hardware/radio/data/OsAppId;

    goto :goto_4e

    .line 181
    :cond_1c
    new-instance v5, Landroid/hardware/radio/data/OsAppId;

    invoke-direct {v5}, Landroid/hardware/radio/data/OsAppId;-><init>()V

    iput-object v5, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->osAppId:Landroid/hardware/radio/data/OsAppId;

    .line 183
    :try_start_23
    iget-object v5, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->osAppId:Landroid/hardware/radio/data/OsAppId;

    .line 184
    invoke-virtual {v4, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v6

    iput-object v6, v5, Landroid/hardware/radio/data/OsAppId;->osAppId:[B

    .line 185
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[DBG]convertToHalTrafficDescriptor OsAppId getBytes: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_45
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_23 .. :try_end_45} :catch_46

    .line 189
    goto :goto_4e

    .line 186
    :catch_46
    move-exception v1

    .line 187
    .local v1, "ex":Ljava/io/UnsupportedEncodingException;
    const-string v5, "convertToHalTrafficDescriptor() UnsupportedEncodingException"

    invoke-static {v0, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    iput-object v2, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->osAppId:Landroid/hardware/radio/data/OsAppId;

    .line 191
    .end local v1    # "ex":Ljava/io/UnsupportedEncodingException;
    :goto_4e
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getIpDescriptors()Lcom/mediatek/internal/telephony/IpDescriptors;

    move-result-object v0

    if-nez v0, :cond_57

    .line 192
    iput-object v2, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->ipDescriptors:Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;

    goto :goto_be

    .line 194
    :cond_57
    new-instance v0, Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;

    invoke-direct {v0}, Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;-><init>()V

    iput-object v0, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->ipDescriptors:Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;

    .line 195
    iget-object v0, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->ipDescriptors:Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getIpDescriptors()Lcom/mediatek/internal/telephony/IpDescriptors;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/IpDescriptors;->getIpv4()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;->ipv4:Ljava/lang/String;

    .line 196
    iget-object v0, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->ipDescriptors:Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getIpDescriptors()Lcom/mediatek/internal/telephony/IpDescriptors;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/IpDescriptors;->getMaskV4()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;->maskV4:Ljava/lang/String;

    .line 197
    iget-object v0, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->ipDescriptors:Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getIpDescriptors()Lcom/mediatek/internal/telephony/IpDescriptors;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/IpDescriptors;->getIpv6()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;->ipv6:Ljava/lang/String;

    .line 198
    iget-object v0, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->ipDescriptors:Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getIpDescriptors()Lcom/mediatek/internal/telephony/IpDescriptors;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/IpDescriptors;->getPrefixLength()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;->prefixLength:I

    .line 199
    iget-object v0, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->ipDescriptors:Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getIpDescriptors()Lcom/mediatek/internal/telephony/IpDescriptors;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/IpDescriptors;->getDestPort()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;->port:I

    .line 200
    iget-object v0, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->ipDescriptors:Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getIpDescriptors()Lcom/mediatek/internal/telephony/IpDescriptors;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/IpDescriptors;->getDestPortStartRange()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;->portStartRange:I

    .line 201
    iget-object v0, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->ipDescriptors:Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getIpDescriptors()Lcom/mediatek/internal/telephony/IpDescriptors;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/IpDescriptors;->getDestPortEndRange()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;->portEndRange:I

    .line 202
    iget-object v0, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->ipDescriptors:Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getIpDescriptors()Lcom/mediatek/internal/telephony/IpDescriptors;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/IpDescriptors;->getProtocol()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/data/IpDescriptors;->protocolId:I

    .line 204
    :goto_be
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getDomainDescriptors()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->domainDescriptors:Ljava/lang/String;

    .line 205
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getConnectionCapabilities()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->connectionCapabilities:Ljava/lang/String;

    .line 206
    return-object v3
.end method


# virtual methods
.method public blacklist clear()V
    .registers 2

    .line 87
    sget-object v0, Lcom/mediatek/internal/telephony/MtkRIL;->RADIO_HAL_VERSION_MTK_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 88
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 89
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    .line 90
    return-void
.end method

.method public blacklist dataConnectionAttach(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 125
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 126
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 127
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;->dataConnectionAttach(III)V

    goto :goto_19

    .line 129
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->dataConnectionAttach(II)V

    .line 131
    :goto_19
    return-void
.end method

.method public blacklist dataConnectionDetach(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 134
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 135
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 136
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;->dataConnectionDetach(III)V

    goto :goto_19

    .line 138
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->dataConnectionDetach(II)V

    .line 140
    :goto_19
    return-void
.end method

.method public blacklist enableDsdaIndication(IZ)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 152
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 153
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 154
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;->enableDsdaIndication(IZI)V

    goto :goto_19

    .line 156
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->enableDsdaIndication(IZ)V

    .line 158
    :goto_19
    return-void
.end method

.method public blacklist getAidl()Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;
    .registers 2

    .line 79
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    return-object v0
.end method

.method public blacklist getDsdaStatus(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 161
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 162
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 163
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;->getDsdaStatus(II)V

    goto :goto_19

    .line 165
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getDsdaStatus(I)V

    .line 167
    :goto_19
    return-void
.end method

.method public blacklist isEmpty()Z
    .registers 2

    .line 98
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist resetAllConnections(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 143
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 144
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 145
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;->resetAllConnections(II)V

    goto :goto_19

    .line 147
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->resetAllConnections(I)V

    .line 149
    :goto_19
    return-void
.end method

.method public blacklist resetMdDataRetryCount(ILjava/lang/String;)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "apnName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 116
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 117
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 118
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;->resetMdDataRetryCount(ILjava/lang/String;I)V

    goto :goto_19

    .line 120
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->resetMdDataRetryCount(ILjava/lang/String;)V

    .line 122
    :goto_19
    return-void
.end method

.method public blacklist responseAcknowledgementMtk()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 107
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 108
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 109
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;->responseAcknowledgementMtk()V

    goto :goto_18

    .line 111
    :cond_13
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->responseAcknowledgementMtk()V

    .line 113
    :goto_18
    return-void
.end method

.method public blacklist setAidl(Lcom/android/internal/telephony/HalVersion;Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;)Lcom/android/internal/telephony/HalVersion;
    .registers 8
    .param p1, "halVersion"    # Lcom/android/internal/telephony/HalVersion;
    .param p2, "data"    # Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    .line 51
    const-string v0, "MtkRadioExDataProxy"

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 52
    iput-object p2, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    .line 53
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mIsAidl:Z

    .line 56
    :try_start_9
    invoke-interface {p2}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;->getInterfaceVersion()I

    move-result v1

    .line 57
    .local v1, "version":I
    nop

    .line 59
    sget-object v2, Lcom/mediatek/internal/telephony/MtkRIL;->RADIO_HAL_VERSION_MTK_4_0:Lcom/android/internal/telephony/HalVersion;

    .line 62
    .local v2, "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AIDL version="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", halVersion="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v3, v2}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 64
    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_3a} :catch_3b

    .line 68
    .end local v1    # "version":I
    .end local v2    # "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    :cond_3a
    goto :goto_52

    .line 66
    :catch_3b
    move-exception v1

    .line 67
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setAidl: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_52
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AIDL initialized mHalVersion="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-object v0
.end method

.method public blacklist setupDataCallSlice(IILandroid/telephony/data/DataProfile;ZZILandroid/net/LinkProperties;ILandroid/telephony/data/NetworkSliceInfo;ZLcom/mediatek/internal/telephony/TrafficDescriptor;I)V
    .registers 32
    .param p1, "serial"    # I
    .param p2, "accessNetwork"    # I
    .param p3, "dataProfileInfo"    # Landroid/telephony/data/DataProfile;
    .param p4, "isRoaming"    # Z
    .param p5, "roamingAllowed"    # Z
    .param p6, "reason"    # I
    .param p7, "linkProperties"    # Landroid/net/LinkProperties;
    .param p8, "pduSessionId"    # I
    .param p9, "sliceInfo"    # Landroid/telephony/data/NetworkSliceInfo;
    .param p10, "matchAllRuleAllowed"    # Z
    .param p11, "trafficDescriptor"    # Lcom/mediatek/internal/telephony/TrafficDescriptor;
    .param p12, "responseMode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 228
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    .line 229
    :cond_9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 230
    .local v1, "dnses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/4 v2, 0x0

    .line 231
    .local v2, "dnsesArr":[Ljava/lang/String;
    if-eqz p7, :cond_4b

    .line 232
    invoke-virtual/range {p7 .. p7}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    new-array v2, v3, [Ljava/lang/String;

    .line 233
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1c
    invoke-virtual/range {p7 .. p7}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_4a

    .line 234
    invoke-virtual/range {p7 .. p7}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/InetAddress;

    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 235
    invoke-virtual/range {p7 .. p7}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/InetAddress;

    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 233
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    .end local v3    # "i":I
    :cond_4a
    goto :goto_4e

    .line 238
    :cond_4b
    const/4 v3, 0x0

    new-array v2, v3, [Ljava/lang/String;

    .line 241
    :goto_4e
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->isAidl()Z

    move-result v3

    if-eqz v3, :cond_a7

    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    invoke-interface {v3}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;->getInterfaceVersion()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_a7

    .line 243
    new-instance v3, Landroid/telephony/data/DataProfile$Builder;

    invoke-direct {v3}, Landroid/telephony/data/DataProfile$Builder;-><init>()V

    .line 244
    invoke-virtual/range {p3 .. p3}, Landroid/telephony/data/DataProfile;->getType()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/telephony/data/DataProfile$Builder;->setType(I)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v3

    .line 245
    invoke-virtual/range {p3 .. p3}, Landroid/telephony/data/DataProfile;->isPreferred()Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/telephony/data/DataProfile$Builder;->setPreferred(Z)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v3

    .line 247
    invoke-virtual/range {p3 .. p3}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/telephony/data/DataProfile$Builder;->setApnSetting(Landroid/telephony/data/ApnSetting;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v3

    .line 248
    invoke-virtual {v3}, Landroid/telephony/data/DataProfile$Builder;->build()Landroid/telephony/data/DataProfile;

    move-result-object v18

    .line 249
    .local v18, "dp":Landroid/telephony/data/DataProfile;
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->mDataProxyMtk:Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    invoke-static/range {v18 .. v18}, Lcom/android/internal/telephony/RILUtils;->convertToHalDataProfile(Landroid/telephony/data/DataProfile;)Landroid/hardware/radio/data/DataProfileInfo;

    move-result-object v6

    .line 250
    invoke-static/range {p7 .. p7}, Lcom/android/internal/telephony/RILUtils;->convertToHalLinkProperties(Landroid/net/LinkProperties;)[Landroid/hardware/radio/data/LinkAddress;

    move-result-object v9

    .line 251
    invoke-static/range {p9 .. p9}, Lcom/android/internal/telephony/RILUtils;->convertToHalSliceInfoAidl(Landroid/telephony/data/NetworkSliceInfo;)Landroid/hardware/radio/data/SliceInfo;

    move-result-object v12

    .line 253
    invoke-static/range {p11 .. p11}, Lcom/mediatek/internal/telephony/MtkRadioExDataProxy;->convertToHalTrafficDescriptor(Lcom/mediatek/internal/telephony/TrafficDescriptor;)Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;

    move-result-object v14

    .line 249
    const/4 v15, 0x0

    const/16 v17, 0x0

    move/from16 v4, p1

    move/from16 v5, p2

    move/from16 v7, p5

    move/from16 v8, p6

    move-object v10, v2

    move/from16 v11, p8

    move/from16 v13, p10

    move/from16 v16, p12

    invoke-interface/range {v3 .. v17}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;->setupDataCallSlice(IILandroid/hardware/radio/data/DataProfileInfo;ZI[Landroid/hardware/radio/data/LinkAddress;[Ljava/lang/String;ILandroid/hardware/radio/data/SliceInfo;ZLvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;Ljava/lang/String;II)V

    .line 257
    .end local v18    # "dp":Landroid/telephony/data/DataProfile;
    nop

    .line 261
    return-void

    .line 258
    :cond_a7
    const-string v3, "MtkRadioExDataProxy"

    const-string v4, "setupDataCallSlice not supported!"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    new-instance v3, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v3}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v3
.end method
