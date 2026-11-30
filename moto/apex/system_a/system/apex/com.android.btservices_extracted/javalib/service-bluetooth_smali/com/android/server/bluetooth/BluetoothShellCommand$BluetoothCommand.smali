.class abstract Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;
.super Ljava/lang/Object;
.source "BluetoothShellCommand.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/bluetooth/BluetoothShellCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "BluetoothCommand"
.end annotation


# instance fields
.field final mIsPrivileged:Z

.field final mName:Ljava/lang/String;


# direct methods
.method constructor <init>(ZLjava/lang/String;)V
    .registers 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->mIsPrivileged:Z

    .line 51
    const-string p1, "Command name cannot be null"

    invoke-static {p2, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p2, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->mName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method abstract exec(Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method getName()Ljava/lang/String;
    .registers 1

    .line 55
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->mName:Ljava/lang/String;

    return-object p0
.end method

.method isMatch(Ljava/lang/String;)Z
    .registers 2

    .line 58
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->mName:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method isPrivileged()Z
    .registers 1

    .line 61
    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothShellCommand$BluetoothCommand;->mIsPrivileged:Z

    return p0
.end method

.method abstract onHelp(Ljava/io/PrintWriter;)V
.end method
