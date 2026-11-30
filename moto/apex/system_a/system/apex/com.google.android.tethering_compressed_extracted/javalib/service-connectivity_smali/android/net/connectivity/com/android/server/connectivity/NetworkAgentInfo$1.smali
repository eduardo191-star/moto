.class Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$1;
.super Ljava/lang/Object;
.source "NetworkAgentInfo.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getValidatedScoreable()Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 2

    .line 1399
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCapsNoCopy()Landroid/net/NetworkCapabilities;
    .registers 1

    .line 1405
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    return-object p0
.end method

.method public getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;
    .registers 1

    .line 1401
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->-$$Nest$fgetmScore(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->asValidated()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    return-object p0
.end method
