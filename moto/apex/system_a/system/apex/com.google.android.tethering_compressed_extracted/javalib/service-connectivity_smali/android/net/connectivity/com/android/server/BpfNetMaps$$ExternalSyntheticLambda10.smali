.class public final synthetic Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(JLjava/util/Set;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda10;->f$0:J

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda10;->f$1:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda10;->f$0:J

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda10;->f$1:Ljava/util/Set;

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    check-cast p2, Landroid/net/connectivity/android/net/UidOwnerValue;

    invoke-static {v0, v1, p0, p1, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->$r8$lambda$07HKRswS10DzGV6mk8aFtIUNuFE(JLjava/util/Set;Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/android/net/UidOwnerValue;)V

    return-void
.end method
