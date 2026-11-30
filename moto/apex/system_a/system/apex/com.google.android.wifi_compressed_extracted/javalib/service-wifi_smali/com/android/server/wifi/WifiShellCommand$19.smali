.class Lcom/android/server/wifi/WifiShellCommand$19;
.super Ljava/lang/Object;
.source "WifiShellCommand.java"

# interfaces
.implements Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;


# instance fields
.field final synthetic val$pw:Ljava/io/PrintWriter;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;)V
    .registers 3

    .line 2989
    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$19;->val$pw:Ljava/io/PrintWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanFailed()V
    .registers 2

    .line 2997
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$19;->val$pw:Ljava/io/PrintWriter;

    const-string v0, "NL80211 pno scan failed."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public onScanResultReady()V
    .registers 2

    .line 2992
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$19;->val$pw:Ljava/io/PrintWriter;

    const-string v0, "NL80211 pno scan results ready."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method
