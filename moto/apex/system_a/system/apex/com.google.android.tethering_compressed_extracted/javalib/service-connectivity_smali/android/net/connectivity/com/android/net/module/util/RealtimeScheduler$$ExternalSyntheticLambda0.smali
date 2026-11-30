.class public final synthetic Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/os/MessageQueue$OnFileDescriptorEventListener;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;

    return-void
.end method


# virtual methods
.method public final onFileDescriptorEvents(Ljava/io/FileDescriptor;I)I
    .registers 3

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->$r8$lambda$jzAkNHMq4NOVFBfCytKPIC-pTLc(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;Ljava/io/FileDescriptor;I)I

    move-result p0

    return p0
.end method
