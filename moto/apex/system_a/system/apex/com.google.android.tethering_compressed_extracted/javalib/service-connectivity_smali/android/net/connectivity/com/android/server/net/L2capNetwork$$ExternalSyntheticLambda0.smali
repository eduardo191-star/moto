.class public final synthetic Landroid/net/connectivity/com/android/server/net/L2capNetwork$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder$ICallback;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/net/L2capNetwork;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/net/L2capNetwork;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/net/L2capNetwork;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$$ExternalSyntheticLambda0;->f$1:Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;

    return-void
.end method


# virtual methods
.method public final onError()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/net/L2capNetwork;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$$ExternalSyntheticLambda0;->f$1:Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->$r8$lambda$eKzJiLVcM02iVRB-oaTWvPBgtC8(Landroid/net/connectivity/com/android/server/net/L2capNetwork;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)V

    return-void
.end method
