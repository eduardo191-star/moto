.class public final enum Lcom/motorola/android/provider/Checkin$Properties$Tag;
.super Ljava/lang/Enum;
.source "Checkin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/provider/Checkin$Properties;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Tag"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/motorola/android/provider/Checkin$Properties$Tag;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/motorola/android/provider/Checkin$Properties$Tag;

.field public static final enum blacklist DESIRED_BUILD:Lcom/motorola/android/provider/Checkin$Properties$Tag;

.field public static final enum blacklist EVENT_LIMIT:Lcom/motorola/android/provider/Checkin$Properties$Tag;

.field public static final enum blacklist EVENT_TAGS:Lcom/motorola/android/provider/Checkin$Properties$Tag;

.field public static final enum blacklist LOG_LEVEL:Lcom/motorola/android/provider/Checkin$Properties$Tag;

.field public static final enum blacklist PRIV_BITFIELD:Lcom/motorola/android/provider/Checkin$Properties$Tag;

.field public static final enum blacklist PROCESS_TAGS:Lcom/motorola/android/provider/Checkin$Properties$Tag;


# direct methods
.method private static synthetic blacklist $values()[Lcom/motorola/android/provider/Checkin$Properties$Tag;
    .registers 6

    .line 207
    sget-object v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;->DESIRED_BUILD:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    sget-object v1, Lcom/motorola/android/provider/Checkin$Properties$Tag;->EVENT_LIMIT:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    sget-object v2, Lcom/motorola/android/provider/Checkin$Properties$Tag;->PROCESS_TAGS:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    sget-object v3, Lcom/motorola/android/provider/Checkin$Properties$Tag;->EVENT_TAGS:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    sget-object v4, Lcom/motorola/android/provider/Checkin$Properties$Tag;->LOG_LEVEL:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    sget-object v5, Lcom/motorola/android/provider/Checkin$Properties$Tag;->PRIV_BITFIELD:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    filled-new-array/range {v0 .. v5}, [Lcom/motorola/android/provider/Checkin$Properties$Tag;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 208
    new-instance v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;

    const-string v1, "DESIRED_BUILD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/motorola/android/provider/Checkin$Properties$Tag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;->DESIRED_BUILD:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    .line 209
    new-instance v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;

    const-string v1, "EVENT_LIMIT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/motorola/android/provider/Checkin$Properties$Tag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;->EVENT_LIMIT:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    .line 210
    new-instance v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;

    const-string v1, "PROCESS_TAGS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/motorola/android/provider/Checkin$Properties$Tag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;->PROCESS_TAGS:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    .line 211
    new-instance v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;

    const-string v1, "EVENT_TAGS"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/motorola/android/provider/Checkin$Properties$Tag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;->EVENT_TAGS:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    .line 212
    new-instance v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;

    const-string v1, "LOG_LEVEL"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/motorola/android/provider/Checkin$Properties$Tag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;->LOG_LEVEL:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    .line 213
    new-instance v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;

    const-string v1, "PRIV_BITFIELD"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/motorola/android/provider/Checkin$Properties$Tag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;->PRIV_BITFIELD:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    .line 207
    invoke-static {}, Lcom/motorola/android/provider/Checkin$Properties$Tag;->$values()[Lcom/motorola/android/provider/Checkin$Properties$Tag;

    move-result-object v0

    sput-object v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;->$VALUES:[Lcom/motorola/android/provider/Checkin$Properties$Tag;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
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

    .line 207
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/motorola/android/provider/Checkin$Properties$Tag;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 207
    const-class v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;

    return-object v0
.end method

.method public static blacklist values()[Lcom/motorola/android/provider/Checkin$Properties$Tag;
    .registers 1

    .line 207
    sget-object v0, Lcom/motorola/android/provider/Checkin$Properties$Tag;->$VALUES:[Lcom/motorola/android/provider/Checkin$Properties$Tag;

    invoke-virtual {v0}, [Lcom/motorola/android/provider/Checkin$Properties$Tag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/motorola/android/provider/Checkin$Properties$Tag;

    return-object v0
.end method
