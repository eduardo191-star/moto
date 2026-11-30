.class public final enum Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;
.super Ljava/lang/Enum;
.source "PrivacySandboxEnrollmentChannelCollection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

.field public static final enum ALREADY_ENROLLED_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

.field public static final enum CONSENT_NOTIFICATION_DEBUG_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

.field public static final enum CONSENT_NOTIFICATION_RESET_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

.field public static final enum FIRST_CONSENT_NOTIFICATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

.field public static final enum GA_GRADUATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

.field public static final enum PAS_FIRST_CONSENT_NOTIFICATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

.field public static final enum PAS_RECONSENT_NOTIFICATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

.field public static final enum RECONSENT_NOTIFICATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

.field public static final enum U18_DETENTION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;


# direct methods
.method private static synthetic $values()[Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;
    .registers 9

    .line 24
    sget-object v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->CONSENT_NOTIFICATION_DEBUG_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    sget-object v1, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->ALREADY_ENROLLED_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    sget-object v2, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->FIRST_CONSENT_NOTIFICATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    sget-object v3, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->RECONSENT_NOTIFICATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    sget-object v4, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->GA_GRADUATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    sget-object v5, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->U18_DETENTION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    sget-object v6, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->CONSENT_NOTIFICATION_RESET_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    sget-object v7, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->PAS_RECONSENT_NOTIFICATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    sget-object v8, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->PAS_FIRST_CONSENT_NOTIFICATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    filled-new-array/range {v0 .. v8}, [Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 25
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    const-string v1, "CONSENT_NOTIFICATION_DEBUG_CHANNEL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->CONSENT_NOTIFICATION_DEBUG_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    .line 27
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    const-string v1, "ALREADY_ENROLLED_CHANNEL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->ALREADY_ENROLLED_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    .line 29
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    const-string v1, "FIRST_CONSENT_NOTIFICATION_CHANNEL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->FIRST_CONSENT_NOTIFICATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    .line 31
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    const-string v1, "RECONSENT_NOTIFICATION_CHANNEL"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->RECONSENT_NOTIFICATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    .line 33
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    const-string v1, "GA_GRADUATION_CHANNEL"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->GA_GRADUATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    .line 35
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    const-string v1, "U18_DETENTION_CHANNEL"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->U18_DETENTION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    .line 37
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    const-string v1, "CONSENT_NOTIFICATION_RESET_CHANNEL"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->CONSENT_NOTIFICATION_RESET_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    .line 39
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    const-string v1, "PAS_RECONSENT_NOTIFICATION_CHANNEL"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->PAS_RECONSENT_NOTIFICATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    .line 41
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    const-string v1, "PAS_FIRST_CONSENT_NOTIFICATION_CHANNEL"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->PAS_FIRST_CONSENT_NOTIFICATION_CHANNEL:Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    .line 24
    invoke-static {}, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->$values()[Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    move-result-object v0

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->$VALUES:[Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;
    .registers 2

    .line 24
    const-class v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    return-object p0
.end method

.method public static values()[Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;
    .registers 1

    .line 24
    sget-object v0, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->$VALUES:[Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    invoke-virtual {v0}, [Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    return-object v0
.end method
