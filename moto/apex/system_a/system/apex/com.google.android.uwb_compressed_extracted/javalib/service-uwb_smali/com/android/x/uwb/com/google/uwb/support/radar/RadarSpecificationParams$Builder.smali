.class public final Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;
.super Ljava/lang/Object;
.source "RadarSpecificationParams.java"


# instance fields
.field private final mRadarCapabilities:Ljava/util/EnumSet;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    const-class v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;

    .line 86
    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;->mRadarCapabilities:Ljava/util/EnumSet;

    return-void
.end method


# virtual methods
.method public addRadarCapability(Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;
    .registers 3

    .line 96
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;->mRadarCapabilities:Ljava/util/EnumSet;

    invoke-virtual {v0, p1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public build()Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;
    .registers 3

    .line 102
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;->mRadarCapabilities:Ljava/util/EnumSet;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;-><init>(Ljava/util/EnumSet;Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$1;)V

    return-object v0
.end method

.method public setRadarCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;
    .registers 3

    .line 90
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;->mRadarCapabilities:Ljava/util/EnumSet;

    invoke-virtual {v0, p1}, Ljava/util/EnumSet;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method
