.class Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$MessageTask;
.super Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;
.source "RealtimeScheduler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MessageTask"
.end annotation


# instance fields
.field private final mMessage:Landroid/os/Message;


# direct methods
.method static bridge synthetic -$$Nest$fgetmMessage(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$MessageTask;)Landroid/os/Message;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$MessageTask;->mMessage:Landroid/os/Message;

    return-object p0
.end method

.method constructor <init>(Landroid/os/Message;J)V
    .registers 4

    .line 123
    invoke-direct {p0, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;-><init>(J)V

    .line 124
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$MessageTask;->mMessage:Landroid/os/Message;

    return-void
.end method


# virtual methods
.method public post(Landroid/os/Handler;)V
    .registers 2

    .line 134
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$MessageTask;->mMessage:Landroid/os/Message;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
