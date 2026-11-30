.class Lcom/android/server/wifi/WifiVendorHal$WifiChipInfo;
.super Ljava/lang/Object;
.source "WifiVendorHal.java"


# instance fields
.field public capabilities:Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 136
    iput-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$WifiChipInfo;->capabilities:Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiVendorHal-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiVendorHal$WifiChipInfo;-><init>()V

    return-void
.end method
