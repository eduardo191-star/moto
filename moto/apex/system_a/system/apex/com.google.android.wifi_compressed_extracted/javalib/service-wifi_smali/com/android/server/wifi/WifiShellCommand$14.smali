.class Lcom/android/server/wifi/WifiShellCommand$14;
.super Landroid/net/wifi/aware/AttachCallback;
.source "WifiShellCommand.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;)V
    .registers 2

    .line 2624
    invoke-direct {p0}, Landroid/net/wifi/aware/AttachCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Landroid/net/wifi/aware/WifiAwareSession;)V
    .registers 3

    .line 2627
    const-string p0, "ShellCommand"

    const-string v0, "onAttached"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2628
    invoke-static {p1}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$sfputsWifiAwareSession(Landroid/net/wifi/aware/WifiAwareSession;)V

    return-void
.end method
