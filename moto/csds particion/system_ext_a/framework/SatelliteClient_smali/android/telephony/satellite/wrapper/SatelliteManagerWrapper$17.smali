.class Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$17;
.super Ljava/lang/Object;
.source "SatelliteManagerWrapper.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->requestSessionStats(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Landroid/telephony/satellite/SatelliteSessionStats;",
        "Landroid/telephony/satellite/SatelliteManager$SatelliteException;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

.field final synthetic val$callback:Landroid/os/OutcomeReceiver;


# direct methods
.method constructor <init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/os/OutcomeReceiver;)V
    .registers 3
    .param p1, "this$0"    # Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1313
    iput-object p1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$17;->this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

    iput-object p2, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$17;->val$callback:Landroid/os/OutcomeReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/telephony/satellite/SatelliteManager$SatelliteException;)V
    .registers 5
    .param p1, "exception"    # Landroid/telephony/satellite/SatelliteManager$SatelliteException;

    .line 1333
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$17;->val$callback:Landroid/os/OutcomeReceiver;

    new-instance v1, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;

    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteManager$SatelliteException;->getErrorCode()I

    move-result v2

    invoke-direct {v1, v2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;-><init>(I)V

    invoke-interface {v0, v1}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    .line 1334
    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 1313
    check-cast p1, Landroid/telephony/satellite/SatelliteManager$SatelliteException;

    invoke-virtual {p0, p1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$17;->onError(Landroid/telephony/satellite/SatelliteManager$SatelliteException;)V

    return-void
.end method

.method public onResult(Landroid/telephony/satellite/SatelliteSessionStats;)V
    .registers 4
    .param p1, "result"    # Landroid/telephony/satellite/SatelliteSessionStats;

    .line 1316
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;

    invoke-direct {v0}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;-><init>()V

    .line 1318
    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteSessionStats;->getCountOfSuccessfulUserMessages()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->setCountOfSuccessfulUserMessages(I)Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;

    move-result-object v0

    .line 1320
    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteSessionStats;->getCountOfUnsuccessfulUserMessages()I

    move-result v1

    .line 1319
    invoke-virtual {v0, v1}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->setCountOfUnsuccessfulUserMessages(I)Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;

    move-result-object v0

    .line 1322
    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteSessionStats;->getCountOfTimedOutUserMessagesWaitingForConnection()I

    move-result v1

    .line 1321
    invoke-virtual {v0, v1}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->setCountOfTimedOutUserMessagesWaitingForConnection(I)Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;

    move-result-object v0

    .line 1324
    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteSessionStats;->getCountOfTimedOutUserMessagesWaitingForAck()I

    move-result v1

    .line 1323
    invoke-virtual {v0, v1}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->setCountOfTimedOutUserMessagesWaitingForAck(I)Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;

    move-result-object v0

    .line 1326
    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteSessionStats;->getCountOfUserMessagesInQueueToBeSent()I

    move-result v1

    .line 1325
    invoke-virtual {v0, v1}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->setCountOfUserMessagesInQueueToBeSent(I)Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;

    move-result-object v0

    .line 1327
    invoke-virtual {v0}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->build()Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;

    move-result-object v0

    .line 1328
    .local v0, "statsWrapper":Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$17;->val$callback:Landroid/os/OutcomeReceiver;

    invoke-interface {v1, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    .line 1329
    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 1313
    check-cast p1, Landroid/telephony/satellite/SatelliteSessionStats;

    invoke-virtual {p0, p1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$17;->onResult(Landroid/telephony/satellite/SatelliteSessionStats;)V

    return-void
.end method
