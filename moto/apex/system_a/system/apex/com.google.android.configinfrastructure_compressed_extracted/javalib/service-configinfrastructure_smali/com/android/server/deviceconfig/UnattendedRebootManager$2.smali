.class Lcom/android/server/deviceconfig/UnattendedRebootManager$2;
.super Landroid/content/BroadcastReceiver;
.source "UnattendedRebootManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/deviceconfig/UnattendedRebootManager;-><init>(Landroid/content/Context;Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;Lcom/android/server/deviceconfig/SimPinReplayManager;Lcom/android/server/deviceconfig/RebootTimingConfiguration;)V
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

    .line 227
    iput-object p1, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager$2;->this$0:Lcom/android/server/deviceconfig/UnattendedRebootManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 230
    iget-object p0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager$2;->this$0:Lcom/android/server/deviceconfig/UnattendedRebootManager;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->-$$Nest$fputmLskfCaptured(Lcom/android/server/deviceconfig/UnattendedRebootManager;Z)V

    return-void
.end method
