.class public final Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$MakeBeforeBreak;
.super Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;
.source "TechnologyTransitioning.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/TechnologyTransitioning-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$MakeBeforeBreak;-><init>()V

    return-void
.end method


# virtual methods
.method public toByte()B
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 60
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "TechnologyTransitioning.MakeBeforeBreak(0x"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
