.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;

    check-cast p2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->$r8$lambda$FJWO0BJA4xmKAu47FdHjaGZNmvI(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;)V

    return-void
.end method
