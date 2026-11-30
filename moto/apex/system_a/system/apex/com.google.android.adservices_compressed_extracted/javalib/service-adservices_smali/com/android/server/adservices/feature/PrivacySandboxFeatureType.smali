.class public final enum Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;
.super Ljava/lang/Enum;
.source "PrivacySandboxFeatureType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

.field public static final enum PRIVACY_SANDBOX_FIRST_CONSENT:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

.field public static final enum PRIVACY_SANDBOX_FIRST_CONSENT_FF:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

.field public static final enum PRIVACY_SANDBOX_RECONSENT:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

.field public static final enum PRIVACY_SANDBOX_RECONSENT_FF:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

.field public static final enum PRIVACY_SANDBOX_UNSUPPORTED:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;


# direct methods
.method private static synthetic $values()[Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;
    .registers 5

    .line 24
    sget-object v0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->PRIVACY_SANDBOX_UNSUPPORTED:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    sget-object v1, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->PRIVACY_SANDBOX_FIRST_CONSENT:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    sget-object v2, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->PRIVACY_SANDBOX_RECONSENT:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    sget-object v3, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->PRIVACY_SANDBOX_FIRST_CONSENT_FF:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    sget-object v4, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->PRIVACY_SANDBOX_RECONSENT_FF:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 25
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    const-string v1, "PRIVACY_SANDBOX_UNSUPPORTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->PRIVACY_SANDBOX_UNSUPPORTED:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    .line 26
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    const-string v1, "PRIVACY_SANDBOX_FIRST_CONSENT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->PRIVACY_SANDBOX_FIRST_CONSENT:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    .line 27
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    const-string v1, "PRIVACY_SANDBOX_RECONSENT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->PRIVACY_SANDBOX_RECONSENT:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    .line 28
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    const-string v1, "PRIVACY_SANDBOX_FIRST_CONSENT_FF"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->PRIVACY_SANDBOX_FIRST_CONSENT_FF:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    .line 29
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    const-string v1, "PRIVACY_SANDBOX_RECONSENT_FF"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->PRIVACY_SANDBOX_RECONSENT_FF:Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    .line 24
    invoke-static {}, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->$values()[Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    move-result-object v0

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->$VALUES:[Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;
    .registers 2

    .line 24
    const-class v0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;
    .registers 1

    .line 24
    sget-object v0, Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->$VALUES:[Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    invoke-virtual {v0}, [Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/adservices/feature/PrivacySandboxFeatureType;

    return-object v0
.end method
