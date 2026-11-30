.class final Lcom/android/safetycenter/SafetyCenterTimeouts;
.super Ljava/lang/Object;
.source "SafetyCenterTimeouts.java"


# instance fields
.field private final mForegroundHandler:Landroid/os/Handler;

.field private final mTimeouts:Ljava/util/ArrayDeque;


# direct methods
.method constructor <init>()V
    .registers 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Ljava/util/ArrayDeque;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterTimeouts;->mTimeouts:Ljava/util/ArrayDeque;

    .line 47
    invoke-static {}, Lcom/android/permission/util/ForegroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterTimeouts;->mForegroundHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method add(Ljava/lang/Runnable;Ljava/time/Duration;)V
    .registers 5

    .line 53
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterTimeouts;->mTimeouts:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0xa

    if-lt v0, v1, :cond_17

    .line 54
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterTimeouts;->mTimeouts:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/android/safetycenter/SafetyCenterTimeouts;->remove(Ljava/lang/Runnable;)V

    .line 56
    :cond_17
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterTimeouts;->mTimeouts:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 57
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterTimeouts;->mForegroundHandler:Landroid/os/Handler;

    invoke-virtual {p2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method clear()V
    .registers 3

    .line 68
    :goto_0
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterTimeouts;->mTimeouts:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    .line 69
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterTimeouts;->mForegroundHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterTimeouts;->mTimeouts:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_16
    return-void
.end method

.method dump(Ljava/io/PrintWriter;)V
    .registers 5

    .line 75
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterTimeouts;->mTimeouts:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    .line 76
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "TIMEOUTS ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 77
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterTimeouts;->mTimeouts:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 79
    :goto_23
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4a

    .line 80
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\t["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "] "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move v0, v2

    goto :goto_23

    .line 82
    :cond_4a
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method remove(Ljava/lang/Runnable;)V
    .registers 3

    .line 62
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterTimeouts;->mTimeouts:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->remove(Ljava/lang/Object;)Z

    .line 63
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterTimeouts;->mForegroundHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
