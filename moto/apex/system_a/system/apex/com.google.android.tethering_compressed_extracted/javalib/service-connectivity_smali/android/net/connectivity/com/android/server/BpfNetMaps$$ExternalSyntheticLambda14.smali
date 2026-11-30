.class public final synthetic Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda14;->f$0:Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda14;->f$0:Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    check-cast p2, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->$r8$lambda$FydEO9BREcfEwM6Zd_uJfKFstf8(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;)V

    return-void
.end method
