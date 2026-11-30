.class Lcom/android/server/uwb/UwbCountryCode$2;
.super Ljava/lang/Object;
.source "UwbCountryCode.java"

# interfaces
.implements Landroid/location/LocationListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/UwbCountryCode;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/UwbCountryCode;)V
    .registers 2

    .line 427
    iput-object p1, p0, Lcom/android/server/uwb/UwbCountryCode$2;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .registers 6

    .line 430
    const-string v0, "Fused Provider onLocationChanged: "

    iget-object v1, p0, Lcom/android/server/uwb/UwbCountryCode$2;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    monitor-enter v1

    .line 431
    :try_start_5
    const-string v2, "UwbCountryCode"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    invoke-virtual {p1}, Landroid/location/Location;->isComplete()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 433
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode$2;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    invoke-static {v0, p1}, Lcom/android/server/uwb/UwbCountryCode;->-$$Nest$msetCountryCodeFromGeocodingLocation(Lcom/android/server/uwb/UwbCountryCode;Landroid/location/Location;)V

    .line 434
    iget-object p1, p0, Lcom/android/server/uwb/UwbCountryCode$2;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    invoke-static {p1}, Lcom/android/server/uwb/UwbCountryCode;->-$$Nest$mstartRetryRequest(Lcom/android/server/uwb/UwbCountryCode;)V

    .line 435
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode$2;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    invoke-static {p0}, Lcom/android/server/uwb/UwbCountryCode;->-$$Nest$mstopFusedLocationManager(Lcom/android/server/uwb/UwbCountryCode;)V

    goto :goto_2e

    :catchall_2c
    move-exception p0

    goto :goto_30

    .line 437
    :cond_2e
    :goto_2e
    monitor-exit v1

    return-void

    :goto_30
    monitor-exit v1
    :try_end_31
    .catchall {:try_start_5 .. :try_end_31} :catchall_2c

    throw p0
.end method
