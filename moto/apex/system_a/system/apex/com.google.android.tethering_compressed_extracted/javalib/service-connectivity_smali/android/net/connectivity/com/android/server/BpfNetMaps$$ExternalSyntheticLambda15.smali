.class public final synthetic Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Predicate;

.field public final synthetic f$1:Landroid/util/SparseIntArray;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Predicate;Landroid/util/SparseIntArray;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda15;->f$0:Ljava/util/function/Predicate;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda15;->f$1:Landroid/util/SparseIntArray;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda15;->f$0:Ljava/util/function/Predicate;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda15;->f$1:Landroid/util/SparseIntArray;

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Ljava/lang/Integer;

    invoke-static {v0, p0, p1, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->$r8$lambda$IYhZxXA-vsVXUn6VTzFJhX30Sec(Ljava/util/function/Predicate;Landroid/util/SparseIntArray;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method
