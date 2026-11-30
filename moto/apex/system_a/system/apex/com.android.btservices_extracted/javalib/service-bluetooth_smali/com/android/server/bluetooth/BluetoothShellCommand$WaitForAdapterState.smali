.class Lcom/android/server/bluetooth/BluetoothShellCommand$WaitForAdapterState;
.super Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;
.source "BluetoothShellCommand.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/bluetooth/BluetoothShellCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "WaitForAdapterState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/bluetooth/BluetoothShellCommand;


# direct methods
.method constructor <init>(Lcom/android/server/bluetooth/BluetoothShellCommand;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$WaitForAdapterState;->this$0:Lcom/android/server/bluetooth/BluetoothShellCommand;

    const/4 p1, 0x0

    .line 109
    const-string v0, "wait-for-state"

    invoke-direct {p0, p1, v0}, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;-><init>(ZLjava/lang/String;)V

    return-void
.end method

.method private getWaitingState(Ljava/lang/String;)I
    .registers 10

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, -0x1

    if-nez v0, :cond_1d

    return v2

    :cond_1d
    const/4 v0, 0x2

    .line 113
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 114
    array-length v3, v1

    const-string v4, ": "

    if-ne v3, v0, :cond_b6

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    aget-object v5, v1, v3

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b6

    const/4 v0, 0x1

    .line 122
    aget-object v5, v1, v0

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v6

    const v7, 0x29d78c81

    if-eq v6, v7, :cond_50

    const v3, 0x7d38806d

    if-eq v6, v3, :cond_46

    goto :goto_59

    :cond_46
    const-string v3, "STATE_ON"

    invoke-virtual {v5, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_59

    move v2, v0

    goto :goto_59

    :cond_50
    const-string v6, "STATE_OFF"

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_59

    move v2, v3

    :cond_59
    :goto_59
    if-eqz v2, :cond_b3

    if-ne v2, v0, :cond_60

    const/16 p0, 0xc

    return p0

    .line 128
    :cond_60
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": Invalid state value: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". From: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 129
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothShellCommand;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$WaitForAdapterState;->this$0:Lcom/android/server/bluetooth/BluetoothShellCommand;

    invoke-virtual {v0}, Lcom/android/bluetooth/x/com/android/modules/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 131
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothShellCommand;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 132
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$WaitForAdapterState;->this$0:Lcom/android/server/bluetooth/BluetoothShellCommand;

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/BluetoothShellCommand;->-$$Nest$mprintHelp(Lcom/android/server/bluetooth/BluetoothShellCommand;Ljava/io/PrintWriter;)V

    .line 133
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    :cond_b3
    const/16 p0, 0xa

    return p0

    .line 115
    :cond_b6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": Invalid state format: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 116
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothShellCommand;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$WaitForAdapterState;->this$0:Lcom/android/server/bluetooth/BluetoothShellCommand;

    invoke-virtual {v0}, Lcom/android/bluetooth/x/com/android/modules/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 118
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothShellCommand;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 119
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$WaitForAdapterState;->this$0:Lcom/android/server/bluetooth/BluetoothShellCommand;

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/BluetoothShellCommand;->-$$Nest$mprintHelp(Lcom/android/server/bluetooth/BluetoothShellCommand;Ljava/io/PrintWriter;)V

    .line 120
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method


# virtual methods
.method public exec(Ljava/lang/String;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$WaitForAdapterState;->this$0:Lcom/android/server/bluetooth/BluetoothShellCommand;

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothShellCommand;->-$$Nest$fgetmManagerService(Lcom/android/server/bluetooth/BluetoothShellCommand;)Lcom/android/server/bluetooth/BluetoothManagerService;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothShellCommand$WaitForAdapterState;->getWaitingState(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->waitForManagerState(I)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x0

    goto :goto_13

    :cond_12
    const/4 p0, -0x1

    .line 143
    :goto_13
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothShellCommand;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": Return value is "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method isMatch(Ljava/lang/String;)Z
    .registers 2

    .line 138
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothShellCommand$WaitForAdapterState;->getWaitingState(Ljava/lang/String;)I

    move-result p0

    const/4 p1, -0x1

    if-eq p0, p1, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    return p0
.end method

.method public onHelp(Ljava/io/PrintWriter;)V
    .registers 4

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":<STATE>"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 149
    const-string p0, "    Wait until the adapter state is <STATE>. <STATE> can be one of STATE_OFF | STATE_ON"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 151
    const-string p0, "    Note: This command can timeout and failed"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method
