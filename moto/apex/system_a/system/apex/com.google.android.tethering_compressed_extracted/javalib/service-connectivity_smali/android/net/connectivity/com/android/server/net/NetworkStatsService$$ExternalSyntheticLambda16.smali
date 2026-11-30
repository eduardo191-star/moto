.class public final synthetic Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda16;->f$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iput p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda16;->f$1:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda16;->f$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda16;->f$1:I

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;

    check-cast p2, Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;

    invoke-static {v0, p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->$r8$lambda$MhMQpjFK4rlqQ0hEAcbjRnoeDww(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;ILandroid/net/connectivity/com/android/net/module/util/Struct$S64;Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;)V

    return-void
.end method
