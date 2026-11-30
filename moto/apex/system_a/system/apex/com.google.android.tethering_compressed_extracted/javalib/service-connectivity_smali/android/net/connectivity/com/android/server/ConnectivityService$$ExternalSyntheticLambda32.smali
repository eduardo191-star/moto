.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;J)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda32;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iput-wide p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda32;->f$1:J

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda32;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda32;->f$1:J

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {v0, v1, v2, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$fWFFEE8-jMvhRWjryQWGm4JieSM(Landroid/net/connectivity/com/android/server/ConnectivityService;JLandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method
