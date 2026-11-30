.class Lcom/android/server/wifi/WifiShellCommand$20;
.super Ljava/lang/Object;
.source "WifiShellCommand.java"

# interfaces
.implements Lcom/android/server/wifi/nl80211/Nl80211Native$PnoScanRequestCallback;


# instance fields
.field final synthetic val$pw:Ljava/io/PrintWriter;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;)V
    .registers 3

    .line 3306
    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$20;->val$pw:Ljava/io/PrintWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPnoRequestFailed()V
    .registers 2

    .line 3314
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$20;->val$pw:Ljava/io/PrintWriter;

    const-string v0, "NL80211 PNO scan request failed."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public onPnoRequestSucceeded()V
    .registers 2

    .line 3309
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$20;->val$pw:Ljava/io/PrintWriter;

    const-string v0, "NL80211 PNO scan request succeeded."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method
