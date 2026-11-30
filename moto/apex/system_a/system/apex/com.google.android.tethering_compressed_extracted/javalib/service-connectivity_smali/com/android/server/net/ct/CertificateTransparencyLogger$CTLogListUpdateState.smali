.class public final enum Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;
.super Ljava/lang/Enum;
.source "CertificateTransparencyLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/net/ct/CertificateTransparencyLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CTLogListUpdateState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

.field public static final enum HTTP_ERROR:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

.field public static final enum LOG_LIST_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

.field public static final enum PUBLIC_KEY_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

.field public static final enum PUBLIC_KEY_NOT_ALLOWED:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

.field public static final enum PUBLIC_KEY_NOT_FOUND:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

.field public static final enum SIGNATURE_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

.field public static final enum SIGNATURE_NOT_FOUND:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

.field public static final enum SIGNATURE_VERIFICATION_FAILED:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

.field public static final enum SUCCESS:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

.field public static final enum UNABLE_TO_READ_FILE:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

.field public static final enum UNKNOWN_STATE:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

.field public static final enum VERSION_ALREADY_EXISTS:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;


# direct methods
.method private static synthetic $values()[Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;
    .registers 12

    .line 35
    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->UNKNOWN_STATE:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->HTTP_ERROR:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    sget-object v2, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->LOG_LIST_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    sget-object v3, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    sget-object v4, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_NOT_ALLOWED:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    sget-object v5, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_NOT_FOUND:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    sget-object v6, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    sget-object v7, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_NOT_FOUND:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    sget-object v8, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_VERIFICATION_FAILED:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    sget-object v9, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SUCCESS:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    sget-object v10, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->UNABLE_TO_READ_FILE:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    sget-object v11, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->VERSION_ALREADY_EXISTS:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    filled-new-array/range {v0 .. v11}, [Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 36
    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    const-string v1, "UNKNOWN_STATE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->UNKNOWN_STATE:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 37
    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    const-string v1, "HTTP_ERROR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->HTTP_ERROR:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 38
    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    const-string v1, "LOG_LIST_INVALID"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->LOG_LIST_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 39
    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    const-string v1, "PUBLIC_KEY_INVALID"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 40
    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    const-string v1, "PUBLIC_KEY_NOT_ALLOWED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_NOT_ALLOWED:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 41
    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    const-string v1, "PUBLIC_KEY_NOT_FOUND"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_NOT_FOUND:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 42
    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    const-string v1, "SIGNATURE_INVALID"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 43
    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    const-string v1, "SIGNATURE_NOT_FOUND"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_NOT_FOUND:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 44
    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    const-string v1, "SIGNATURE_VERIFICATION_FAILED"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_VERIFICATION_FAILED:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 45
    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    const-string v1, "SUCCESS"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SUCCESS:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 46
    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    const-string v1, "UNABLE_TO_READ_FILE"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->UNABLE_TO_READ_FILE:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 47
    new-instance v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    const-string v1, "VERSION_ALREADY_EXISTS"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->VERSION_ALREADY_EXISTS:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 35
    invoke-static {}, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->$values()[Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object v0

    sput-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->$VALUES:[Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 35
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;
    .registers 2

    .line 35
    const-class v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    return-object p0
.end method

.method public static values()[Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;
    .registers 1

    .line 35
    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->$VALUES:[Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {v0}, [Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    return-object v0
.end method
