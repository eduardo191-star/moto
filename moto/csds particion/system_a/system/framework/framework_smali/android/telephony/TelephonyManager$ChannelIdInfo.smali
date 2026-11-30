.class final enum Landroid/telephony/TelephonyManager$ChannelIdInfo;
.super Ljava/lang/Enum;
.source "TelephonyManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/telephony/TelephonyManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "ChannelIdInfo"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/telephony/TelephonyManager$ChannelIdInfo;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Landroid/telephony/TelephonyManager$ChannelIdInfo;

.field public static final enum blacklist TimBr:Landroid/telephony/TelephonyManager$ChannelIdInfo;


# instance fields
.field public final blacklist channelId:Ljava/lang/String;

.field public final blacklist mccmncs:[Ljava/lang/String;

.field public final blacklist redirectUrl:Ljava/lang/String;


# direct methods
.method private static synthetic blacklist $values()[Landroid/telephony/TelephonyManager$ChannelIdInfo;
    .registers 1

    .line 19511
    sget-object v0, Landroid/telephony/TelephonyManager$ChannelIdInfo;->TimBr:Landroid/telephony/TelephonyManager$ChannelIdInfo;

    filled-new-array {v0}, [Landroid/telephony/TelephonyManager$ChannelIdInfo;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 7

    .line 19512
    new-instance v6, Landroid/telephony/TelephonyManager$ChannelIdInfo;

    const-string v0, "72403"

    const-string v1, "72404"

    const-string v2, "72402"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v1, "TimBr"

    const/4 v2, 0x0

    const-string/jumbo v3, "timbr"

    const-string/jumbo v4, "http://wcad.tim.com.br/"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Landroid/telephony/TelephonyManager$ChannelIdInfo;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    sput-object v6, Landroid/telephony/TelephonyManager$ChannelIdInfo;->TimBr:Landroid/telephony/TelephonyManager$ChannelIdInfo;

    .line 19511
    invoke-static {}, Landroid/telephony/TelephonyManager$ChannelIdInfo;->$values()[Landroid/telephony/TelephonyManager$ChannelIdInfo;

    move-result-object v0

    sput-object v0, Landroid/telephony/TelephonyManager$ChannelIdInfo;->$VALUES:[Landroid/telephony/TelephonyManager$ChannelIdInfo;

    return-void
.end method

.method private varargs constructor blacklist <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 6
    .param p3, "channelId"    # Ljava/lang/String;
    .param p4, "redirectUrl"    # Ljava/lang/String;
    .param p5, "mccmncs"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x10,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 19519
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 19520
    iput-object p3, p0, Landroid/telephony/TelephonyManager$ChannelIdInfo;->channelId:Ljava/lang/String;

    .line 19521
    iput-object p4, p0, Landroid/telephony/TelephonyManager$ChannelIdInfo;->redirectUrl:Ljava/lang/String;

    .line 19522
    iput-object p5, p0, Landroid/telephony/TelephonyManager$ChannelIdInfo;->mccmncs:[Ljava/lang/String;

    .line 19523
    return-void
.end method

.method public static blacklist getFromCarrier()Landroid/telephony/TelephonyManager$ChannelIdInfo;
    .registers 6

    .line 19540
    invoke-static {}, Landroid/telephony/TelephonyManager;->-$$Nest$smgetCarrier()Ljava/lang/String;

    move-result-object v0

    .line 19541
    .local v0, "carrierFromProperty":Ljava/lang/String;
    invoke-static {}, Landroid/telephony/TelephonyManager$ChannelIdInfo;->values()[Landroid/telephony/TelephonyManager$ChannelIdInfo;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v2, :cond_1a

    aget-object v4, v1, v3

    .line 19542
    .local v4, "cii":Landroid/telephony/TelephonyManager$ChannelIdInfo;
    iget-object v5, v4, Landroid/telephony/TelephonyManager$ChannelIdInfo;->channelId:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17

    return-object v4

    .line 19541
    .end local v4    # "cii":Landroid/telephony/TelephonyManager$ChannelIdInfo;
    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 19544
    :cond_1a
    const/4 v1, 0x0

    return-object v1
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Landroid/telephony/TelephonyManager$ChannelIdInfo;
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

    .line 19511
    const-class v0, Landroid/telephony/TelephonyManager$ChannelIdInfo;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager$ChannelIdInfo;

    return-object v0
.end method

.method public static blacklist values()[Landroid/telephony/TelephonyManager$ChannelIdInfo;
    .registers 1

    .line 19511
    sget-object v0, Landroid/telephony/TelephonyManager$ChannelIdInfo;->$VALUES:[Landroid/telephony/TelephonyManager$ChannelIdInfo;

    invoke-virtual {v0}, [Landroid/telephony/TelephonyManager$ChannelIdInfo;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/telephony/TelephonyManager$ChannelIdInfo;

    return-object v0
.end method


# virtual methods
.method public blacklist isExpectedMccmnc(Landroid/content/Context;I)Z
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "subId"    # I

    .line 19527
    invoke-static {p1}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 19528
    invoke-virtual {v0, p2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 19529
    .local v0, "telephonyManager":Landroid/telephony/TelephonyManager;
    invoke-virtual {v0, p2}, Landroid/telephony/TelephonyManager;->getSimOperatorNumericForPhone(I)Ljava/lang/String;

    move-result-object v1

    .line 19530
    .local v1, "curMccmnc":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MCCMNC from getSimOperatorNumericForPhone: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TelephonyManager"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 19531
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2c

    return v3

    .line 19533
    :cond_2c
    iget-object v2, p0, Landroid/telephony/TelephonyManager$ChannelIdInfo;->mccmncs:[Ljava/lang/String;

    array-length v4, v2

    move v5, v3

    :goto_30
    if-ge v5, v4, :cond_3f

    aget-object v6, v2, v5

    .line 19534
    .local v6, "mccmnc":Ljava/lang/String;
    invoke-virtual {v6, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3c

    const/4 v2, 0x1

    return v2

    .line 19533
    .end local v6    # "mccmnc":Ljava/lang/String;
    :cond_3c
    add-int/lit8 v5, v5, 0x1

    goto :goto_30

    .line 19536
    :cond_3f
    return v3
.end method
