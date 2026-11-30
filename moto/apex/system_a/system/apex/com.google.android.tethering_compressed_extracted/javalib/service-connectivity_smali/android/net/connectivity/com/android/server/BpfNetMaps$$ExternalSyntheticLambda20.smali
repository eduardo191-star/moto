.class public final synthetic Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;

    check-cast p2, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->$r8$lambda$xRjqA8XLAmQBdHbtEw2Q2_CT5ZU(Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
