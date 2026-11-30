.class public interface abstract Lcom/android/server/ranging/session/RangingSession;
.super Ljava/lang/Object;
.source "RangingSession.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# virtual methods
.method public abstract addPeer(Landroid/ranging/raw/RawResponderRangingConfig;)V
.end method

.method public abstract appForegroundStateUpdated(Z)V
.end method

.method public abstract close()V
.end method

.method public abstract dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
.end method

.method public abstract reconfigureInterval(I)V
.end method

.method public abstract removePeer(Landroid/ranging/RangingDevice;)V
.end method

.method public abstract start(Landroid/ranging/RangingConfig;)V
.end method

.method public abstract stop()V
.end method
