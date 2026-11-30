.class public final enum Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;
.super Ljava/lang/Enum;
.source "CertBlocklistEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/org/conscrypt/CertBlocklistEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Origin"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

.field public static final enum blacklist SHA1_BUILT_IN:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

.field public static final enum blacklist SHA1_FILE:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

.field public static final enum blacklist SHA1_TEST:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

.field public static final enum blacklist SHA256_BUILT_IN:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

.field public static final enum blacklist SHA256_FILE:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

.field public static final enum blacklist SHA256_TEST:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;


# direct methods
.method private static synthetic blacklist $values()[Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;
    .registers 6

    .line 28
    sget-object v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA1_TEST:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    sget-object v1, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA1_BUILT_IN:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    sget-object v2, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA1_FILE:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    sget-object v3, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA256_TEST:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    sget-object v4, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA256_BUILT_IN:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    sget-object v5, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA256_FILE:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    filled-new-array/range {v0 .. v5}, [Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 28
    new-instance v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    const-string v1, "SHA1_TEST"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA1_TEST:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    new-instance v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    const-string v1, "SHA1_BUILT_IN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA1_BUILT_IN:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    new-instance v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    const-string v1, "SHA1_FILE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA1_FILE:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    new-instance v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    const-string v1, "SHA256_TEST"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA256_TEST:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    new-instance v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    const-string v1, "SHA256_BUILT_IN"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA256_BUILT_IN:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    new-instance v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    const-string v1, "SHA256_FILE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->SHA256_FILE:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    invoke-static {}, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->$values()[Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    move-result-object v0

    sput-object v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->$VALUES:[Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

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

    .line 28
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;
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

    .line 28
    const-class v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    return-object v0
.end method

.method public static blacklist values()[Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;
    .registers 1

    .line 28
    sget-object v0, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->$VALUES:[Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    invoke-virtual {v0}, [Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    return-object v0
.end method
