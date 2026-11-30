.class Lcom/android/server/uwb/UwbServiceImpl$1;
.super Landroid/content/BroadcastReceiver;
.source "UwbServiceImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/UwbServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/UwbServiceImpl;)V
    .registers 2

    .line 713
    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceImpl$1;->this$0:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 716
    const-string p1, "UwbServiceImpl"

    const-string p2, "Airplane mode change detected"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 717
    iget-object p1, p0, Lcom/android/server/uwb/UwbServiceImpl$1;->this$0:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-static {p1}, Lcom/android/server/uwb/UwbServiceImpl;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbServiceImpl;)Lcom/android/server/uwb/UwbInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getUwbCountryCode()Lcom/android/server/uwb/UwbCountryCode;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbCountryCode;->clearCachedCountryCode()V

    .line 718
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl$1;->this$0:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceImpl;->-$$Nest$mhandleAirplaneOrSatelliteModeEvent(Lcom/android/server/uwb/UwbServiceImpl;)V

    return-void
.end method
