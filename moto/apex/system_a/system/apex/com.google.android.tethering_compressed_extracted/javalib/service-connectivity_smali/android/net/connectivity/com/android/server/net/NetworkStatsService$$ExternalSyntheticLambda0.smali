.class public final synthetic Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/server/net/NetworkStatsService$ThrowingConsumer;


# instance fields
.field public final synthetic f$0:Landroid/net/NetworkStats;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/net/NetworkStats;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda0;->f$0:Landroid/net/NetworkStats;

    iput p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda0;->f$0:Landroid/net/NetworkStats;

    iget p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda0;->f$1:I

    check-cast p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->$r8$lambda$74h_Rc4AynyB2SlNzaykb0s0tI8(Landroid/net/NetworkStats;ILandroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;)V

    return-void
.end method
