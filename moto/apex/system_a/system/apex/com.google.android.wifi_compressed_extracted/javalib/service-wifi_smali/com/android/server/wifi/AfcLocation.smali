.class public abstract Lcom/android/server/wifi/AfcLocation;
.super Ljava/lang/Object;
.source "AfcLocation.java"


# instance fields
.field mHeight:D

.field mHeightType:Ljava/lang/String;

.field mLocationType:I

.field mVerticalUncertainty:D


# direct methods
.method public constructor <init>(Landroid/location/Location;)V
    .registers 4

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    sget-object v0, Lcom/android/server/wifi/AfcLocation$LocationType;->LOCATION_TYPE_UNKNOWN:Lcom/android/server/wifi/AfcLocation$LocationType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/AfcLocation;->mLocationType:I

    .line 51
    invoke-virtual {p1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/AfcLocation;->mHeight:D

    .line 52
    invoke-virtual {p1}, Landroid/location/Location;->getVerticalAccuracyMeters()F

    move-result p1

    float-to-double v0, p1

    iput-wide v0, p0, Lcom/android/server/wifi/AfcLocation;->mVerticalUncertainty:D

    .line 53
    sget-object p1, Lcom/android/server/wifi/AfcLocation$HeightType;->AMSL:Lcom/android/server/wifi/AfcLocation$HeightType;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/AfcLocation;->mHeightType:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract checkLocation(Landroid/location/Location;)Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;
.end method

.method public abstract toJson()Lorg/json/JSONObject;
.end method
