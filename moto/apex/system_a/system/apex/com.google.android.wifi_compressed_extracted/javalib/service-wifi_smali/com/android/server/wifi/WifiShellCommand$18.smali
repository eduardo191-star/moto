.class Lcom/android/server/wifi/WifiShellCommand$18;
.super Ljava/lang/Object;
.source "WifiShellCommand.java"

# interfaces
.implements Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;


# instance fields
.field final synthetic val$pw:Ljava/io/PrintWriter;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;)V
    .registers 3

    .line 2978
    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$18;->val$pw:Ljava/io/PrintWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanFailed()V
    .registers 2

    .line 2986
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$18;->val$pw:Ljava/io/PrintWriter;

    const-string v0, "NL80211 scan failed."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public onScanResultReady()V
    .registers 2

    .line 2981
    const-string p0, "ShellCommand"

    const-string v0, "NL80211 scan results ready."

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
