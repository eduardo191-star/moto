.class Lcom/android/server/bluetooth/BluetoothShellCommand;
.super Lcom/android/bluetooth/x/com/android/modules/utils/BasicShellCommandHandler;
.source "BluetoothShellCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;,
        Lcom/android/server/bluetooth/BluetoothShellCommand$Enable;,
        Lcom/android/server/bluetooth/BluetoothShellCommand$Disable;,
        Lcom/android/server/bluetooth/BluetoothShellCommand$WaitForAdapterState;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BluetoothShellCommand"


# instance fields
.field final mBluetoothCommands:[Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final mManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmManagerService(Lcom/android/server/bluetooth/BluetoothShellCommand;)Lcom/android/server/bluetooth/BluetoothManagerService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothShellCommand;->mManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mprintHelp(Lcom/android/server/bluetooth/BluetoothShellCommand;Ljava/io/PrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothShellCommand;->printHelp(Ljava/io/PrintWriter;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/bluetooth/BluetoothShellCommand;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .registers 7

    .line 155
    invoke-direct {p0}, Lcom/android/bluetooth/x/com/android/modules/utils/BasicShellCommandHandler;-><init>()V

    .line 37
    new-instance v0, Lcom/android/server/bluetooth/BluetoothShellCommand$Enable;

    invoke-direct {v0, p0}, Lcom/android/server/bluetooth/BluetoothShellCommand$Enable;-><init>(Lcom/android/server/bluetooth/BluetoothShellCommand;)V

    new-instance v1, Lcom/android/server/bluetooth/BluetoothShellCommand$Disable;

    invoke-direct {v1, p0}, Lcom/android/server/bluetooth/BluetoothShellCommand$Disable;-><init>(Lcom/android/server/bluetooth/BluetoothShellCommand;)V

    new-instance v2, Lcom/android/server/bluetooth/BluetoothShellCommand$WaitForAdapterState;

    invoke-direct {v2, p0}, Lcom/android/server/bluetooth/BluetoothShellCommand$WaitForAdapterState;-><init>(Lcom/android/server/bluetooth/BluetoothShellCommand;)V

    const/4 v3, 0x3

    new-array v3, v3, [Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    iput-object v3, p0, Lcom/android/server/bluetooth/BluetoothShellCommand;->mBluetoothCommands:[Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;

    .line 156
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothShellCommand;->mManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    return-void
.end method

.method private printHelp(Ljava/io/PrintWriter;)V
    .registers 5

    .line 196
    const-string v0, "Bluetooth Manager Commands:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 197
    const-string v0, "  help or -h"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 198
    const-string v0, "    Print this help text."

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 199
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothShellCommand;->mBluetoothCommands:[Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_13
    if-ge v1, v0, :cond_1d

    aget-object v2, p0, v1

    .line 200
    invoke-virtual {v2, p1}, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->onHelp(Ljava/io/PrintWriter;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    :cond_1d
    return-void
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 10

    if-nez p1, :cond_8

    const/4 p1, 0x0

    .line 161
    invoke-virtual {p0, p1}, Lcom/android/bluetooth/x/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 163
    :cond_8
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothShellCommand;->mBluetoothCommands:[Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v1, :cond_112

    aget-object v3, v0, v2

    .line 164
    invoke-virtual {v3, p1}, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->isMatch(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_18

    goto/16 :goto_10e

    .line 165
    :cond_18
    invoke-virtual {v3}, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->isPrivileged()Z

    move-result v4

    if-eqz v4, :cond_49

    .line 166
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    if-nez v4, :cond_25

    goto :goto_49

    .line 168
    :cond_25
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Uid "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " does not have access to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " bluetooth command"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 173
    :cond_49
    :goto_49
    :try_start_49
    invoke-virtual {p0}, Lcom/android/bluetooth/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/android/server/bluetooth/BluetoothShellCommand;->TAG:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ": Exec "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 174
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Exec "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    invoke-virtual {v3, p1}, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->exec(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_9e

    .line 177
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": Success"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 178
    invoke-static {v6, v4}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    invoke-virtual {p0}, Lcom/android/bluetooth/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_d0

    :catch_9c
    move-exception v3

    goto :goto_d1

    .line 181
    :cond_9e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": Failed with status="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 182
    invoke-static {v6, v4}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    invoke-virtual {p0}, Lcom/android/bluetooth/x/com/android/modules/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_d0
    .catch Landroid/os/RemoteException; {:try_start_49 .. :try_end_d0} :catch_9c

    :goto_d0
    return v3

    .line 187
    :goto_d1
    sget-object v4, Lcom/android/server/bluetooth/BluetoothShellCommand;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": error\nException: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    invoke-virtual {p0}, Lcom/android/bluetooth/x/com/android/modules/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 189
    invoke-virtual {v3}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    :goto_10e
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_c

    .line 192
    :cond_112
    invoke-virtual {p0, p1}, Lcom/android/bluetooth/x/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public onHelp()V
    .registers 2

    .line 205
    invoke-virtual {p0}, Lcom/android/bluetooth/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothShellCommand;->printHelp(Ljava/io/PrintWriter;)V

    return-void
.end method
