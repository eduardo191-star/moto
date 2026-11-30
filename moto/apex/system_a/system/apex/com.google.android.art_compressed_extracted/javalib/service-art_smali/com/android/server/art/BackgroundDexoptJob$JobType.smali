.class public final enum Lcom/android/server/art/BackgroundDexoptJob$JobType;
.super Ljava/lang/Enum;
.source "BackgroundDexoptJob.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/BackgroundDexoptJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "JobType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/art/BackgroundDexoptJob$JobType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/art/BackgroundDexoptJob$JobType;

.field public static final enum BG_DEXOPT:Lcom/android/server/art/BackgroundDexoptJob$JobType;

.field public static final enum POST_UNATTENDED_REBOOT:Lcom/android/server/art/BackgroundDexoptJob$JobType;


# instance fields
.field private final jobId:I

.field private final reason:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$buXT9yzPTmZH5QE_R0XYlO_p9OU(I)Ljava/lang/IllegalArgumentException;
    .registers 4

    .line 378
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown jobId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static synthetic $r8$lambda$mCi2Azq95zn4i-Zbl7wrru4R4uc(ILcom/android/server/art/BackgroundDexoptJob$JobType;)Z
    .registers 2

    .line 376
    invoke-virtual {p1}, Lcom/android/server/art/BackgroundDexoptJob$JobType;->getJobId()I

    move-result p1

    if-ne p1, p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method private static synthetic $values()[Lcom/android/server/art/BackgroundDexoptJob$JobType;
    .registers 2

    .line 352
    sget-object v0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->BG_DEXOPT:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    sget-object v1, Lcom/android/server/art/BackgroundDexoptJob$JobType;->POST_UNATTENDED_REBOOT:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    filled-new-array {v0, v1}, [Lcom/android/server/art/BackgroundDexoptJob$JobType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 354
    new-instance v0, Lcom/android/server/art/BackgroundDexoptJob$JobType;

    const v1, 0x1a951f4

    const-string v2, "bg-dexopt"

    const-string v3, "BG_DEXOPT"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/server/art/BackgroundDexoptJob$JobType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->BG_DEXOPT:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    .line 356
    new-instance v0, Lcom/android/server/art/BackgroundDexoptJob$JobType;

    const v1, 0x1a951f6

    const-string v2, "post-ur"

    const-string v3, "POST_UNATTENDED_REBOOT"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/server/art/BackgroundDexoptJob$JobType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->POST_UNATTENDED_REBOOT:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    .line 352
    invoke-static {}, Lcom/android/server/art/BackgroundDexoptJob$JobType;->$values()[Lcom/android/server/art/BackgroundDexoptJob$JobType;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->$VALUES:[Lcom/android/server/art/BackgroundDexoptJob$JobType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .registers 5

    .line 361
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 362
    iput p3, p0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->jobId:I

    .line 363
    iput-object p4, p0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->reason:Ljava/lang/String;

    return-void
.end method

.method public static fromJobId(I)Lcom/android/server/art/BackgroundDexoptJob$JobType;
    .registers 3

    .line 375
    invoke-static {}, Lcom/android/server/art/BackgroundDexoptJob$JobType;->values()[Lcom/android/server/art/BackgroundDexoptJob$JobType;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/art/BackgroundDexoptJob$JobType$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/art/BackgroundDexoptJob$JobType$$ExternalSyntheticLambda0;-><init>(I)V

    .line 376
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 377
    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/android/server/art/BackgroundDexoptJob$JobType$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/art/BackgroundDexoptJob$JobType$$ExternalSyntheticLambda1;-><init>(I)V

    .line 378
    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/BackgroundDexoptJob$JobType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/art/BackgroundDexoptJob$JobType;
    .registers 2

    .line 352
    const-class v0, Lcom/android/server/art/BackgroundDexoptJob$JobType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/BackgroundDexoptJob$JobType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/art/BackgroundDexoptJob$JobType;
    .registers 1

    .line 352
    sget-object v0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->$VALUES:[Lcom/android/server/art/BackgroundDexoptJob$JobType;

    invoke-virtual {v0}, [Lcom/android/server/art/BackgroundDexoptJob$JobType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/art/BackgroundDexoptJob$JobType;

    return-object v0
.end method


# virtual methods
.method public getJobId()I
    .registers 1

    .line 367
    iget p0, p0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->jobId:I

    return p0
.end method

.method public getReason()Ljava/lang/String;
    .registers 1

    .line 371
    iget-object p0, p0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->reason:Ljava/lang/String;

    return-object p0
.end method
