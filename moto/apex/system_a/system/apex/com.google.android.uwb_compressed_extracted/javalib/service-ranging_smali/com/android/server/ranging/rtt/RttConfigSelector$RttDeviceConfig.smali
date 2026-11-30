.class Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;
.super Ljava/lang/Object;
.source "RttConfigSelector.java"


# instance fields
.field mOobVersion:I

.field mServiceName:Ljava/lang/String;

.field mUsePeriodicRangingFeature:Z


# direct methods
.method constructor <init>(Ljava/lang/String;ZI)V
    .registers 4

    .line 222
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 223
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;->mServiceName:Ljava/lang/String;

    .line 224
    iput-boolean p2, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;->mUsePeriodicRangingFeature:Z

    .line 225
    iput p3, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;->mOobVersion:I

    return-void
.end method
