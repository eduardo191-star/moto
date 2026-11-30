.class public final enum Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;
.super Ljava/lang/Enum;
.source "PrivacySandboxUxCollection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

.field public static final enum BETA_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

.field public static final enum GA_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

.field public static final enum U18_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

.field public static final enum UNSUPPORTED_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;


# direct methods
.method private static synthetic $values()[Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;
    .registers 4

    .line 24
    sget-object v0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->UNSUPPORTED_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    sget-object v1, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->U18_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    sget-object v2, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->GA_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    sget-object v3, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->BETA_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 25
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    const-string v1, "UNSUPPORTED_UX"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->UNSUPPORTED_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    .line 26
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    const-string v1, "U18_UX"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->U18_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    .line 27
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    const-string v1, "GA_UX"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->GA_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    .line 28
    new-instance v0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    const-string v1, "BETA_UX"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->BETA_UX:Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    .line 24
    invoke-static {}, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->$values()[Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    move-result-object v0

    sput-object v0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->$VALUES:[Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;
    .registers 2

    .line 24
    const-class v0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    return-object p0
.end method

.method public static values()[Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;
    .registers 1

    .line 24
    sget-object v0, Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->$VALUES:[Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    invoke-virtual {v0}, [Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/adservices/feature/PrivacySandboxUxCollection;

    return-object v0
.end method
