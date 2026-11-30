.class Lcom/android/server/thread/ThreadNetworkCountryCode$1;
.super Ljava/lang/Object;
.source "ThreadNetworkCountryCode.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/thread/ThreadNetworkCountryCode;->registerGeocoderCountryCodeCallback()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;


# direct methods
.method constructor <init>(Lcom/android/server/thread/ThreadNetworkCountryCode;)V
    .registers 2

    .line 299
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$1;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .registers 2

    .line 301
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode$1;->this$0:Lcom/android/server/thread/ThreadNetworkCountryCode;

    invoke-static {p0, p1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->-$$Nest$msetCountryCodeFromGeocodingLocation(Lcom/android/server/thread/ThreadNetworkCountryCode;Landroid/location/Location;)V

    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .registers 4

    .line 0
    return-void
.end method
