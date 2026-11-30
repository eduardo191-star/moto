.class public final synthetic Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/app/StatsManager$StatsPullAtomCallback;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/BpfNetMaps;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/BpfNetMaps;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda12;->f$0:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    return-void
.end method


# virtual methods
.method public final onPullAtom(ILjava/util/List;)I
    .registers 3

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda12;->f$0:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->pullBpfMapInfoAtom(ILjava/util/List;)I

    move-result p0

    return p0
.end method
