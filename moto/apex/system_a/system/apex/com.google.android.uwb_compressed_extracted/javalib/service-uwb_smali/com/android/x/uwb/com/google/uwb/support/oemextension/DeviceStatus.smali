.class public Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus;
.super Ljava/lang/Object;
.source "DeviceStatus.java"


# instance fields
.field private final mChipId:Ljava/lang/String;

.field private final mDeviceState:I


# direct methods
.method private constructor <init>(ILjava/lang/String;)V
    .registers 3

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus;->mDeviceState:I

    .line 54
    iput-object p2, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus;->mChipId:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(ILjava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$1;)V
    .registers 4

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus;-><init>(ILjava/lang/String;)V

    return-void
.end method

.method public static getBundleVersion()I
    .registers 1

    .line 0
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public toBundle()Landroid/os/PersistableBundle;
    .registers 4

    .line 58
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 59
    const-string v1, "bundle_version"

    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus;->getBundleVersion()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 60
    const-string v1, "device_state"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus;->mDeviceState:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 61
    const-string v1, "chip_id"

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus;->mChipId:Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
