.class Lcom/android/server/ranging/session/Peer$TechnologyInfo;
.super Ljava/lang/Object;
.source "Peer.java"


# instance fields
.field private final mDisconnectEvent:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

.field private mLastData:Landroid/ranging/RangingData;

.field private final mStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDisconnectEvent(Lcom/android/server/ranging/session/Peer$TechnologyInfo;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/Peer$TechnologyInfo;->mDisconnectEvent:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastData(Lcom/android/server/ranging/session/Peer$TechnologyInfo;)Landroid/ranging/RangingData;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/Peer$TechnologyInfo;->mLastData:Landroid/ranging/RangingData;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStreakCounter(Lcom/android/server/ranging/session/Peer$TechnologyInfo;)Lcom/android/server/ranging/heuristic/StreakCounter;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/Peer$TechnologyInfo;->mStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmLastData(Lcom/android/server/ranging/session/Peer$TechnologyInfo;Landroid/ranging/RangingData;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/ranging/session/Peer$TechnologyInfo;->mLastData:Landroid/ranging/RangingData;

    return-void
.end method

.method constructor <init>(Lcom/android/server/ranging/heuristic/StreakCounter;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 4

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lcom/android/server/ranging/session/Peer$TechnologyInfo;->mLastData:Landroid/ranging/RangingData;

    .line 66
    iput-object p1, p0, Lcom/android/server/ranging/session/Peer$TechnologyInfo;->mStreakCounter:Lcom/android/server/ranging/heuristic/StreakCounter;

    .line 67
    iput-object p2, p0, Lcom/android/server/ranging/session/Peer$TechnologyInfo;->mDisconnectEvent:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    return-void
.end method
