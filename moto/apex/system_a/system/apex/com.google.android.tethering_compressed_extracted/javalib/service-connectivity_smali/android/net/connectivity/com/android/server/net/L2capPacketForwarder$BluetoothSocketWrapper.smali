.class public Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$BluetoothSocketWrapper;
.super Ljava/lang/Object;
.source "L2capPacketForwarder.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$IReadWriteFd;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BluetoothSocketWrapper"
.end annotation


# instance fields
.field private final mInputStream:Ljava/io/InputStream;

.field private final mOutputStream:Ljava/io/OutputStream;

.field private final mSocket:Landroid/bluetooth/BluetoothSocket;


# direct methods
.method public constructor <init>(Landroid/bluetooth/BluetoothSocket;)V
    .registers 3

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$BluetoothSocketWrapper;->mSocket:Landroid/bluetooth/BluetoothSocket;

    .line 92
    :try_start_5
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$BluetoothSocketWrapper;->mInputStream:Ljava/io/InputStream;

    .line 93
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$BluetoothSocketWrapper;->mOutputStream:Ljava/io/OutputStream;
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception p0

    .line 96
    const-string p1, "L2capPacketForwarder"

    const-string v0, "Failed to get Input/OutputStream"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    invoke-static {v0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 126
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$BluetoothSocketWrapper;->mSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothSocket;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 128
    const-string v0, "L2capPacketForwarder"

    const-string v1, "close: Failed to close BluetoothSocket"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public read([BII)I
    .registers 4

    .line 106
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$BluetoothSocketWrapper;->mInputStream:Ljava/io/InputStream;

    invoke-virtual {p0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p0

    if-ltz p0, :cond_d

    const/16 p1, 0x5f8

    if-gt p0, p1, :cond_d

    return p0

    .line 110
    :cond_d
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Packet exceeds MTU or reached EOF. Read: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public write([BII)V
    .registers 4

    .line 119
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$BluetoothSocketWrapper;->mOutputStream:Ljava/io/OutputStream;

    invoke-virtual {p0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method
