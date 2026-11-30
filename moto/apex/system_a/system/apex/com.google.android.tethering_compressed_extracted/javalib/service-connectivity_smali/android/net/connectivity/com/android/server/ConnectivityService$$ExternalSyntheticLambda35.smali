.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Ljava/net/InetAddress;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$j3c9e-Nsht3KFe5GmQ5GUf_hIGU(Ljava/net/InetAddress;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method
