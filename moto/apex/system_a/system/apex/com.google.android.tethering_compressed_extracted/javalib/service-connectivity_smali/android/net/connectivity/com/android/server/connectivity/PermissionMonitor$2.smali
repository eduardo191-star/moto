.class Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$2;
.super Landroid/database/ContentObserver;
.source "PermissionMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->initialize()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;Landroid/os/Handler;)V
    .registers 3

    .line 694
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 697
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->-$$Nest$monSettingChanged(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)V

    return-void
.end method
