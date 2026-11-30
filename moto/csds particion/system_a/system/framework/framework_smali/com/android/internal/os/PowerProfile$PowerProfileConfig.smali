.class final enum Lcom/android/internal/os/PowerProfile$PowerProfileConfig;
.super Ljava/lang/Enum;
.source "PowerProfile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/os/PowerProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "PowerProfileConfig"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/internal/os/PowerProfile$PowerProfileConfig;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

.field public static final enum blacklist Big:Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

.field public static final enum blacklist Default:Lcom/android/internal/os/PowerProfile$PowerProfileConfig;


# instance fields
.field public final blacklist skus:[Ljava/lang/String;

.field public final blacklist xmlResId:I


# direct methods
.method private static synthetic blacklist $values()[Lcom/android/internal/os/PowerProfile$PowerProfileConfig;
    .registers 2

    .line 357
    sget-object v0, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->Big:Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    sget-object v1, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->Default:Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    filled-new-array {v0, v1}, [Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 5

    .line 358
    new-instance v0, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    const-string v1, "XT2535-12"

    const-string v2, "XT2535-13"

    const-string v3, "XT2535-9"

    const-string v4, "XT2535-10"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "Big"

    const/4 v3, 0x0

    const v4, 0x1170014

    invoke-direct {v0, v2, v3, v4, v1}, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V

    sput-object v0, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->Big:Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    .line 360
    new-instance v0, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    const v1, 0x1170013

    new-array v2, v3, [Ljava/lang/String;

    const-string v3, "Default"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V

    sput-object v0, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->Default:Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    .line 357
    invoke-static {}, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->$values()[Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    move-result-object v0

    sput-object v0, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->$VALUES:[Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    return-void
.end method

.method private varargs constructor blacklist <init>(Ljava/lang/String;II[Ljava/lang/String;)V
    .registers 5
    .param p3, "xmlResId"    # I
    .param p4, "skus"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 366
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 367
    iput p3, p0, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->xmlResId:I

    .line 368
    iput-object p4, p0, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->skus:[Ljava/lang/String;

    .line 369
    return-void
.end method

.method public static blacklist getByProp(Ljava/lang/String;Ljava/lang/String;)Lcom/android/internal/os/PowerProfile$PowerProfileConfig;
    .registers 13
    .param p0, "prop"    # Ljava/lang/String;
    .param p1, "defaultPropValue"    # Ljava/lang/String;

    .line 372
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 373
    .local v0, "sku":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SKU Prop \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\': "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PowerProfile"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    invoke-static {}, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->values()[Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_2d
    if-ge v4, v2, :cond_50

    aget-object v5, v1, v4

    .line 375
    .local v5, "ppc":Lcom/android/internal/os/PowerProfile$PowerProfileConfig;
    iget-object v6, v5, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->skus:[Ljava/lang/String;

    if-eqz v6, :cond_4d

    iget-object v6, v5, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->skus:[Ljava/lang/String;

    array-length v6, v6

    if-nez v6, :cond_3b

    goto :goto_4d

    .line 376
    :cond_3b
    iget-object v6, v5, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->skus:[Ljava/lang/String;

    array-length v7, v6

    move v8, v3

    :goto_3f
    if-ge v8, v7, :cond_4d

    aget-object v9, v6, v8

    .line 377
    .local v9, "tmp":Ljava/lang/String;
    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4a

    return-object v5

    .line 376
    .end local v9    # "tmp":Ljava/lang/String;
    :cond_4a
    add-int/lit8 v8, v8, 0x1

    goto :goto_3f

    .line 374
    .end local v5    # "ppc":Lcom/android/internal/os/PowerProfile$PowerProfileConfig;
    :cond_4d
    :goto_4d
    add-int/lit8 v4, v4, 0x1

    goto :goto_2d

    .line 380
    :cond_50
    sget-object v1, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->Default:Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    return-object v1
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/android/internal/os/PowerProfile$PowerProfileConfig;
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

    .line 357
    const-class v0, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    return-object v0
.end method

.method public static blacklist values()[Lcom/android/internal/os/PowerProfile$PowerProfileConfig;
    .registers 1

    .line 357
    sget-object v0, Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->$VALUES:[Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    invoke-virtual {v0}, [Lcom/android/internal/os/PowerProfile$PowerProfileConfig;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/internal/os/PowerProfile$PowerProfileConfig;

    return-object v0
.end method
