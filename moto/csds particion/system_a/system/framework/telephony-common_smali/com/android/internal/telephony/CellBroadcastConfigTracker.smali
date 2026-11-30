.class public final Lcom/android/internal/telephony/CellBroadcastConfigTracker;
.super Lcom/android/internal/telephony/StateMachine;
.source "CellBroadcastConfigTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState;,
        Lcom/android/internal/telephony/CellBroadcastConfigTracker$IdleState;,
        Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmConfiguringState;,
        Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmActivatingState;,
        Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaConfiguringState;,
        Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaActivatingState;,
        Lcom/android/internal/telephony/CellBroadcastConfigTracker$Request;
    }
.end annotation


# static fields
.field private static final blacklist DBG:Z

.field public static final blacklist EVENT_RADIO_RESET:I = 0x6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field


# instance fields
.field private blacklist mCbRanges3gpp:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/telephony/CellBroadcastIdRange;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mCbRanges3gpp2:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/telephony/CellBroadcastIdRange;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mCdmaActivatingState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaActivatingState;

.field private blacklist mCdmaConfiguringState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaConfiguringState;

.field private blacklist mDefaultState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState;

.field private blacklist mGsmActivatingState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmActivatingState;

.field private blacklist mGsmConfiguringState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmConfiguringState;

.field private blacklist mIdleState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$IdleState;

.field private final blacklist mLocalLog:Lcom/android/internal/telephony/LocalLog;

.field private blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field public final blacklist mSubChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public blacklist mSubId:I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$dfqyyLJAU5VeqtMpuwq_1ZBmXu4(Landroid/telephony/CellBroadcastIdRange;Landroid/telephony/CellBroadcastIdRange;)I
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->lambda$mergeRangesAsNeeded$0(Landroid/telephony/CellBroadcastIdRange;Landroid/telephony/CellBroadcastIdRange;)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$kUUshudH8818dlh5hrjs-8GC8ZA(Ljava/util/List;Landroid/telephony/CellBroadcastIdRange;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->lambda$mergeRangesAsNeeded$1(Ljava/util/List;Landroid/telephony/CellBroadcastIdRange;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCbRanges3gpp(Lcom/android/internal/telephony/CellBroadcastConfigTracker;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCbRanges3gpp:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCbRanges3gpp2(Lcom/android/internal/telephony/CellBroadcastConfigTracker;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCbRanges3gpp2:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCdmaActivatingState(Lcom/android/internal/telephony/CellBroadcastConfigTracker;)Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaActivatingState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCdmaActivatingState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaActivatingState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCdmaConfiguringState(Lcom/android/internal/telephony/CellBroadcastConfigTracker;)Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaConfiguringState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCdmaConfiguringState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaConfiguringState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmGsmActivatingState(Lcom/android/internal/telephony/CellBroadcastConfigTracker;)Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmActivatingState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mGsmActivatingState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmActivatingState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmGsmConfiguringState(Lcom/android/internal/telephony/CellBroadcastConfigTracker;)Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmConfiguringState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mGsmConfiguringState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmConfiguringState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIdleState(Lcom/android/internal/telephony/CellBroadcastConfigTracker;)Lcom/android/internal/telephony/CellBroadcastConfigTracker$IdleState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mIdleState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$IdleState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLocalLog(Lcom/android/internal/telephony/CellBroadcastConfigTracker;)Lcom/android/internal/telephony/LocalLog;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPhone(Lcom/android/internal/telephony/CellBroadcastConfigTracker;)Lcom/android/internal/telephony/Phone;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmCbRanges3gpp(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/util/List;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCbRanges3gpp:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmCbRanges3gpp2(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/util/List;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCbRanges3gpp2:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mresetConfig(Lcom/android/internal/telephony/CellBroadcastConfigTracker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->resetConfig()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetActivation(Lcom/android/internal/telephony/CellBroadcastConfigTracker;IZLcom/android/internal/telephony/CellBroadcastConfigTracker$Request;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->setActivation(IZLcom/android/internal/telephony/CellBroadcastConfigTracker$Request;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetCdmaConfig(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/util/List;Lcom/android/internal/telephony/CellBroadcastConfigTracker$Request;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->setCdmaConfig(Ljava/util/List;Lcom/android/internal/telephony/CellBroadcastConfigTracker$Request;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetGsmConfig(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/util/List;Lcom/android/internal/telephony/CellBroadcastConfigTracker$Request;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->setGsmConfig(Ljava/util/List;Lcom/android/internal/telephony/CellBroadcastConfigTracker$Request;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetDBG()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->DBG:Z

    return v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 50
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->DBG:Z

    return-void
.end method

.method private constructor blacklist <init>(Lcom/android/internal/telephony/Phone;)V
    .registers 4

    .line 406
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CellBroadcastConfigTracker-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/StateMachine;-><init>(Ljava/lang/String;)V

    .line 64
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCbRanges3gpp:Ljava/util/List;

    .line 66
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCbRanges3gpp2:Ljava/util/List;

    .line 68
    new-instance v0, Lcom/android/internal/telephony/LocalLog;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    .line 71
    new-instance v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker$1;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$1;-><init>(Lcom/android/internal/telephony/CellBroadcastConfigTracker;)V

    iput-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mSubChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    .line 170
    new-instance v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState;-><init>(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState-IA;)V

    iput-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mDefaultState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState;

    .line 213
    new-instance v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker$IdleState;

    invoke-direct {v0, p0, v1}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$IdleState;-><init>(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Lcom/android/internal/telephony/CellBroadcastConfigTracker$IdleState-IA;)V

    iput-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mIdleState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$IdleState;

    .line 258
    new-instance v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmConfiguringState;

    invoke-direct {v0, p0, v1}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmConfiguringState;-><init>(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmConfiguringState-IA;)V

    iput-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mGsmConfiguringState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmConfiguringState;

    .line 313
    new-instance v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmActivatingState;

    invoke-direct {v0, p0, v1}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmActivatingState;-><init>(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmActivatingState-IA;)V

    iput-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mGsmActivatingState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmActivatingState;

    .line 358
    new-instance v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaConfiguringState;

    invoke-direct {v0, p0, v1}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaConfiguringState;-><init>(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaConfiguringState-IA;)V

    iput-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCdmaConfiguringState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaConfiguringState;

    .line 403
    new-instance v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaActivatingState;

    invoke-direct {v0, p0, v1}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaActivatingState;-><init>(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaActivatingState-IA;)V

    iput-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCdmaActivatingState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaActivatingState;

    .line 407
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->init(Lcom/android/internal/telephony/Phone;)V

    return-void
.end method

.method private constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Landroid/os/Handler;)V
    .registers 5

    .line 411
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CellBroadcastConfigTracker-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/android/internal/telephony/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Handler;)V

    .line 64
    new-instance p2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCbRanges3gpp:Ljava/util/List;

    .line 66
    new-instance p2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCbRanges3gpp2:Ljava/util/List;

    .line 68
    new-instance p2, Lcom/android/internal/telephony/LocalLog;

    const/16 v0, 0x80

    invoke-direct {p2, v0}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object p2, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    .line 71
    new-instance p2, Lcom/android/internal/telephony/CellBroadcastConfigTracker$1;

    invoke-direct {p2, p0}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$1;-><init>(Lcom/android/internal/telephony/CellBroadcastConfigTracker;)V

    iput-object p2, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mSubChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    .line 170
    new-instance p2, Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState;-><init>(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState-IA;)V

    iput-object p2, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mDefaultState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState;

    .line 213
    new-instance p2, Lcom/android/internal/telephony/CellBroadcastConfigTracker$IdleState;

    invoke-direct {p2, p0, v0}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$IdleState;-><init>(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Lcom/android/internal/telephony/CellBroadcastConfigTracker$IdleState-IA;)V

    iput-object p2, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mIdleState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$IdleState;

    .line 258
    new-instance p2, Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmConfiguringState;

    invoke-direct {p2, p0, v0}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmConfiguringState;-><init>(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmConfiguringState-IA;)V

    iput-object p2, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mGsmConfiguringState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmConfiguringState;

    .line 313
    new-instance p2, Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmActivatingState;

    invoke-direct {p2, p0, v0}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmActivatingState;-><init>(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmActivatingState-IA;)V

    iput-object p2, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mGsmActivatingState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmActivatingState;

    .line 358
    new-instance p2, Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaConfiguringState;

    invoke-direct {p2, p0, v0}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaConfiguringState;-><init>(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaConfiguringState-IA;)V

    iput-object p2, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCdmaConfiguringState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaConfiguringState;

    .line 403
    new-instance p2, Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaActivatingState;

    invoke-direct {p2, p0, v0}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaActivatingState;-><init>(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaActivatingState-IA;)V

    iput-object p2, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCdmaActivatingState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaActivatingState;

    .line 412
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->init(Lcom/android/internal/telephony/Phone;)V

    return-void
.end method

.method static synthetic blacklist access$000(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$100(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$1000(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$1100(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$1200(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$1300(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$1400(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$1500(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$1600(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$1700(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$1800(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$200(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$300(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$400(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$500(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$600(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$700(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$800(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$900(Lcom/android/internal/telephony/CellBroadcastConfigTracker;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist init(Lcom/android/internal/telephony/Phone;)V
    .registers 3

    .line 416
    const-string v0, "init"

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    .line 417
    iput-object p1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 418
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mSubId:I

    .line 420
    iget-object p1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mDefaultState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;)V

    .line 421
    iget-object p1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mIdleState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$IdleState;

    iget-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mDefaultState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState;

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 422
    iget-object p1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mGsmConfiguringState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmConfiguringState;

    iget-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mDefaultState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState;

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 423
    iget-object p1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mGsmActivatingState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$GsmActivatingState;

    iget-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mDefaultState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState;

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 424
    iget-object p1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCdmaConfiguringState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaConfiguringState;

    iget-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mDefaultState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState;

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 425
    iget-object p1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCdmaActivatingState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$CdmaActivatingState;

    iget-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mDefaultState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$DefaultState;

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 426
    iget-object p1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mIdleState:Lcom/android/internal/telephony/CellBroadcastConfigTracker$IdleState;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->setInitialState(Lcom/android/internal/telephony/State;)V

    return-void
.end method

.method private static synthetic blacklist lambda$mergeRangesAsNeeded$0(Landroid/telephony/CellBroadcastIdRange;Landroid/telephony/CellBroadcastIdRange;)I
    .registers 4

    .line 476
    invoke-virtual {p0}, Landroid/telephony/CellBroadcastIdRange;->getType()I

    move-result v0

    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->getType()I

    move-result v1

    if-eq v0, v1, :cond_14

    invoke-virtual {p0}, Landroid/telephony/CellBroadcastIdRange;->getType()I

    move-result p0

    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->getType()I

    move-result p1

    :goto_12
    sub-int/2addr p0, p1

    goto :goto_31

    .line 477
    :cond_14
    invoke-virtual {p0}, Landroid/telephony/CellBroadcastIdRange;->getStartId()I

    move-result v0

    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->getStartId()I

    move-result v1

    if-eq v0, v1, :cond_27

    invoke-virtual {p0}, Landroid/telephony/CellBroadcastIdRange;->getStartId()I

    move-result p0

    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->getStartId()I

    move-result p1

    goto :goto_12

    .line 478
    :cond_27
    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->getEndId()I

    move-result p1

    invoke-virtual {p0}, Landroid/telephony/CellBroadcastIdRange;->getEndId()I

    move-result p0

    sub-int p0, p1, p0

    :goto_31
    return p0
.end method

.method private static synthetic blacklist lambda$mergeRangesAsNeeded$1(Ljava/util/List;Landroid/telephony/CellBroadcastIdRange;)V
    .registers 7

    .line 481
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CellBroadcastIdRange;

    invoke-virtual {v0}, Landroid/telephony/CellBroadcastIdRange;->getType()I

    move-result v0

    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->getType()I

    move-result v1

    if-ne v0, v1, :cond_d1

    .line 482
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CellBroadcastIdRange;

    invoke-virtual {v0}, Landroid/telephony/CellBroadcastIdRange;->getEndId()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->getStartId()I

    move-result v1

    if-lt v0, v1, :cond_d1

    .line 483
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CellBroadcastIdRange;

    invoke-virtual {v0}, Landroid/telephony/CellBroadcastIdRange;->getEndId()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->getStartId()I

    move-result v1

    if-ne v0, v1, :cond_63

    .line 484
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CellBroadcastIdRange;

    invoke-virtual {v0}, Landroid/telephony/CellBroadcastIdRange;->isEnabled()Z

    move-result v0

    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->isEnabled()Z

    move-result v1

    if-eq v0, v1, :cond_63

    goto :goto_d1

    .line 488
    :cond_63
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CellBroadcastIdRange;

    invoke-virtual {v0}, Landroid/telephony/CellBroadcastIdRange;->isEnabled()Z

    move-result v0

    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->isEnabled()Z

    move-result v1

    if-ne v0, v1, :cond_ba

    .line 491
    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->getEndId()I

    move-result v0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/CellBroadcastIdRange;

    invoke-virtual {v1}, Landroid/telephony/CellBroadcastIdRange;->getEndId()I

    move-result v1

    if-le v0, v1, :cond_e9

    .line 492
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CellBroadcastIdRange;

    .line 493
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    new-instance v2, Landroid/telephony/CellBroadcastIdRange;

    .line 494
    invoke-virtual {v0}, Landroid/telephony/CellBroadcastIdRange;->getStartId()I

    move-result v3

    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->getEndId()I

    move-result p1

    invoke-virtual {v0}, Landroid/telephony/CellBroadcastIdRange;->getType()I

    move-result v4

    invoke-virtual {v0}, Landroid/telephony/CellBroadcastIdRange;->isEnabled()Z

    move-result v0

    invoke-direct {v2, v3, p1, v4, v0}, Landroid/telephony/CellBroadcastIdRange;-><init>(IIIZ)V

    .line 493
    invoke-interface {p0, v1, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_e9

    .line 489
    :cond_ba
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "range conflict "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 485
    :cond_d1
    :goto_d1
    new-instance v0, Landroid/telephony/CellBroadcastIdRange;

    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->getStartId()I

    move-result v1

    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->getEndId()I

    move-result v2

    .line 486
    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->getType()I

    move-result v3

    invoke-virtual {p1}, Landroid/telephony/CellBroadcastIdRange;->isEnabled()Z

    move-result p1

    invoke-direct {v0, v1, v2, v3, p1}, Landroid/telephony/CellBroadcastIdRange;-><init>(IIIZ)V

    .line 485
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_e9
    :goto_e9
    return-void
.end method

.method public static blacklist make(Lcom/android/internal/telephony/Phone;Landroid/os/Handler;Z)Lcom/android/internal/telephony/CellBroadcastConfigTracker;
    .registers 4

    if-nez p1, :cond_8

    .line 435
    new-instance p1, Lcom/android/internal/telephony/CellBroadcastConfigTracker;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/CellBroadcastConfigTracker;-><init>(Lcom/android/internal/telephony/Phone;)V

    goto :goto_e

    .line 436
    :cond_8
    new-instance v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/CellBroadcastConfigTracker;-><init>(Lcom/android/internal/telephony/Phone;Landroid/os/Handler;)V

    move-object p1, v0

    :goto_e
    if-eqz p2, :cond_13

    .line 438
    invoke-virtual {p1}, Lcom/android/internal/telephony/StateMachine;->start()V

    :cond_13
    return-object p1
.end method

.method public static blacklist mergeRangesAsNeeded(Ljava/util/List;)Ljava/util/List;
    .registers 3
    .param p0    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/CellBroadcastIdRange;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/telephony/CellBroadcastIdRange;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 476
    new-instance v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 479
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 480
    new-instance v1, Lcom/android/internal/telephony/CellBroadcastConfigTracker$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$$ExternalSyntheticLambda1;-><init>(Ljava/util/List;)V

    invoke-interface {p0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-object v0
.end method

.method private blacklist resetConfig()V
    .registers 2

    .line 502
    iget-object v0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCbRanges3gpp:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 503
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCbRanges3gpp2:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private blacklist setActivation(IZLcom/android/internal/telephony/CellBroadcastConfigTracker$Request;)V
    .registers 6

    .line 540
    sget-boolean v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->DBG:Z

    if-eqz v0, :cond_25

    .line 541
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setActivation("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    :cond_25
    const/4 v0, 0x3

    .line 544
    invoke-virtual {p0, v0, p3}, Lcom/android/internal/telephony/StateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_35

    .line 547
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object p0, p0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {p0, p2, p3}, Lcom/android/internal/telephony/CommandsInterface;->setGsmBroadcastActivation(ZLandroid/os/Message;)V

    goto :goto_3f

    :cond_35
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3f

    .line 549
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object p0, p0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {p0, p2, p3}, Lcom/android/internal/telephony/CommandsInterface;->setCdmaBroadcastActivation(ZLandroid/os/Message;)V

    :cond_3f
    :goto_3f
    return-void
.end method

.method private blacklist setCdmaConfig(Ljava/util/List;Lcom/android/internal/telephony/CellBroadcastConfigTracker$Request;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/CellBroadcastIdRange;",
            ">;",
            "Lcom/android/internal/telephony/CellBroadcastConfigTracker$Request;",
            ")V"
        }
    .end annotation

    .line 523
    sget-boolean v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->DBG:Z

    if-eqz v0, :cond_18

    .line 524
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setCdmaConfig with "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    .line 528
    :cond_18
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [Lcom/android/internal/telephony/cdma/CdmaSmsBroadcastConfigInfo;

    const/4 v2, 0x0

    :goto_1f
    if-ge v2, v0, :cond_3e

    .line 530
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/CellBroadcastIdRange;

    .line 531
    new-instance v4, Lcom/android/internal/telephony/cdma/CdmaSmsBroadcastConfigInfo;

    .line 532
    invoke-virtual {v3}, Landroid/telephony/CellBroadcastIdRange;->getStartId()I

    move-result v5

    invoke-virtual {v3}, Landroid/telephony/CellBroadcastIdRange;->getEndId()I

    move-result v6

    invoke-virtual {v3}, Landroid/telephony/CellBroadcastIdRange;->isEnabled()Z

    move-result v3

    const/4 v7, 0x1

    invoke-direct {v4, v5, v6, v7, v3}, Lcom/android/internal/telephony/cdma/CdmaSmsBroadcastConfigInfo;-><init>(IIIZ)V

    aput-object v4, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_3e
    const/4 p1, 0x2

    .line 535
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/StateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 536
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object p0, p0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {p0, v1, p1}, Lcom/android/internal/telephony/CommandsInterface;->setCdmaBroadcastConfig([Lcom/android/internal/telephony/cdma/CdmaSmsBroadcastConfigInfo;Landroid/os/Message;)V

    return-void
.end method

.method private blacklist setGsmConfig(Ljava/util/List;Lcom/android/internal/telephony/CellBroadcastConfigTracker$Request;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/CellBroadcastIdRange;",
            ">;",
            "Lcom/android/internal/telephony/CellBroadcastConfigTracker$Request;",
            ")V"
        }
    .end annotation

    .line 507
    sget-boolean v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->DBG:Z

    if-eqz v0, :cond_18

    .line 508
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setGsmConfig with "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    .line 511
    :cond_18
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;

    const/4 v2, 0x0

    :goto_1f
    if-ge v2, v0, :cond_41

    .line 513
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/CellBroadcastIdRange;

    .line 514
    new-instance v10, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;

    invoke-virtual {v3}, Landroid/telephony/CellBroadcastIdRange;->getStartId()I

    move-result v5

    invoke-virtual {v3}, Landroid/telephony/CellBroadcastIdRange;->getEndId()I

    move-result v6

    const/16 v8, 0xff

    .line 515
    invoke-virtual {v3}, Landroid/telephony/CellBroadcastIdRange;->isEnabled()Z

    move-result v9

    const/4 v7, 0x0

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;-><init>(IIIIZ)V

    aput-object v10, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_41
    const/4 p1, 0x2

    .line 518
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/StateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 519
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object p0, p0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {p0, v1, p1}, Lcom/android/internal/telephony/CommandsInterface;->setGsmBroadcastConfig([Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;Landroid/os/Message;)V

    return-void
.end method


# virtual methods
.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 561
    new-instance v0, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 562
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/internal/telephony/CellBroadcastConfigTracker;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 563
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 562
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 564
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 565
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Current mCbRanges3gpp:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCbRanges3gpp:Ljava/util/List;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 566
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Current mCbRanges3gpp2:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCbRanges3gpp2:Ljava/util/List;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 567
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 569
    const-string p2, "Local logs:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 570
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 571
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1, v0, p3}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 572
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    return-void
.end method

.method public blacklist getCellBroadcastIdRanges()Ljava/util/List;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/telephony/CellBroadcastIdRange;",
            ">;"
        }
    .end annotation

    .line 447
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 448
    iget-object v1, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCbRanges3gpp:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 449
    iget-object p0, p0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mCbRanges3gpp2:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public blacklist setCellBroadcastIdRanges(Ljava/util/List;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/CellBroadcastIdRange;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 458
    sget-boolean v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->DBG:Z

    if-eqz v0, :cond_18

    .line 459
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setCellBroadcastIdRanges with ranges:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    .line 461
    :cond_18
    invoke-static {p1}, Lcom/android/internal/telephony/CellBroadcastConfigTracker;->mergeRangesAsNeeded(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 462
    new-instance v0, Lcom/android/internal/telephony/CellBroadcastConfigTracker$Request;

    invoke-direct {v0, p1, p2}, Lcom/android/internal/telephony/CellBroadcastConfigTracker$Request;-><init>(Ljava/util/List;Ljava/util/function/Consumer;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method
