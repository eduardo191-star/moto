.class Lcom/android/server/uwb/UwbSessionManager$WaitObj;
.super Ljava/lang/Object;
.source "UwbSessionManager.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4730
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method blockingNotify()V
    .registers 1

    .line 4738
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    return-void
.end method

.method blockingWait()V
    .registers 1

    .line 4734
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V

    return-void
.end method
