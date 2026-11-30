.class public final synthetic Lcom/android/server/wifi/RssiMonitor$RssiEventHandler$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;

.field public final synthetic f$1:B


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;B)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;

    iput-byte p2, p0, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler$$ExternalSyntheticLambda0;->f$1:B

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;

    iget-byte p0, p0, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler$$ExternalSyntheticLambda0;->f$1:B

    invoke-static {v0, p0}, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;->$r8$lambda$UTuOdS0tFysXKrDQfaf1ieXxBRc(Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;B)V

    return-void
.end method
