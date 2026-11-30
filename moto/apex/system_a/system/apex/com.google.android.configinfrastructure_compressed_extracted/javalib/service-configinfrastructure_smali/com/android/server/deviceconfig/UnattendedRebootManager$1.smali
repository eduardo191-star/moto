.class Lcom/android/server/deviceconfig/UnattendedRebootManager$1;
.super Landroid/content/BroadcastReceiver;
.source "UnattendedRebootManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/UnattendedRebootManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/deviceconfig/UnattendedRebootManager;


# direct methods
.method constructor <init>(Lcom/android/server/deviceconfig/UnattendedRebootManager;)V
    .registers 2

    .line 85
    iput-object p1, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager$1;->this$0:Lcom/android/server/deviceconfig/UnattendedRebootManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 88
    iget-object p1, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager$1;->this$0:Lcom/android/server/deviceconfig/UnattendedRebootManager;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->-$$Nest$fputmChargingReceiverRegistered(Lcom/android/server/deviceconfig/UnattendedRebootManager;Z)V

    .line 89
    iget-object p1, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager$1;->this$0:Lcom/android/server/deviceconfig/UnattendedRebootManager;

    invoke-static {p1}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->-$$Nest$fgetmContext(Lcom/android/server/deviceconfig/UnattendedRebootManager;)Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager$1;->this$0:Lcom/android/server/deviceconfig/UnattendedRebootManager;

    invoke-static {p2}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->-$$Nest$fgetmChargingReceiver(Lcom/android/server/deviceconfig/UnattendedRebootManager;)Landroid/content/BroadcastReceiver;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 90
    iget-object p0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager$1;->this$0:Lcom/android/server/deviceconfig/UnattendedRebootManager;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->tryRebootOrSchedule()V

    return-void
.end method
