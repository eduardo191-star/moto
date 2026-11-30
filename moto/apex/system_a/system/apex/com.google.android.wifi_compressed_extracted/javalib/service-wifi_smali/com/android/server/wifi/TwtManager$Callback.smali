.class Lcom/android/server/wifi/TwtManager$Callback;
.super Ljava/lang/Object;
.source "TwtManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public mCallback:Landroid/os/IInterface;

.field public final mId:I

.field public final mOwner:I

.field public mSessionId:I

.field public final mTimestamp:J

.field public final mType:Lcom/android/server/wifi/TwtManager$CallbackType;

.field final synthetic this$0:Lcom/android/server/wifi/TwtManager;


# direct methods
.method public static synthetic $r8$lambda$KYYu9T9Kcmi7l10HnOZwFr_gPWE(Lcom/android/server/wifi/TwtManager$Callback;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/TwtManager$Callback;->lambda$binderDied$0()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/TwtManager;ILandroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V
    .registers 7

    .line 72
    iput-object p1, p0, Lcom/android/server/wifi/TwtManager$Callback;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 67
    iput v0, p0, Lcom/android/server/wifi/TwtManager$Callback;->mSessionId:I

    .line 73
    iput p2, p0, Lcom/android/server/wifi/TwtManager$Callback;->mId:I

    .line 74
    iput-object p3, p0, Lcom/android/server/wifi/TwtManager$Callback;->mCallback:Landroid/os/IInterface;

    .line 75
    iput-object p4, p0, Lcom/android/server/wifi/TwtManager$Callback;->mType:Lcom/android/server/wifi/TwtManager$CallbackType;

    .line 76
    iput p5, p0, Lcom/android/server/wifi/TwtManager$Callback;->mOwner:I

    .line 77
    invoke-static {p1}, Lcom/android/server/wifi/TwtManager;->-$$Nest$fgetmClock(Lcom/android/server/wifi/TwtManager;)Lcom/android/server/wifi/Clock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/wifi/TwtManager$Callback;->mTimestamp:J

    return-void
.end method

.method private synthetic lambda$binderDied$0()V
    .registers 3

    .line 83
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager$Callback;->this$0:Lcom/android/server/wifi/TwtManager;

    iget v1, p0, Lcom/android/server/wifi/TwtManager$Callback;->mSessionId:I

    invoke-static {v0, v1}, Lcom/android/server/wifi/TwtManager;->-$$Nest$munregisterSession(Lcom/android/server/wifi/TwtManager;I)V

    .line 84
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager$Callback;->this$0:Lcom/android/server/wifi/TwtManager;

    iget p0, p0, Lcom/android/server/wifi/TwtManager$Callback;->mId:I

    invoke-static {v0, p0}, Lcom/android/server/wifi/TwtManager;->-$$Nest$munregisterCallback(Lcom/android/server/wifi/TwtManager;I)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 82
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager$Callback;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {v0}, Lcom/android/server/wifi/TwtManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/TwtManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/TwtManager$Callback$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/TwtManager$Callback$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/TwtManager$Callback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
