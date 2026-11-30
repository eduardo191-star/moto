.class public final synthetic Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;

.field public final synthetic f$1:J

.field public final synthetic f$2:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;JLjava/util/Set;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda9;->f$0:Ljava/util/Set;

    iput-wide p2, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda9;->f$1:J

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda9;->f$2:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 9

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda9;->f$0:Ljava/util/Set;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda9;->f$1:J

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda9;->f$2:Ljava/util/Set;

    move-object v4, p1

    check-cast v4, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    move-object v5, p2

    check-cast v5, Landroid/net/connectivity/android/net/UidOwnerValue;

    invoke-static/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->$r8$lambda$wXUOuCDF9zp02FTCbtRbUtgcDkM(Ljava/util/Set;JLjava/util/Set;Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/android/net/UidOwnerValue;)V

    return-void
.end method
