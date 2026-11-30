.class public final enum Lcom/mediatek/cta/CtaManager$KeywordType;
.super Ljava/lang/Enum;
.source "CtaManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/cta/CtaManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "KeywordType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mediatek/cta/CtaManager$KeywordType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist AUDIOS:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist BROWSER:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist CALENDAR:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist CALLLOG:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist CAMERA:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist CONTACTS:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist DATATRANSTER:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist LOCALACCOUNT:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist LOCATION:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist MICROPHONE:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist MMS:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist NETWORKCONNECT:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist PHONE:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist PICTURES:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist SCREENSHOTS:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist SMS:Lcom/mediatek/cta/CtaManager$KeywordType;

.field public static final enum blacklist VIDEOS:Lcom/mediatek/cta/CtaManager$KeywordType;


# direct methods
.method private static synthetic blacklist $values()[Lcom/mediatek/cta/CtaManager$KeywordType;
    .registers 17

    .line 579
    sget-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->MICROPHONE:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v1, Lcom/mediatek/cta/CtaManager$KeywordType;->SCREENSHOTS:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v2, Lcom/mediatek/cta/CtaManager$KeywordType;->CAMERA:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v3, Lcom/mediatek/cta/CtaManager$KeywordType;->SMS:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v4, Lcom/mediatek/cta/CtaManager$KeywordType;->MMS:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v5, Lcom/mediatek/cta/CtaManager$KeywordType;->LOCATION:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v6, Lcom/mediatek/cta/CtaManager$KeywordType;->LOCALACCOUNT:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v7, Lcom/mediatek/cta/CtaManager$KeywordType;->CONTACTS:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v8, Lcom/mediatek/cta/CtaManager$KeywordType;->CALLLOG:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v9, Lcom/mediatek/cta/CtaManager$KeywordType;->CALENDAR:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v10, Lcom/mediatek/cta/CtaManager$KeywordType;->PHONE:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v11, Lcom/mediatek/cta/CtaManager$KeywordType;->BROWSER:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v12, Lcom/mediatek/cta/CtaManager$KeywordType;->DATATRANSTER:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v13, Lcom/mediatek/cta/CtaManager$KeywordType;->NETWORKCONNECT:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v14, Lcom/mediatek/cta/CtaManager$KeywordType;->PICTURES:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v15, Lcom/mediatek/cta/CtaManager$KeywordType;->VIDEOS:Lcom/mediatek/cta/CtaManager$KeywordType;

    sget-object v16, Lcom/mediatek/cta/CtaManager$KeywordType;->AUDIOS:Lcom/mediatek/cta/CtaManager$KeywordType;

    filled-new-array/range {v0 .. v16}, [Lcom/mediatek/cta/CtaManager$KeywordType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 580
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "MICROPHONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->MICROPHONE:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 581
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "SCREENSHOTS"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->SCREENSHOTS:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 582
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "CAMERA"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->CAMERA:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 583
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "SMS"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->SMS:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 584
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "MMS"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->MMS:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 585
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "LOCATION"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->LOCATION:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 586
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "LOCALACCOUNT"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->LOCALACCOUNT:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 587
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "CONTACTS"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->CONTACTS:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 588
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "CALLLOG"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->CALLLOG:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 589
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "CALENDAR"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->CALENDAR:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 590
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "PHONE"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->PHONE:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 591
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "BROWSER"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->BROWSER:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 592
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "DATATRANSTER"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->DATATRANSTER:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 593
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "NETWORKCONNECT"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->NETWORKCONNECT:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 595
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "PICTURES"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->PICTURES:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 596
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "VIDEOS"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->VIDEOS:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 597
    new-instance v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    const-string v1, "AUDIOS"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/mediatek/cta/CtaManager$KeywordType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->AUDIOS:Lcom/mediatek/cta/CtaManager$KeywordType;

    .line 579
    invoke-static {}, Lcom/mediatek/cta/CtaManager$KeywordType;->$values()[Lcom/mediatek/cta/CtaManager$KeywordType;

    move-result-object v0

    sput-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->$VALUES:[Lcom/mediatek/cta/CtaManager$KeywordType;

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

    .line 579
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/mediatek/cta/CtaManager$KeywordType;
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

    .line 579
    const-class v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/mediatek/cta/CtaManager$KeywordType;

    return-object v0
.end method

.method public static blacklist values()[Lcom/mediatek/cta/CtaManager$KeywordType;
    .registers 1

    .line 579
    sget-object v0, Lcom/mediatek/cta/CtaManager$KeywordType;->$VALUES:[Lcom/mediatek/cta/CtaManager$KeywordType;

    invoke-virtual {v0}, [Lcom/mediatek/cta/CtaManager$KeywordType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mediatek/cta/CtaManager$KeywordType;

    return-object v0
.end method
