.class Lcom/android/server/wifi/WifiShellCommand$3;
.super Landroid/net/wifi/ILastCallerListener$Stub;
.source "WifiShellCommand.java"


# instance fields
.field final synthetic val$apiType:I


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;I)V
    .registers 3

    .line 789
    iput p2, p0, Lcom/android/server/wifi/WifiShellCommand$3;->val$apiType:I

    invoke-direct {p0}, Landroid/net/wifi/ILastCallerListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Ljava/lang/String;Z)V
    .registers 5

    .line 792
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getLastCallerInfoForApi "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/WifiShellCommand$3;->val$apiType:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ": packageName="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", enabled="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ShellCommand"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
