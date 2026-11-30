.class Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;
.super Ljava/lang/Object;
.source "HalDeviceManagerUtil.java"


# instance fields
.field private mAvailableModes:Ljava/util/ArrayList;

.field private mChipId:I


# direct methods
.method constructor <init>(ILjava/util/ArrayList;)V
    .registers 4

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;->mAvailableModes:Ljava/util/ArrayList;

    .line 41
    iput p1, p0, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;->mChipId:I

    if-eqz p2, :cond_10

    .line 43
    iput-object p2, p0, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;->mAvailableModes:Ljava/util/ArrayList;

    :cond_10
    return-void
.end method


# virtual methods
.method getAvailableModes()Ljava/util/ArrayList;
    .registers 1

    .line 52
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;->mAvailableModes:Ljava/util/ArrayList;

    return-object p0
.end method

.method getChipId()I
    .registers 1

    .line 48
    iget p0, p0, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;->mChipId:I

    return p0
.end method
