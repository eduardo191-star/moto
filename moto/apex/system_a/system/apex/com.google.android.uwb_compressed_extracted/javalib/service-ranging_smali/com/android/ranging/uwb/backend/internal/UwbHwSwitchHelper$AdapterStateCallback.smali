.class Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;
.super Ljava/lang/Object;
.source "UwbHwSwitchHelper.java"

# interfaces
.implements Landroid/uwb/UwbManager$AdapterStateCallback;


# instance fields
.field private final mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

.field private final mWaitForState:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Ljava/util/concurrent/CountDownLatch;Ljava/lang/Integer;)V
    .registers 3

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    .line 83
    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;->mWaitForState:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public onStateChanged(II)V
    .registers 6

    .line 88
    invoke-static {}, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Uwb adapter state = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " reason = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    iget-object p2, p0, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;->mWaitForState:Ljava/lang/Integer;

    if-eqz p2, :cond_2d

    .line 90
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-ne p2, p1, :cond_2c

    .line 91
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_2c
    return-void

    .line 94
    :cond_2d
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
