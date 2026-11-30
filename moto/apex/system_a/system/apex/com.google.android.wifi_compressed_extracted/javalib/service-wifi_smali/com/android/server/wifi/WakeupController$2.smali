.class Lcom/android/server/wifi/WakeupController$2;
.super Landroid/database/ContentObserver;
.source "WakeupController.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WakeupController;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WakeupController;Landroid/os/Handler;)V
    .registers 3

    .line 176
    iput-object p1, p0, Lcom/android/server/wifi/WakeupController$2;->this$0:Lcom/android/server/wifi/WakeupController;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 180
    iget-object p1, p0, Lcom/android/server/wifi/WakeupController$2;->this$0:Lcom/android/server/wifi/WakeupController;

    invoke-static {p1}, Lcom/android/server/wifi/WakeupController;->-$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/WakeupController;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 193
    iget-object p1, p0, Lcom/android/server/wifi/WakeupController$2;->this$0:Lcom/android/server/wifi/WakeupController;

    invoke-static {p1}, Lcom/android/server/wifi/WakeupController;->-$$Nest$mreadWifiWakeupEnabledFromSettings(Lcom/android/server/wifi/WakeupController;)V

    .line 194
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController$2;->this$0:Lcom/android/server/wifi/WakeupController;

    invoke-static {p0}, Lcom/android/server/wifi/WakeupController;->-$$Nest$fgetmWakeupOnboarding(Lcom/android/server/wifi/WakeupController;)Lcom/android/server/wifi/WakeupOnboarding;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupOnboarding;->setOnboarded()V

    return-void
.end method
