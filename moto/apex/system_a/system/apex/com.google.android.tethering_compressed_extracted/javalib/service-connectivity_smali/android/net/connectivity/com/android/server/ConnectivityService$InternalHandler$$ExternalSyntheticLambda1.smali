.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/net/Network;


# direct methods
.method public synthetic constructor <init>(Landroid/net/Network;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler$$ExternalSyntheticLambda1;->f$0:Landroid/net/Network;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler$$ExternalSyntheticLambda1;->f$0:Landroid/net/Network;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->$r8$lambda$vZrheFHA2LwFAnkADHlVwz2uoEk(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result p0

    return p0
.end method
