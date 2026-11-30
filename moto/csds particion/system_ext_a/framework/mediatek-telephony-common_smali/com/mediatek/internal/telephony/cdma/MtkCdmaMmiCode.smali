.class public Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode;
.super Lcom/android/internal/telephony/cdma/CdmaMmiCode;
.source "MtkCdmaMmiCode.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;
    }
.end annotation


# static fields
.field static final blacklist LOG_TAG:Ljava/lang/String; = "MtkCdmaMmiCode"

.field private static final blacklist sOPMAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;",
            "Ljava/util/List;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 65
    new-instance v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$1;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$1;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode;->sOPMAP:Ljava/util/Map;

    return-void
.end method

.method protected constructor blacklist <init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/uicc/UiccCardApplication;)V
    .registers 3
    .param p1, "phone"    # Lcom/android/internal/telephony/GsmCdmaPhone;
    .param p2, "app"    # Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 77
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/cdma/CdmaMmiCode;-><init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/uicc/UiccCardApplication;)V

    .line 78
    return-void
.end method

.method public static blacklist getDisableAllCallForwardingOptionsPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "mccMnc"    # Ljava/lang/String;

    .line 81
    const-string v0, "*730"

    .line 82
    .local v0, "prefix":Ljava/lang/String;
    sget-object v1, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;->OP12:Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;

    invoke-static {v1, p0}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode;->isOp(Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 83
    const-string v1, "MtkCdmaMmiCode"

    const-string v2, "MtkCdmaMmiCode, Vzw cancel all"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    const-string v0, "*73"

    .line 87
    :cond_13
    return-object v0
.end method

.method private static blacklist isOp(Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;Ljava/lang/String;)Z
    .registers 4
    .param p0, "id"    # Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode$OPID;
    .param p1, "mccMnc"    # Ljava/lang/String;

    .line 91
    const/4 v0, 0x0

    .line 92
    .local v0, "r":Z
    sget-object v1, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode;->sOPMAP:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 93
    const/4 v0, 0x1

    .line 96
    :cond_10
    return v0
.end method
