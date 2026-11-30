.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .registers 2

    .line 0
    check-cast p1, Landroid/net/NetworkRequest;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$m9r8z2z1I0ariy1wHs4-2BvLUR0(Landroid/net/NetworkRequest;)I

    move-result p0

    return p0
.end method
