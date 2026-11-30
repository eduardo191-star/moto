.class final enum Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;
.super Ljava/lang/Enum;
.source "MtkCdmaMmiCode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "OPID"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;

.field public static final enum blacklist OP12:Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;


# direct methods
.method private static synthetic blacklist $values()[Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;
    .registers 1

    .line 72
    sget-object v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;->OP12:Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;

    filled-new-array {v0}, [Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 73
    new-instance v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;

    const-string v1, "OP12"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;->OP12:Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;

    .line 72
    invoke-static {}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;->$values()[Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;->$VALUES:[Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;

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

    .line 72
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;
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

    .line 72
    const-class v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;

    return-object v0
.end method

.method public static blacklist values()[Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;
    .registers 1

    .line 72
    sget-object v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;->$VALUES:[Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;

    invoke-virtual {v0}, [Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;

    return-object v0
.end method
