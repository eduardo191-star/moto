.class Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$2;
.super Ljava/lang/Object;
.source "MtkLocationExt.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 193
    iput-object p1, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$2;->this$0:Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onLocationChanged(Landroid/location/Location;)V
    .registers 6
    .param p1, "location"    # Landroid/location/Location;

    .line 196
    const-string v0, "gps"

    invoke-virtual {p1}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 197
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-eqz v0, :cond_20

    .line 198
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    cmpl-double v0, v0, v2

    if-eqz v0, :cond_20

    const/4 v0, 0x1

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    .line 199
    .local v0, "hasLatLong":Z
    :goto_21
    iget-object v1, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$2;->this$0:Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;

    invoke-virtual {p1}, Landroid/location/Location;->getTime()J

    move-result-wide v2

    invoke-static {v1, v0, v2, v3}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->-$$Nest$mdoSystemTimeSyncByGps(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;ZJ)V

    .line 201
    .end local v0    # "hasLatLong":Z
    :cond_2a
    return-void
.end method
