.class public final synthetic Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/android/util/IndentingPrintWriter;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda12;->f$0:Landroid/net/connectivity/android/util/IndentingPrintWriter;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda12;->f$0:Landroid/net/connectivity/android/util/IndentingPrintWriter;

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/Struct;

    check-cast p2, Landroid/net/connectivity/com/android/net/module/util/Struct;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->$r8$lambda$nUa2MCKfnojGnDxl3--NzIZ5Jto(Landroid/net/connectivity/android/util/IndentingPrintWriter;Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V

    return-void
.end method
