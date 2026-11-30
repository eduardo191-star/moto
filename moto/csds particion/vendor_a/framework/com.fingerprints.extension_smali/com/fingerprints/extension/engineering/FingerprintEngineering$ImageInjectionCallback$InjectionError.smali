.class public final enum Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;
.super Ljava/lang/Enum;
.source "FingerprintEngineering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "InjectionError"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

.field public static final enum IMAGE_FORMAT_INCONSISTENT:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

.field public static final enum IMAGE_FORMAT_NOT_SUPPORTED:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

.field public static final enum INJECTION_FILES_NOT_READY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

.field public static final enum UNSPECIFIED_INJECTION_ERROR:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;


# direct methods
.method private static synthetic $values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;
    .registers 4

    .line 314
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->UNSPECIFIED_INJECTION_ERROR:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    sget-object v1, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->INJECTION_FILES_NOT_READY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    sget-object v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->IMAGE_FORMAT_INCONSISTENT:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    sget-object v3, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->IMAGE_FORMAT_NOT_SUPPORTED:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    filled-new-array {v0, v1, v2, v3}, [Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 318
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    const-string v1, "UNSPECIFIED_INJECTION_ERROR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->UNSPECIFIED_INJECTION_ERROR:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    .line 322
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    const-string v1, "INJECTION_FILES_NOT_READY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->INJECTION_FILES_NOT_READY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    .line 326
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    const-string v1, "IMAGE_FORMAT_INCONSISTENT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->IMAGE_FORMAT_INCONSISTENT:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    .line 331
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    const-string v1, "IMAGE_FORMAT_NOT_SUPPORTED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->IMAGE_FORMAT_NOT_SUPPORTED:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    .line 314
    invoke-static {}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->$values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    move-result-object v0

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->$VALUES:[Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 314
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 314
    const-class v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    return-object v0
.end method

.method public static values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;
    .registers 1

    .line 314
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->$VALUES:[Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    invoke-virtual {v0}, [Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    return-object v0
.end method
