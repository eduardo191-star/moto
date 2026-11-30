.class public final enum Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;
.super Ljava/lang/Enum;
.source "Aconfig.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "flag_purpose"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose$flag_purposeVerifier;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;",
        ">;",
        "Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

.field public static final enum PURPOSE_BUGFIX:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

.field public static final enum PURPOSE_FEATURE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

.field public static final enum PURPOSE_UNSPECIFIED:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

.field private static final internalValueMap:Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;
    .registers 3

    .line 1748
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->PURPOSE_UNSPECIFIED:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    sget-object v1, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->PURPOSE_FEATURE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    sget-object v2, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->PURPOSE_BUGFIX:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 1753
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    const-string v1, "PURPOSE_UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->PURPOSE_UNSPECIFIED:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    .line 1757
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    const-string v1, "PURPOSE_FEATURE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->PURPOSE_FEATURE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    .line 1761
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    const-string v1, "PURPOSE_BUGFIX"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->PURPOSE_BUGFIX:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    .line 1748
    invoke-static {}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->$values()[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->$VALUES:[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    .line 1807
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose$1;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose$1;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->internalValueMap:Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1831
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1832
    iput p3, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->value:I

    return-void
.end method

.method public static forNumber(I)Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;
    .registers 2

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 1797
    :cond_a
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->PURPOSE_BUGFIX:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    return-object p0

    .line 1796
    :cond_d
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->PURPOSE_FEATURE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    return-object p0

    .line 1795
    :cond_10
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->PURPOSE_UNSPECIFIED:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 1817
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose$flag_purposeVerifier;->INSTANCE:Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;
    .registers 2

    .line 1748
    const-class v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    return-object p0
.end method

.method public static values()[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;
    .registers 1

    .line 1748
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->$VALUES:[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    invoke-virtual {v0}, [Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_purpose;

    return-object v0
.end method
