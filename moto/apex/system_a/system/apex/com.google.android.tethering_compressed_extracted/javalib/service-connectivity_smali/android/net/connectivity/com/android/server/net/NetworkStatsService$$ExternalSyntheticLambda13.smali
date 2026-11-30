.class public final synthetic Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda13;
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
    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;

    check-cast p2, Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;

    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->$r8$lambda$EQNC81KVXOI3VRkqzVD7ERcNrk4(Landroid/net/connectivity/com/android/net/module/util/Struct$S64;Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
