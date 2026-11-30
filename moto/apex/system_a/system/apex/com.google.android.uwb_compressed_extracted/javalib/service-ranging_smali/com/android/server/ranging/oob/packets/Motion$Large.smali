.class public final Lcom/android/server/ranging/oob/packets/Motion$Large;
.super Lcom/android/server/ranging/oob/packets/Motion;
.source "Motion.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 74
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Motion;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/Motion-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Motion$Large;-><init>()V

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

    .line 83
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Motion.Large(0x"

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
