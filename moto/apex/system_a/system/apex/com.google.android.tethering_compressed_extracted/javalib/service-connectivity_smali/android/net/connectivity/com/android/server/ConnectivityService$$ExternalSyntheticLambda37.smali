.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda37;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

.field public final synthetic f$1:Ljava/util/Set;

.field public final synthetic f$2:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/Set;Ljava/util/Set;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda37;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda37;->f$1:Ljava/util/Set;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda37;->f$2:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda37;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda37;->f$1:Ljava/util/Set;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda37;->f$2:Ljava/util/Set;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {v0, v1, p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$VYtZfuaT8fQ0tyyBHESFukZKzpE(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/Set;Ljava/util/Set;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method
