.class Lcom/android/server/uwb/UwbServiceImpl$2;
.super Landroid/database/ContentObserver;
.source "UwbServiceImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/UwbServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/UwbServiceImpl;Landroid/os/Handler;)V
    .registers 3

    .line 736
    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceImpl$2;->this$0:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 3

    .line 739
    iget-object p1, p0, Lcom/android/server/uwb/UwbServiceImpl$2;->this$0:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-static {p1}, Lcom/android/server/uwb/UwbServiceImpl;->-$$Nest$misSatelliteModeSensitive(Lcom/android/server/uwb/UwbServiceImpl;)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 740
    const-string p1, "UwbServiceImpl"

    const-string v0, "Satellite mode change detected"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 741
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl$2;->this$0:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceImpl;->-$$Nest$mhandleAirplaneOrSatelliteModeEvent(Lcom/android/server/uwb/UwbServiceImpl;)V

    :cond_14
    return-void
.end method
