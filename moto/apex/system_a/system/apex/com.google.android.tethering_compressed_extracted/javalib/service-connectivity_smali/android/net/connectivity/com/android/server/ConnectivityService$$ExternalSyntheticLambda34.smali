.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda34;->f$0:I

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda34;->f$0:I

    check-cast p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$c4XIB7_FBznroT6xcvSy6yo94fA(ILandroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)Z

    move-result p0

    return p0
.end method
