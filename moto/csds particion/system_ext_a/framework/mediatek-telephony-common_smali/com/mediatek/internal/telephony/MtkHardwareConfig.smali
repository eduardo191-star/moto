.class public final Lcom/mediatek/internal/telephony/MtkHardwareConfig;
.super Lcom/android/internal/telephony/HardwareConfig;
.source "MtkHardwareConfig.java"


# direct methods
.method public constructor blacklist <init>(I)V
    .registers 2
    .param p1, "type"    # I

    .line 47
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/HardwareConfig;-><init>(I)V

    .line 48
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "res"    # Ljava/lang/String;

    .line 54
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/HardwareConfig;-><init>(Ljava/lang/String;)V

    .line 55
    return-void
.end method


# virtual methods
.method public blacklist hasLimitDataProfilesCapability()Z
    .registers 3

    .line 61
    const-string v0, "ro.vendor.mtk_mipc_support"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 62
    const/4 v0, 0x1

    return v0

    .line 64
    :cond_10
    const/4 v0, 0x0

    return v0
.end method
