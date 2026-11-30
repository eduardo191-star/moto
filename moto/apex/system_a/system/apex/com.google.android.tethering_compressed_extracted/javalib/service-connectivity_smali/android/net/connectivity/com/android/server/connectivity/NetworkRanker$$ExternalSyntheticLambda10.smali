.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/net/NetworkRequest;


# direct methods
.method public synthetic constructor <init>(Landroid/net/NetworkRequest;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda10;->f$0:Landroid/net/NetworkRequest;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda10;->f$0:Landroid/net/NetworkRequest;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->$r8$lambda$AQ8haFFjrKv9Qs8tvNOJ0eKV8uM(Landroid/net/NetworkRequest;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result p0

    return p0
.end method
