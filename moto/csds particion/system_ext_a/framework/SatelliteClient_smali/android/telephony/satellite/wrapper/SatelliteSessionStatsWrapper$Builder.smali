.class public final Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;
.super Ljava/lang/Object;
.source "SatelliteSessionStatsWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mCountOfSuccessfulUserMessages:I

.field private mCountOfTimedOutUserMessagesWaitingForAck:I

.field private mCountOfTimedOutUserMessagesWaitingForConnection:I

.field private mCountOfUnsuccessfulUserMessages:I

.field private mCountOfUserMessagesInQueueToBeSent:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmCountOfSuccessfulUserMessages(Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;)I
    .registers 1

    iget p0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->mCountOfSuccessfulUserMessages:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCountOfTimedOutUserMessagesWaitingForAck(Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;)I
    .registers 1

    iget p0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->mCountOfTimedOutUserMessagesWaitingForAck:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCountOfTimedOutUserMessagesWaitingForConnection(Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;)I
    .registers 1

    iget p0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCountOfUnsuccessfulUserMessages(Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;)I
    .registers 1

    iget p0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->mCountOfUnsuccessfulUserMessages:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCountOfUserMessagesInQueueToBeSent(Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;)I
    .registers 1

    iget p0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->mCountOfUserMessagesInQueueToBeSent:I

    return p0
.end method

.method public constructor <init>()V
    .registers 1

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;
    .registers 2

    .line 217
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;

    invoke-direct {v0, p0}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;-><init>(Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;)V

    return-object v0
.end method

.method public setCountOfSuccessfulUserMessages(I)Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;
    .registers 2
    .param p1, "count"    # I

    .line 170
    iput p1, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->mCountOfSuccessfulUserMessages:I

    .line 171
    return-object p0
.end method

.method public setCountOfTimedOutUserMessagesWaitingForAck(I)Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;
    .registers 2
    .param p1, "count"    # I

    .line 200
    iput p1, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->mCountOfTimedOutUserMessagesWaitingForAck:I

    .line 201
    return-object p0
.end method

.method public setCountOfTimedOutUserMessagesWaitingForConnection(I)Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;
    .registers 2
    .param p1, "count"    # I

    .line 190
    iput p1, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    .line 191
    return-object p0
.end method

.method public setCountOfUnsuccessfulUserMessages(I)Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;
    .registers 2
    .param p1, "count"    # I

    .line 180
    iput p1, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->mCountOfUnsuccessfulUserMessages:I

    .line 181
    return-object p0
.end method

.method public setCountOfUserMessagesInQueueToBeSent(I)Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;
    .registers 2
    .param p1, "count"    # I

    .line 210
    iput p1, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->mCountOfUserMessagesInQueueToBeSent:I

    .line 211
    return-object p0
.end method
