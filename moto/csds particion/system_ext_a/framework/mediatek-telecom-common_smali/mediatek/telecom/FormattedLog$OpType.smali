.class public final enum Lmediatek/telecom/FormattedLog$OpType;
.super Ljava/lang/Enum;
.source "FormattedLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmediatek/telecom/FormattedLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "OpType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lmediatek/telecom/FormattedLog$OpType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lmediatek/telecom/FormattedLog$OpType;

.field public static final enum blacklist DUMP:Lmediatek/telecom/FormattedLog$OpType;

.field public static final enum blacklist NOTIFY:Lmediatek/telecom/FormattedLog$OpType;

.field public static final enum blacklist OPERATION:Lmediatek/telecom/FormattedLog$OpType;


# direct methods
.method private static synthetic blacklist $values()[Lmediatek/telecom/FormattedLog$OpType;
    .registers 3

    .line 60
    sget-object v0, Lmediatek/telecom/FormattedLog$OpType;->OPERATION:Lmediatek/telecom/FormattedLog$OpType;

    sget-object v1, Lmediatek/telecom/FormattedLog$OpType;->NOTIFY:Lmediatek/telecom/FormattedLog$OpType;

    sget-object v2, Lmediatek/telecom/FormattedLog$OpType;->DUMP:Lmediatek/telecom/FormattedLog$OpType;

    filled-new-array {v0, v1, v2}, [Lmediatek/telecom/FormattedLog$OpType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 61
    new-instance v0, Lmediatek/telecom/FormattedLog$OpType;

    const-string v1, "OPERATION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lmediatek/telecom/FormattedLog$OpType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmediatek/telecom/FormattedLog$OpType;->OPERATION:Lmediatek/telecom/FormattedLog$OpType;

    new-instance v0, Lmediatek/telecom/FormattedLog$OpType;

    const-string v1, "NOTIFY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lmediatek/telecom/FormattedLog$OpType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmediatek/telecom/FormattedLog$OpType;->NOTIFY:Lmediatek/telecom/FormattedLog$OpType;

    new-instance v0, Lmediatek/telecom/FormattedLog$OpType;

    const-string v1, "DUMP"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lmediatek/telecom/FormattedLog$OpType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmediatek/telecom/FormattedLog$OpType;->DUMP:Lmediatek/telecom/FormattedLog$OpType;

    .line 60
    invoke-static {}, Lmediatek/telecom/FormattedLog$OpType;->$values()[Lmediatek/telecom/FormattedLog$OpType;

    move-result-object v0

    sput-object v0, Lmediatek/telecom/FormattedLog$OpType;->$VALUES:[Lmediatek/telecom/FormattedLog$OpType;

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

    .line 60
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lmediatek/telecom/FormattedLog$OpType;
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

    .line 60
    const-class v0, Lmediatek/telecom/FormattedLog$OpType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lmediatek/telecom/FormattedLog$OpType;

    return-object v0
.end method

.method public static blacklist values()[Lmediatek/telecom/FormattedLog$OpType;
    .registers 1

    .line 60
    sget-object v0, Lmediatek/telecom/FormattedLog$OpType;->$VALUES:[Lmediatek/telecom/FormattedLog$OpType;

    invoke-virtual {v0}, [Lmediatek/telecom/FormattedLog$OpType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lmediatek/telecom/FormattedLog$OpType;

    return-object v0
.end method
