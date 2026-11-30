.class Lcom/android/server/uwb/UwbServiceImpl$3;
.super Landroid/content/BroadcastReceiver;
.source "UwbServiceImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/UwbServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/UwbServiceImpl;)V
    .registers 2

    .line 749
    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceImpl$3;->this$0:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 752
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl$3;->this$0:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceImpl;->-$$Nest$monUserRestrictionsChanged(Lcom/android/server/uwb/UwbServiceImpl;)V

    return-void
.end method
