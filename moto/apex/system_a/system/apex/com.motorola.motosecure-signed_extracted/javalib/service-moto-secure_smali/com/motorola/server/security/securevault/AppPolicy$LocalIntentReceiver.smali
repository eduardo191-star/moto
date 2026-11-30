.class Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;
.super Ljava/lang/Object;
.source "AppPolicy.java"


# instance fields
.field private mLocalSender:Landroid/content/IIntentSender$Stub;

.field private final mResult:Ljava/util/concurrent/LinkedBlockingQueue;


# direct methods
.method static bridge synthetic -$$Nest$fgetmResult(Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;)Ljava/util/concurrent/LinkedBlockingQueue;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;->mResult:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method private constructor <init>()V
    .registers 2

    .line 394
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 396
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;->mResult:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 398
    new-instance v0, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver$1;-><init>(Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;)V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;->mLocalSender:Landroid/content/IIntentSender$Stub;

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public getIntentSender()Landroid/content/IntentSender;
    .registers 2

    .line 411
    new-instance v0, Landroid/content/IntentSender;

    iget-object p0, p0, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;->mLocalSender:Landroid/content/IIntentSender$Stub;

    invoke-direct {v0, p0}, Landroid/content/IntentSender;-><init>(Landroid/content/IIntentSender;)V

    return-object v0
.end method
