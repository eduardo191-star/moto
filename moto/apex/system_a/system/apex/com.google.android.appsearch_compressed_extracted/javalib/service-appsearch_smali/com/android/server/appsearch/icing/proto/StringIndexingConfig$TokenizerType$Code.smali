.class public final enum Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;
.super Ljava/lang/Enum;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;",
        ">;",
        "Lcom/android/server/appsearch/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

.field public static final enum NONE:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

.field public static final enum PLAIN:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

.field public static final enum RFC822:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

.field public static final enum URL:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

.field public static final enum VERBATIM:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 2
    .line 3
    const-string v1, "NONE"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;-><init>(Ljava/lang/String;II)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->NONE:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 10
    .line 11
    new-instance v1, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 12
    .line 13
    const-string v2, "PLAIN"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v1, v2, v3, v3}, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;-><init>(Ljava/lang/String;II)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->PLAIN:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 20
    .line 21
    new-instance v2, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 22
    .line 23
    const-string v3, "VERBATIM"

    .line 24
    .line 25
    const/4 v4, 0x2

    .line 26
    invoke-direct {v2, v3, v4, v4}, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;-><init>(Ljava/lang/String;II)V

    .line 27
    .line 28
    .line 29
    sput-object v2, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->VERBATIM:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 30
    .line 31
    new-instance v3, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 32
    .line 33
    const-string v4, "RFC822"

    .line 34
    .line 35
    const/4 v5, 0x3

    .line 36
    invoke-direct {v3, v4, v5, v5}, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;-><init>(Ljava/lang/String;II)V

    .line 37
    .line 38
    .line 39
    sput-object v3, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->RFC822:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 40
    .line 41
    new-instance v4, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 42
    .line 43
    const-string v5, "URL"

    .line 44
    .line 45
    const/4 v6, 0x4

    .line 46
    invoke-direct {v4, v5, v6, v6}, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;-><init>(Ljava/lang/String;II)V

    .line 47
    .line 48
    .line 49
    sput-object v4, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->URL:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 50
    .line 51
    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    sput-object v0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->$VALUES:[Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 56
    .line 57
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->value:I

    .line 5
    .line 6
    return-void
.end method

.method public static forNumber(I)Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;
    .registers 2

    .line 1
    if-eqz p0, :cond_1c

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-eq p0, v0, :cond_19

    .line 5
    .line 6
    const/4 v0, 0x2

    .line 7
    if-eq p0, v0, :cond_16

    .line 8
    .line 9
    const/4 v0, 0x3

    .line 10
    if-eq p0, v0, :cond_13

    .line 11
    .line 12
    const/4 v0, 0x4

    .line 13
    if-eq p0, v0, :cond_10

    .line 14
    .line 15
    const/4 p0, 0x0

    .line 16
    return-object p0

    .line 17
    :cond_10
    sget-object p0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->URL:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 18
    .line 19
    return-object p0

    .line 20
    :cond_13
    sget-object p0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->RFC822:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 21
    .line 22
    return-object p0

    .line 23
    :cond_16
    sget-object p0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->VERBATIM:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 24
    .line 25
    return-object p0

    .line 26
    :cond_19
    sget-object p0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->PLAIN:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 27
    .line 28
    return-object p0

    .line 29
    :cond_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->NONE:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 30
    .line 31
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;
    .registers 2

    .line 1
    const-class v0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->$VALUES:[Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->value:I

    .line 2
    .line 3
    return p0
.end method
