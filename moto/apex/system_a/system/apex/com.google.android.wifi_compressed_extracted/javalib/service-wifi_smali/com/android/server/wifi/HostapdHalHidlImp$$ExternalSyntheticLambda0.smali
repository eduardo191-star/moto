.class public final synthetic Lcom/android/server/wifi/HostapdHalHidlImp$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/os/IHwBinder$DeathRecipient;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor <init>(JLjava/util/concurrent/CountDownLatch;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp$$ExternalSyntheticLambda0;->f$0:J

    iput-object p3, p0, Lcom/android/server/wifi/HostapdHalHidlImp$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final serviceDied(J)V
    .registers 5

    .line 0
    iget-wide v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp$$ExternalSyntheticLambda0;->f$0:J

    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/CountDownLatch;

    invoke-static {v0, v1, p0, p1, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->$r8$lambda$kZ1MecAQujDRXd696zMmEDYRzMg(JLjava/util/concurrent/CountDownLatch;J)V

    return-void
.end method
