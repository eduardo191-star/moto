.class public Landroid/net/http/internal/org/chromium/net/ConnectivityManagerShim;
.super Ljava/lang/Object;
.source "ConnectivityManagerShim.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 17
    const-class v0, Landroid/net/http/internal/org/chromium/net/ConnectivityManagerShim;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/ConnectivityManagerShim;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist registerQuicConnectionClosePayload(Landroid/net/ConnectivityManager;I[B)V
    .registers 7
    .param p0, "cm"    # Landroid/net/ConnectivityManager;
    .param p1, "socket"    # I
    .param p2, "payload"    # [B

    .line 21
    :try_start_0
    invoke-static {p1}, Landroid/os/ParcelFileDescriptor;->fromFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_19

    .line 22
    .local v0, "pfd":Landroid/os/ParcelFileDescriptor;
    :try_start_4
    invoke-virtual {p0, v0, p2}, Landroid/net/ConnectivityManager;->registerQuicConnectionClosePayload(Landroid/os/ParcelFileDescriptor;[B)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_d

    .line 23
    if-eqz v0, :cond_c

    :try_start_9
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_c} :catch_19

    .line 25
    .end local v0    # "pfd":Landroid/os/ParcelFileDescriptor;
    :cond_c
    goto :goto_32

    .line 21
    .restart local v0    # "pfd":Landroid/os/ParcelFileDescriptor;
    :catchall_d
    move-exception v1

    if-eqz v0, :cond_18

    :try_start_10
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_14

    goto :goto_18

    :catchall_14
    move-exception v2

    :try_start_15
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "cm":Landroid/net/ConnectivityManager;
    .end local p1    # "socket":I
    .end local p2    # "payload":[B
    :cond_18
    :goto_18
    throw v1
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_19} :catch_19

    .line 23
    .end local v0    # "pfd":Landroid/os/ParcelFileDescriptor;
    .restart local p0    # "cm":Landroid/net/ConnectivityManager;
    .restart local p1    # "socket":I
    .restart local p2    # "payload":[B
    :catch_19
    move-exception v0

    .line 24
    .local v0, "e":Ljava/io/IOException;
    sget-object v1, Landroid/net/http/internal/org/chromium/net/ConnectivityManagerShim;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to register QUIC connection close payload: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    .end local v0    # "e":Ljava/io/IOException;
    :goto_32
    return-void
.end method

.method public static blacklist unregisterQuicConnectionClosePayload(Landroid/net/ConnectivityManager;I)V
    .registers 6
    .param p0, "cm"    # Landroid/net/ConnectivityManager;
    .param p1, "socket"    # I

    .line 30
    :try_start_0
    invoke-static {p1}, Landroid/os/ParcelFileDescriptor;->fromFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_19

    .line 31
    .local v0, "pfd":Landroid/os/ParcelFileDescriptor;
    :try_start_4
    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->unregisterQuicConnectionClosePayload(Landroid/os/ParcelFileDescriptor;)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_d

    .line 32
    if-eqz v0, :cond_c

    :try_start_9
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_c} :catch_19

    .line 34
    .end local v0    # "pfd":Landroid/os/ParcelFileDescriptor;
    :cond_c
    goto :goto_32

    .line 30
    .restart local v0    # "pfd":Landroid/os/ParcelFileDescriptor;
    :catchall_d
    move-exception v1

    if-eqz v0, :cond_18

    :try_start_10
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_14

    goto :goto_18

    :catchall_14
    move-exception v2

    :try_start_15
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "cm":Landroid/net/ConnectivityManager;
    .end local p1    # "socket":I
    :cond_18
    :goto_18
    throw v1
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_19} :catch_19

    .line 32
    .end local v0    # "pfd":Landroid/os/ParcelFileDescriptor;
    .restart local p0    # "cm":Landroid/net/ConnectivityManager;
    .restart local p1    # "socket":I
    :catch_19
    move-exception v0

    .line 33
    .local v0, "e":Ljava/io/IOException;
    sget-object v1, Landroid/net/http/internal/org/chromium/net/ConnectivityManagerShim;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to unregister QUIC connection close payload: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    .end local v0    # "e":Ljava/io/IOException;
    :goto_32
    return-void
.end method
