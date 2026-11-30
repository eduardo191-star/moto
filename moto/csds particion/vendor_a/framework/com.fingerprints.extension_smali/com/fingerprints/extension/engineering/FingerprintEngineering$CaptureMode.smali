.class public final enum Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;
.super Ljava/lang/Enum;
.source "FingerprintEngineering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/engineering/FingerprintEngineering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CaptureMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

.field public static final enum CAPTURE:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

.field public static final enum ENROLL:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

.field public static final enum VERIFY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;


# direct methods
.method private static synthetic $values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;
    .registers 3

    .line 52
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->CAPTURE:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    sget-object v1, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->VERIFY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    sget-object v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->ENROLL:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    filled-new-array {v0, v1, v2}, [Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 53
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    const-string v1, "CAPTURE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->CAPTURE:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    .line 54
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    const-string v1, "VERIFY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->VERIFY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    .line 55
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    const-string v1, "ENROLL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->ENROLL:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    .line 52
    invoke-static {}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->$values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    move-result-object v0

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->$VALUES:[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 52
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 52
    const-class v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    return-object v0
.end method

.method public static values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;
    .registers 1

    .line 52
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->$VALUES:[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    invoke-virtual {v0}, [Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    return-object v0
.end method
