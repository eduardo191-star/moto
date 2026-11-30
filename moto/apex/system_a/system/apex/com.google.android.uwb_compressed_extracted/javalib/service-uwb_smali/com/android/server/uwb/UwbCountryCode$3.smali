.class Lcom/android/server/uwb/UwbCountryCode$3;
.super Landroid/content/BroadcastReceiver;
.source "UwbCountryCode.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/UwbCountryCode;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/UwbCountryCode;)V
    .registers 2

    .line 446
    iput-object p1, p0, Lcom/android/server/uwb/UwbCountryCode$3;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 448
    const-string p1, "UwbCountryCode"

    const-string p2, "Geocode Resolver Retry Timeout onReceive"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode$3;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    invoke-static {p0}, Lcom/android/server/uwb/UwbCountryCode;->-$$Nest$fgetmLocationManager(Lcom/android/server/uwb/UwbCountryCode;)Landroid/location/LocationManager;

    move-result-object p1

    const-string p2, "fused"

    .line 450
    invoke-virtual {p1, p2}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p1

    .line 449
    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->-$$Nest$msetCountryCodeFromGeocodingLocation(Lcom/android/server/uwb/UwbCountryCode;Landroid/location/Location;)V

    return-void
.end method
