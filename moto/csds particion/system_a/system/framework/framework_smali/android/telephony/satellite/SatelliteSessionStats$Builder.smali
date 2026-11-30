.class public final Landroid/telephony/satellite/SatelliteSessionStats$Builder;
.super Ljava/lang/Object;
.source "SatelliteSessionStats.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/telephony/satellite/SatelliteSessionStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mCountOfSuccessfulUserMessages:I

.field private blacklist mCountOfTimedOutUserMessagesWaitingForAck:I

.field private blacklist mCountOfTimedOutUserMessagesWaitingForConnection:I

.field private blacklist mCountOfUnsuccessfulUserMessages:I

.field private blacklist mCountOfUserMessagesInQueueToBeSent:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCountOfSuccessfulUserMessages(Landroid/telephony/satellite/SatelliteSessionStats$Builder;)I
    .registers 1

    iget p0, p0, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->mCountOfSuccessfulUserMessages:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCountOfTimedOutUserMessagesWaitingForAck(Landroid/telephony/satellite/SatelliteSessionStats$Builder;)I
    .registers 1

    iget p0, p0, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->mCountOfTimedOutUserMessagesWaitingForAck:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCountOfTimedOutUserMessagesWaitingForConnection(Landroid/telephony/satellite/SatelliteSessionStats$Builder;)I
    .registers 1

    iget p0, p0, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCountOfUnsuccessfulUserMessages(Landroid/telephony/satellite/SatelliteSessionStats$Builder;)I
    .registers 1

    iget p0, p0, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->mCountOfUnsuccessfulUserMessages:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCountOfUserMessagesInQueueToBeSent(Landroid/telephony/satellite/SatelliteSessionStats$Builder;)I
    .registers 1

    iget p0, p0, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->mCountOfUserMessagesInQueueToBeSent:I

    return p0
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/telephony/satellite/SatelliteSessionStats;
    .registers 2

    .line 221
    new-instance v0, Landroid/telephony/satellite/SatelliteSessionStats;

    invoke-direct {v0, p0}, Landroid/telephony/satellite/SatelliteSessionStats;-><init>(Landroid/telephony/satellite/SatelliteSessionStats$Builder;)V

    return-object v0
.end method

.method public blacklist setCountOfSuccessfulUserMessages(I)Landroid/telephony/satellite/SatelliteSessionStats$Builder;
    .registers 2
    .param p1, "count"    # I

    .line 174
    iput p1, p0, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->mCountOfSuccessfulUserMessages:I

    .line 175
    return-object p0
.end method

.method public blacklist setCountOfTimedOutUserMessagesWaitingForAck(I)Landroid/telephony/satellite/SatelliteSessionStats$Builder;
    .registers 2
    .param p1, "count"    # I

    .line 204
    iput p1, p0, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->mCountOfTimedOutUserMessagesWaitingForAck:I

    .line 205
    return-object p0
.end method

.method public blacklist setCountOfTimedOutUserMessagesWaitingForConnection(I)Landroid/telephony/satellite/SatelliteSessionStats$Builder;
    .registers 2
    .param p1, "count"    # I

    .line 194
    iput p1, p0, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    .line 195
    return-object p0
.end method

.method public blacklist setCountOfUnsuccessfulUserMessages(I)Landroid/telephony/satellite/SatelliteSessionStats$Builder;
    .registers 2
    .param p1, "count"    # I

    .line 184
    iput p1, p0, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->mCountOfUnsuccessfulUserMessages:I

    .line 185
    return-object p0
.end method

.method public blacklist setCountOfUserMessagesInQueueToBeSent(I)Landroid/telephony/satellite/SatelliteSessionStats$Builder;
    .registers 2
    .param p1, "count"    # I

    .line 214
    iput p1, p0, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->mCountOfUserMessagesInQueueToBeSent:I

    .line 215
    return-object p0
.end method
