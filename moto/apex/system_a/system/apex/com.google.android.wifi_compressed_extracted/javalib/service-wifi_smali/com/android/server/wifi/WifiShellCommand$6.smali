.class Lcom/android/server/wifi/WifiShellCommand$6;
.super Ljava/lang/Object;
.source "WifiShellCommand.java"

# interfaces
.implements Landroid/net/TetheringManager$StartTetheringCallback;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;)V
    .registers 2

    .line 1040
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTetheringFailed(I)V
    .registers 3

    .line 1048
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Tethering failed with error: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ShellCommand"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onTetheringStarted()V
    .registers 2

    .line 1043
    const-string p0, "ShellCommand"

    const-string v0, "Tethering started successfully"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
