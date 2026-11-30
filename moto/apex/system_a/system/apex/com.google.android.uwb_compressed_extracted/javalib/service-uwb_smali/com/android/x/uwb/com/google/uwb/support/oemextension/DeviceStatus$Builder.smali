.class public Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;
.super Ljava/lang/Object;
.source "DeviceStatus.java"


# instance fields
.field private final mChipId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private final mDeviceState:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;->mDeviceState:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 84
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;->mChipId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus;
    .registers 4

    .line 97
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus;

    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;->mDeviceState:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 98
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;->mChipId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 99
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus;-><init>(ILjava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$1;)V

    return-object v0
.end method

.method public setChipId(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;
    .registers 3

    .line 92
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;->mChipId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setDeviceState(I)Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;
    .registers 3

    .line 87
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;->mDeviceState:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
