.class Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$AgentDeathMonitor;
.super Ljava/lang/Object;
.source "NetworkAgentInfo.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AgentDeathMonitor"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 2

    .line 716
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$AgentDeathMonitor;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$AgentDeathMonitor;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 1

    .line 719
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$AgentDeathMonitor;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->-$$Nest$mnotifyDisconnected(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method
