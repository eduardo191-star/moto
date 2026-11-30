.class public final synthetic Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$$ExternalSyntheticLambda1;->f$0:I

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$$ExternalSyntheticLambda1;->f$0:I

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->$r8$lambda$MGGn_uzzx_uylMkIoRdzDyl6Teg(ILandroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;)Z

    move-result p0

    return p0
.end method
