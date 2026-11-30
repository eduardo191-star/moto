.class public final synthetic Lcom/android/server/wifi/util/NetdWrapper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/util/NetdWrapper;

.field public final synthetic f$1:Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/util/NetdWrapper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/util/NetdWrapper;

    iput-object p2, p0, Lcom/android/server/wifi/util/NetdWrapper$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/util/NetdWrapper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/util/NetdWrapper;

    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;

    invoke-static {v0, p0}, Lcom/android/server/wifi/util/NetdWrapper;->$r8$lambda$WwUeYy_IFQxm-mL7u3hN1CIHB0g(Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V

    return-void
.end method
