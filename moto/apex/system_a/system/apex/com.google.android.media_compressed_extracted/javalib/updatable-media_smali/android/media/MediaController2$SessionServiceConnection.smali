.class Landroid/media/MediaController2$SessionServiceConnection;
.super Ljava/lang/Object;
.source "MediaController2.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/media/MediaController2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SessionServiceConnection"
.end annotation


# instance fields
.field private final blacklist mConnectionHints:Landroid/os/Bundle;

.field final synthetic blacklist this$0:Landroid/media/MediaController2;


# direct methods
.method constructor blacklist <init>(Landroid/media/MediaController2;Landroid/os/Bundle;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 602
    iput-object p1, p0, Landroid/media/MediaController2$SessionServiceConnection;->this$0:Landroid/media/MediaController2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 603
    iput-object p2, p0, Landroid/media/MediaController2$SessionServiceConnection;->mConnectionHints:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public whitelist onBindingDied(Landroid/content/ComponentName;)V
    .registers 2

    .line 651
    iget-object p0, p0, Landroid/media/MediaController2$SessionServiceConnection;->this$0:Landroid/media/MediaController2;

    invoke-virtual {p0}, Landroid/media/MediaController2;->close()V

    return-void
.end method

.method public whitelist onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 8

    .line 609
    const-string v0, "MediaController2"

    const-string v1, "Service "

    const-string v2, "Expected connection to "

    const-string v3, "onServiceConnected "

    .line 611
    :try_start_8
    sget-boolean v4, Landroid/media/MediaController2;->DEBUG:Z

    if-eqz v4, :cond_29

    .line 612
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_29

    :catchall_24
    move-exception p1

    goto/16 :goto_9d

    :catch_27
    move-exception p2

    goto :goto_88

    .line 614
    :cond_29
    :goto_29
    iget-object v3, p0, Landroid/media/MediaController2$SessionServiceConnection;->this$0:Landroid/media/MediaController2;

    invoke-static {v3}, Landroid/media/MediaController2;->-$$Nest$fgetmSessionToken(Landroid/media/MediaController2;)Landroid/media/Session2Token;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/Session2Token;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_64

    .line 615
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/media/MediaController2$SessionServiceConnection;->this$0:Landroid/media/MediaController2;

    invoke-static {v2}, Landroid/media/MediaController2;->-$$Nest$fgetmSessionToken(Landroid/media/MediaController2;)Landroid/media/Session2Token;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/Session2Token;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " but is connected to "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5e
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_5e} :catch_27
    .catchall {:try_start_8 .. :try_end_5e} :catchall_24

    .line 631
    :goto_5e
    iget-object p0, p0, Landroid/media/MediaController2$SessionServiceConnection;->this$0:Landroid/media/MediaController2;

    invoke-virtual {p0}, Landroid/media/MediaController2;->close()V

    return-void

    .line 619
    :cond_64
    :try_start_64
    invoke-static {p2}, Landroid/media/IMediaSession2Service$Stub;->asInterface(Landroid/os/IBinder;)Landroid/media/IMediaSession2Service;

    move-result-object p2

    if-nez p2, :cond_70

    .line 621
    const-string p2, "Service interface is missing."

    invoke-static {v0, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5e

    .line 624
    :cond_70
    iget-object v2, p0, Landroid/media/MediaController2$SessionServiceConnection;->this$0:Landroid/media/MediaController2;

    iget-object v3, p0, Landroid/media/MediaController2$SessionServiceConnection;->mConnectionHints:Landroid/os/Bundle;

    invoke-static {v2, v3}, Landroid/media/MediaController2;->-$$Nest$mcreateConnectionRequest(Landroid/media/MediaController2;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v2

    .line 625
    iget-object v3, p0, Landroid/media/MediaController2$SessionServiceConnection;->this$0:Landroid/media/MediaController2;

    invoke-static {v3}, Landroid/media/MediaController2;->-$$Nest$fgetmControllerStub(Landroid/media/MediaController2;)Landroid/media/Controller2Link;

    move-result-object v3

    iget-object v4, p0, Landroid/media/MediaController2$SessionServiceConnection;->this$0:Landroid/media/MediaController2;

    invoke-static {v4}, Landroid/media/MediaController2;->-$$Nest$mgetNextSeqNumber(Landroid/media/MediaController2;)I

    move-result v4

    invoke-interface {p2, v3, v4, v2}, Landroid/media/IMediaSession2Service;->connect(Landroid/media/Controller2Link;ILandroid/os/Bundle;)V
    :try_end_87
    .catch Landroid/os/RemoteException; {:try_start_64 .. :try_end_87} :catch_27
    .catchall {:try_start_64 .. :try_end_87} :catchall_24

    return-void

    .line 628
    :goto_88
    :try_start_88
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " has died prematurely"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_9c
    .catchall {:try_start_88 .. :try_end_9c} :catchall_24

    goto :goto_5e

    .line 631
    :goto_9d
    iget-object p0, p0, Landroid/media/MediaController2$SessionServiceConnection;->this$0:Landroid/media/MediaController2;

    invoke-virtual {p0}, Landroid/media/MediaController2;->close()V

    .line 633
    throw p1
.end method

.method public whitelist onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 4

    .line 640
    sget-boolean v0, Landroid/media/MediaController2;->DEBUG:Z

    if-eqz v0, :cond_1c

    .line 641
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Session service "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is disconnected."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MediaController2"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 643
    :cond_1c
    iget-object p0, p0, Landroid/media/MediaController2$SessionServiceConnection;->this$0:Landroid/media/MediaController2;

    invoke-virtual {p0}, Landroid/media/MediaController2;->close()V

    return-void
.end method
