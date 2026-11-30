.class Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$SettingObserver;
.super Landroid/database/ContentObserver;
.source "MultinetworkPolicyTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SettingObserver"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;


# direct methods
.method public constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V
    .registers 2

    .line 565
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$SettingObserver;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    const/4 p1, 0x0

    .line 566
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 571
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Should never be reached."

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onChange(ZLandroid/net/Uri;)V
    .registers 3

    .line 576
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$SettingObserver;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->reevaluateSettingsChange(Landroid/net/Uri;)V

    return-void
.end method
