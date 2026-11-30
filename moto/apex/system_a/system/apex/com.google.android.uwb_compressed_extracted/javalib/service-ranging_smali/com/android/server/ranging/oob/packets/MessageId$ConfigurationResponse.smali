.class public final Lcom/android/server/ranging/oob/packets/MessageId$ConfigurationResponse;
.super Lcom/android/server/ranging/oob/packets/MessageId;
.source "MessageId.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 99
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/MessageId;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/MessageId-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/MessageId$ConfigurationResponse;-><init>()V

    return-void
.end method


# virtual methods
.method public toByte()B
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 108
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "MessageId.ConfigurationResponse(0x"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
