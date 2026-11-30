.class public abstract Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;
.super Ljava/lang/Object;
.source "MtkRadioExServiceProxy.java"


# instance fields
.field blacklist mHalVersion:Lcom/android/internal/telephony/HalVersion;

.field blacklist mIsAidl:Z

.field volatile blacklist mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    sget-object v0, Lcom/mediatek/internal/telephony/MtkRIL;->RADIO_HAL_VERSION_MTK_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 32
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    return-void
.end method


# virtual methods
.method abstract blacklist clear()V
.end method

.method public blacklist getHidl()Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;
    .registers 2

    .line 58
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    return-object v0
.end method

.method public blacklist isAidl()Z
    .registers 2

    .line 39
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;->mIsAidl:Z

    return v0
.end method

.method abstract blacklist isEmpty()Z
.end method

.method abstract blacklist responseAcknowledgementMtk()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public blacklist setHidl(Lcom/android/internal/telephony/HalVersion;Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;)V
    .registers 4
    .param p1, "halVersion"    # Lcom/android/internal/telephony/HalVersion;
    .param p2, "radio"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 48
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 49
    iput-object p2, p0, Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 50
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;->mIsAidl:Z

    .line 51
    return-void
.end method
