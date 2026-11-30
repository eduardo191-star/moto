.class public abstract Lcom/android/server/ranging/oob/packets/MessageId;
.super Ljava/lang/Object;
.source "MessageId.java"


# static fields
.field public static final CapabilitiesRequest:Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesRequest;

.field public static final CapabilitiesResponse:Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesResponse;

.field public static final ConfigurationRequest:Lcom/android/server/ranging/oob/packets/MessageId$ConfigurationRequest;

.field public static final ConfigurationResponse:Lcom/android/server/ranging/oob/packets/MessageId$ConfigurationResponse;

.field public static final MotionNotification:Lcom/android/server/ranging/oob/packets/MessageId$MotionNotification;

.field public static final StopRequest:Lcom/android/server/ranging/oob/packets/MessageId$StopRequest;

.field public static final StopResponse:Lcom/android/server/ranging/oob/packets/MessageId$StopResponse;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 33
    new-instance v0, Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesRequest;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesRequest;-><init>(Lcom/android/server/ranging/oob/packets/MessageId-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/MessageId;->CapabilitiesRequest:Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesRequest;

    .line 34
    new-instance v0, Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesResponse;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesResponse;-><init>(Lcom/android/server/ranging/oob/packets/MessageId-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/MessageId;->CapabilitiesResponse:Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesResponse;

    .line 35
    new-instance v0, Lcom/android/server/ranging/oob/packets/MessageId$ConfigurationRequest;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/MessageId$ConfigurationRequest;-><init>(Lcom/android/server/ranging/oob/packets/MessageId-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/MessageId;->ConfigurationRequest:Lcom/android/server/ranging/oob/packets/MessageId$ConfigurationRequest;

    .line 36
    new-instance v0, Lcom/android/server/ranging/oob/packets/MessageId$ConfigurationResponse;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/MessageId$ConfigurationResponse;-><init>(Lcom/android/server/ranging/oob/packets/MessageId-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/MessageId;->ConfigurationResponse:Lcom/android/server/ranging/oob/packets/MessageId$ConfigurationResponse;

    .line 37
    new-instance v0, Lcom/android/server/ranging/oob/packets/MessageId$StopRequest;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/MessageId$StopRequest;-><init>(Lcom/android/server/ranging/oob/packets/MessageId-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/MessageId;->StopRequest:Lcom/android/server/ranging/oob/packets/MessageId$StopRequest;

    .line 38
    new-instance v0, Lcom/android/server/ranging/oob/packets/MessageId$StopResponse;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/MessageId$StopResponse;-><init>(Lcom/android/server/ranging/oob/packets/MessageId-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/MessageId;->StopResponse:Lcom/android/server/ranging/oob/packets/MessageId$StopResponse;

    .line 39
    new-instance v0, Lcom/android/server/ranging/oob/packets/MessageId$MotionNotification;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/MessageId$MotionNotification;-><init>(Lcom/android/server/ranging/oob/packets/MessageId-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/MessageId;->MotionNotification:Lcom/android/server/ranging/oob/packets/MessageId$MotionNotification;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromByte(B)Lcom/android/server/ranging/oob/packets/MessageId;
    .registers 3

    .line 14
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_e

    .line 15
    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->CapabilitiesRequest:Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesRequest;

    return-object p0

    .line 16
    :cond_e
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_1c

    .line 17
    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->CapabilitiesResponse:Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesResponse;

    return-object p0

    .line 18
    :cond_1c
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_2a

    .line 19
    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->ConfigurationRequest:Lcom/android/server/ranging/oob/packets/MessageId$ConfigurationRequest;

    return-object p0

    .line 20
    :cond_2a
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x3

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_38

    .line 21
    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->ConfigurationResponse:Lcom/android/server/ranging/oob/packets/MessageId$ConfigurationResponse;

    return-object p0

    .line 22
    :cond_38
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x6

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_46

    .line 23
    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->StopRequest:Lcom/android/server/ranging/oob/packets/MessageId$StopRequest;

    return-object p0

    .line 24
    :cond_46
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x7

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_54

    .line 25
    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->StopResponse:Lcom/android/server/ranging/oob/packets/MessageId$StopResponse;

    return-object p0

    .line 26
    :cond_54
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/16 v1, 0x8

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_63

    .line 27
    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->MotionNotification:Lcom/android/server/ranging/oob/packets/MessageId$MotionNotification;

    return-object p0

    .line 29
    :cond_63
    new-instance v0, Lcom/android/server/ranging/oob/packets/MessageId$Reserved;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/MessageId$Reserved;-><init>(BLcom/android/server/ranging/oob/packets/MessageId-IA;)V

    return-object v0
.end method


# virtual methods
.method public abstract toByte()B
.end method
