.class Lcom/android/server/wifi/ActiveModeWarden$1;
.super Landroid/content/BroadcastReceiver;
.source "ActiveModeWarden.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ActiveModeWarden;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 2

    .line 738
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$1;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 743
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$1;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->scanAlwaysModeChanged()V

    return-void
.end method
