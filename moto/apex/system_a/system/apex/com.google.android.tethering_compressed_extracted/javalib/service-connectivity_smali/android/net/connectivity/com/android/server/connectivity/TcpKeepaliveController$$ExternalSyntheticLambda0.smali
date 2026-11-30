.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/os/MessageQueue$OnFileDescriptorEventListener;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;

.field public final synthetic f$1:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController$$ExternalSyntheticLambda0;->f$1:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    return-void
.end method


# virtual methods
.method public final onFileDescriptorEvents(Ljava/io/FileDescriptor;I)I
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController$$ExternalSyntheticLambda0;->f$1:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    invoke-static {v0, p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->$r8$lambda$_9dbZMgz8MHO9a34CGtlZhQc980(Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;Ljava/io/FileDescriptor;I)I

    move-result p0

    return p0
.end method
