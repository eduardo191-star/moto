.class Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$1;
.super Landroid/content/BroadcastReceiver;
.source "MultinetworkPolicyTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V
    .registers 2

    .line 297
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 300
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->-$$Nest$mreevaluateInternal(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V

    return-void
.end method
