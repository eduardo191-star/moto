.class final Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;
.super Ljava/lang/Object;
.source "AudioDeviceBrokerExt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LeCgClientInfo"
.end annotation


# instance fields
.field mCb:Landroid/os/IBinder;

.field mDevice:Landroid/media/AudioDeviceAttributes;

.field mEventSource:Ljava/lang/String;

.field mLeCgAudioMode:I

.field mPid:I


# direct methods
.method constructor <init>(Landroid/os/IBinder;ILandroid/media/AudioDeviceAttributes;ILjava/lang/String;)V
    .registers 6
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "pid"    # I
    .param p3, "device"    # Landroid/media/AudioDeviceAttributes;
    .param p4, "LeCgAudioMode"    # I
    .param p5, "eventSource"    # Ljava/lang/String;

    .line 753
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 754
    iput-object p3, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;->mDevice:Landroid/media/AudioDeviceAttributes;

    .line 755
    iput-object p1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;->mCb:Landroid/os/IBinder;

    .line 756
    iput p2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;->mPid:I

    .line 757
    iput p4, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;->mLeCgAudioMode:I

    .line 758
    iput-object p5, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;->mEventSource:Ljava/lang/String;

    .line 759
    return-void
.end method
