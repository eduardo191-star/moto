.class public final synthetic Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/BaseRangingSession;

.field public final synthetic f$1:Landroid/ranging/RangingDevice;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/BaseRangingSession;Landroid/ranging/RangingDevice;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/ranging/session/BaseRangingSession;

    iput-object p2, p0, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda3;->f$1:Landroid/ranging/RangingDevice;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/ranging/session/BaseRangingSession;

    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda3;->f$1:Landroid/ranging/RangingDevice;

    check-cast p1, Landroid/ranging/RangingDevice;

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->$r8$lambda$ov7URwF7qr2AgBX4xc7wdAEjt88(Lcom/android/server/ranging/session/BaseRangingSession;Landroid/ranging/RangingDevice;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/session/Peer;

    move-result-object p0

    return-object p0
.end method
