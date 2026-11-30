.class public Landroid/telephony/satellite/SatelliteSessionStats;
.super Ljava/lang/Object;
.source "SatelliteSessionStats.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/telephony/satellite/SatelliteSessionStats$Builder;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/telephony/satellite/SatelliteSessionStats;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mCountOfSuccessfulUserMessages:I

.field private blacklist mCountOfTimedOutUserMessagesWaitingForAck:I

.field private blacklist mCountOfTimedOutUserMessagesWaitingForConnection:I

.field private blacklist mCountOfUnsuccessfulUserMessages:I

.field private blacklist mCountOfUserMessagesInQueueToBeSent:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 69
    new-instance v0, Landroid/telephony/satellite/SatelliteSessionStats$1;

    invoke-direct {v0}, Landroid/telephony/satellite/SatelliteSessionStats$1;-><init>()V

    sput-object v0, Landroid/telephony/satellite/SatelliteSessionStats;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 2
    .param p1, "in"    # Landroid/os/Parcel;

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    invoke-direct {p0, p1}, Landroid/telephony/satellite/SatelliteSessionStats;->readFromParcel(Landroid/os/Parcel;)V

    .line 52
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/telephony/satellite/SatelliteSessionStats-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/telephony/satellite/SatelliteSessionStats;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/telephony/satellite/SatelliteSessionStats$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/telephony/satellite/SatelliteSessionStats$Builder;

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-static {p1}, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->-$$Nest$fgetmCountOfSuccessfulUserMessages(Landroid/telephony/satellite/SatelliteSessionStats$Builder;)I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfSuccessfulUserMessages:I

    .line 42
    invoke-static {p1}, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->-$$Nest$fgetmCountOfUnsuccessfulUserMessages(Landroid/telephony/satellite/SatelliteSessionStats$Builder;)I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUnsuccessfulUserMessages:I

    .line 43
    invoke-static {p1}, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->-$$Nest$fgetmCountOfTimedOutUserMessagesWaitingForConnection(Landroid/telephony/satellite/SatelliteSessionStats$Builder;)I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    .line 45
    invoke-static {p1}, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->-$$Nest$fgetmCountOfTimedOutUserMessagesWaitingForAck(Landroid/telephony/satellite/SatelliteSessionStats$Builder;)I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForAck:I

    .line 47
    invoke-static {p1}, Landroid/telephony/satellite/SatelliteSessionStats$Builder;->-$$Nest$fgetmCountOfUserMessagesInQueueToBeSent(Landroid/telephony/satellite/SatelliteSessionStats$Builder;)I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUserMessagesInQueueToBeSent:I

    .line 48
    return-void
.end method

.method private blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 151
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfSuccessfulUserMessages:I

    .line 152
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUnsuccessfulUserMessages:I

    .line 153
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    .line 154
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForAck:I

    .line 155
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUserMessagesInQueueToBeSent:I

    .line 156
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 56
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 109
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 110
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_36

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_36

    .line 111
    :cond_12
    move-object v2, p1

    check-cast v2, Landroid/telephony/satellite/SatelliteSessionStats;

    .line 112
    .local v2, "that":Landroid/telephony/satellite/SatelliteSessionStats;
    iget v3, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfSuccessfulUserMessages:I

    iget v4, v2, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfSuccessfulUserMessages:I

    if-ne v3, v4, :cond_34

    iget v3, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUnsuccessfulUserMessages:I

    iget v4, v2, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUnsuccessfulUserMessages:I

    if-ne v3, v4, :cond_34

    iget v3, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    iget v4, v2, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    if-ne v3, v4, :cond_34

    iget v3, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForAck:I

    iget v4, v2, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForAck:I

    if-ne v3, v4, :cond_34

    iget v3, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUserMessagesInQueueToBeSent:I

    iget v4, v2, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUserMessagesInQueueToBeSent:I

    if-ne v3, v4, :cond_34

    goto :goto_35

    :cond_34
    move v0, v1

    :goto_35
    return v0

    .line 110
    .end local v2    # "that":Landroid/telephony/satellite/SatelliteSessionStats;
    :cond_36
    :goto_36
    return v1
.end method

.method public blacklist getCountOfSuccessfulUserMessages()I
    .registers 2

    .line 131
    iget v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfSuccessfulUserMessages:I

    return v0
.end method

.method public blacklist getCountOfTimedOutUserMessagesWaitingForAck()I
    .registers 2

    .line 143
    iget v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForAck:I

    return v0
.end method

.method public blacklist getCountOfTimedOutUserMessagesWaitingForConnection()I
    .registers 2

    .line 139
    iget v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    return v0
.end method

.method public blacklist getCountOfUnsuccessfulUserMessages()I
    .registers 2

    .line 135
    iget v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUnsuccessfulUserMessages:I

    return v0
.end method

.method public blacklist getCountOfUserMessagesInQueueToBeSent()I
    .registers 2

    .line 147
    iget v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUserMessagesInQueueToBeSent:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 6

    .line 124
    iget v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfSuccessfulUserMessages:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUnsuccessfulUserMessages:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    .line 125
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForAck:I

    .line 126
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUserMessagesInQueueToBeSent:I

    .line 127
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    .line 124
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 86
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "countOfSuccessfulUserMessages:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    iget v1, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfSuccessfulUserMessages:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 88
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    const-string v2, "countOfUnsuccessfulUserMessages:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    iget v2, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUnsuccessfulUserMessages:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 92
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    const-string v2, "countOfTimedOutUserMessagesWaitingForConnection:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    iget v2, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 96
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    const-string v2, "countOfTimedOutUserMessagesWaitingForAck:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    iget v2, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForAck:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 100
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    const-string v1, "countOfUserMessagesInQueueToBeSent:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    iget v1, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUserMessagesInQueueToBeSent:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 104
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 61
    iget v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfSuccessfulUserMessages:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 62
    iget v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUnsuccessfulUserMessages:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 63
    iget v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 64
    iget v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfTimedOutUserMessagesWaitingForAck:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 65
    iget v0, p0, Landroid/telephony/satellite/SatelliteSessionStats;->mCountOfUserMessagesInQueueToBeSent:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 66
    return-void
.end method
