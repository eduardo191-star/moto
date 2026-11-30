.class public Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;
.super Ljava/lang/Object;
.source "SatelliteSessionStatsWrapper.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mCountOfSuccessfulUserMessages:I

.field private mCountOfTimedOutUserMessagesWaitingForAck:I

.field private mCountOfTimedOutUserMessagesWaitingForConnection:I

.field private mCountOfUnsuccessfulUserMessages:I

.field private mCountOfUserMessagesInQueueToBeSent:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 65
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$1;

    invoke-direct {v0}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$1;-><init>()V

    sput-object v0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 2
    .param p1, "in"    # Landroid/os/Parcel;

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    invoke-direct {p0, p1}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->readFromParcel(Landroid/os/Parcel;)V

    .line 48
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    invoke-static {p1}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->-$$Nest$fgetmCountOfSuccessfulUserMessages(Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;)I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfSuccessfulUserMessages:I

    .line 38
    invoke-static {p1}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->-$$Nest$fgetmCountOfUnsuccessfulUserMessages(Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;)I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUnsuccessfulUserMessages:I

    .line 39
    invoke-static {p1}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->-$$Nest$fgetmCountOfTimedOutUserMessagesWaitingForConnection(Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;)I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    .line 41
    invoke-static {p1}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->-$$Nest$fgetmCountOfTimedOutUserMessagesWaitingForAck(Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;)I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForAck:I

    .line 43
    invoke-static {p1}, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;->-$$Nest$fgetmCountOfUserMessagesInQueueToBeSent(Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper$Builder;)I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUserMessagesInQueueToBeSent:I

    .line 44
    return-void
.end method

.method private readFromParcel(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 147
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfSuccessfulUserMessages:I

    .line 148
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUnsuccessfulUserMessages:I

    .line 149
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    .line 150
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForAck:I

    .line 151
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUserMessagesInQueueToBeSent:I

    .line 152
    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 52
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 105
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 106
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_36

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_36

    .line 107
    :cond_12
    move-object v2, p1

    check-cast v2, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;

    .line 108
    .local v2, "that":Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;
    iget v3, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfSuccessfulUserMessages:I

    iget v4, v2, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfSuccessfulUserMessages:I

    if-ne v3, v4, :cond_34

    iget v3, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUnsuccessfulUserMessages:I

    iget v4, v2, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUnsuccessfulUserMessages:I

    if-ne v3, v4, :cond_34

    iget v3, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    iget v4, v2, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    if-ne v3, v4, :cond_34

    iget v3, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForAck:I

    iget v4, v2, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForAck:I

    if-ne v3, v4, :cond_34

    iget v3, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUserMessagesInQueueToBeSent:I

    iget v4, v2, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUserMessagesInQueueToBeSent:I

    if-ne v3, v4, :cond_34

    goto :goto_35

    :cond_34
    move v0, v1

    :goto_35
    return v0

    .line 106
    .end local v2    # "that":Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;
    :cond_36
    :goto_36
    return v1
.end method

.method public getCountOfSuccessfulUserMessages()I
    .registers 2

    .line 127
    iget v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfSuccessfulUserMessages:I

    return v0
.end method

.method public getCountOfTimedOutUserMessagesWaitingForAck()I
    .registers 2

    .line 139
    iget v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForAck:I

    return v0
.end method

.method public getCountOfTimedOutUserMessagesWaitingForConnection()I
    .registers 2

    .line 135
    iget v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    return v0
.end method

.method public getCountOfUnsuccessfulUserMessages()I
    .registers 2

    .line 131
    iget v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUnsuccessfulUserMessages:I

    return v0
.end method

.method public getCountOfUserMessagesInQueueToBeSent()I
    .registers 2

    .line 143
    iget v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUserMessagesInQueueToBeSent:I

    return v0
.end method

.method public hashCode()I
    .registers 6

    .line 120
    iget v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfSuccessfulUserMessages:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUnsuccessfulUserMessages:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    .line 121
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForAck:I

    .line 122
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUserMessagesInQueueToBeSent:I

    .line 123
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    .line 120
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 82
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "countOfSuccessfulUserMessages:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    iget v1, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfSuccessfulUserMessages:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 84
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    const-string v2, "countOfUnsuccessfulUserMessages:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    iget v2, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUnsuccessfulUserMessages:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 88
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    const-string v2, "countOfTimedOutUserMessagesWaitingForConnection:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    iget v2, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 92
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    const-string v2, "countOfTimedOutUserMessagesWaitingForAck:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    iget v2, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForAck:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 96
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    const-string v1, "countOfUserMessagesInQueueToBeSent:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    iget v1, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUserMessagesInQueueToBeSent:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 100
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 57
    iget v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfSuccessfulUserMessages:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 58
    iget v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUnsuccessfulUserMessages:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 59
    iget v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForConnection:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 60
    iget v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfTimedOutUserMessagesWaitingForAck:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 61
    iget v0, p0, Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;->mCountOfUserMessagesInQueueToBeSent:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 62
    return-void
.end method
