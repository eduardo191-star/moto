.class Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver$1;
.super Landroid/content/IIntentSender$Stub;
.source "AppPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;)V
    .registers 2

    .line 398
    iput-object p1, p0, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver$1;->this$0:Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;

    invoke-direct {p0}, Landroid/content/IIntentSender$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public send(ILandroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Landroid/content/IIntentReceiver;Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 8

    .line 403
    :try_start_0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver$1;->this$0:Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;

    invoke-static {p0}, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;->-$$Nest$fgetmResult(Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p0

    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 p3, 0x5

    invoke-virtual {p0, p2, p3, p4, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;JLjava/util/concurrent/TimeUnit;)Z
    :try_end_d
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception p0

    .line 405
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method
