.class public Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;
.super Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;
.source "RadarSpecificationParams.java"


# instance fields
.field private final mRadarCapabilities:Ljava/util/EnumSet;


# direct methods
.method private constructor <init>(Ljava/util/EnumSet;)V
    .registers 2

    .line 40
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;->mRadarCapabilities:Ljava/util/EnumSet;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/EnumSet;Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$1;)V
    .registers 3

    .line 32
    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;-><init>(Ljava/util/EnumSet;)V

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;
    .registers 3

    .line 58
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 62
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 64
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    move-result-object p0

    return-object p0

    .line 66
    :cond_12
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 59
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;
    .registers 3

    .line 71
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;-><init>()V

    const-string v1, "radar_capabilities"

    .line 74
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 75
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;

    move-result-object v1

    .line 73
    invoke-static {p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p0

    .line 72
    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;->setRadarCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;

    move-result-object p0

    .line 76
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 3

    .line 51
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 52
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;->mRadarCapabilities:Ljava/util/EnumSet;

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result p0

    const-string v1, "radar_capabilities"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
