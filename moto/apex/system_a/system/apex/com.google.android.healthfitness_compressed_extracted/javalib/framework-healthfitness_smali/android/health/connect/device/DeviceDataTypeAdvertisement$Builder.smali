.class public final Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;
.super Ljava/lang/Object;
.source "DeviceDataTypeAdvertisement.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/device/DeviceDataTypeAdvertisement;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final blacklist mDataType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mIsAvailable:Z

.field private blacklist mIsUserEnabled:Z

.field private blacklist mIsVisibleByDefaultInMatchmaking:Z


# direct methods
.method public constructor blacklist <init>(Ljava/lang/Class;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;)V"
        }
    .end annotation

    .line 108
    .local p1, "dataType":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->mIsAvailable:Z

    .line 102
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->mIsUserEnabled:Z

    .line 103
    iput-boolean v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->mIsVisibleByDefaultInMatchmaking:Z

    .line 109
    iput-object p1, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->mDataType:Ljava/lang/Class;

    .line 110
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/health/connect/device/DeviceDataTypeAdvertisement;
    .registers 7

    .line 156
    new-instance v0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;

    iget-object v1, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->mDataType:Ljava/lang/Class;

    iget-boolean v2, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->mIsAvailable:Z

    iget-boolean v3, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->mIsUserEnabled:Z

    iget-boolean v4, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->mIsVisibleByDefaultInMatchmaking:Z

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Landroid/health/connect/device/DeviceDataTypeAdvertisement;-><init>(Ljava/lang/Class;ZZZLandroid/health/connect/device/DeviceDataTypeAdvertisement-IA;)V

    return-object v0
.end method

.method public blacklist setAvailable(Z)Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;
    .registers 2
    .param p1, "isAvailable"    # Z

    .line 119
    iput-boolean p1, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->mIsAvailable:Z

    .line 120
    return-object p0
.end method

.method public blacklist setUserEnabled(Z)Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;
    .registers 2
    .param p1, "isUserEnabled"    # Z

    .line 128
    iput-boolean p1, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->mIsUserEnabled:Z

    .line 129
    return-object p0
.end method

.method public blacklist setVisibleByDefaultInMatchmaking(Z)Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;
    .registers 2
    .param p1, "isVisibleByDefaultInMatchmaking"    # Z

    .line 147
    iput-boolean p1, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->mIsVisibleByDefaultInMatchmaking:Z

    .line 148
    return-object p0
.end method
