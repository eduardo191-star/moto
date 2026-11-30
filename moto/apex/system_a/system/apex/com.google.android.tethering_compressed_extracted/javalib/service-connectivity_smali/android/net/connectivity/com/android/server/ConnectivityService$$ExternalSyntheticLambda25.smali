.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda25;->f$0:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda25;->f$0:Ljava/util/Set;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$vNd7wUcuZiO2Tn29poC81Xq-mB8(Ljava/util/Set;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method
