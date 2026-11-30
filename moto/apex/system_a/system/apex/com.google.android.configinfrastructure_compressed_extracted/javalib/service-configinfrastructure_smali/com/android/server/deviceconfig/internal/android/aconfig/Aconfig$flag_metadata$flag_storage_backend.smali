.class public final enum Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;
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
    name = "flag_storage_backend"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend$flag_storage_backendVerifier;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;",
        ">;",
        "Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

.field public static final enum ACONFIGD:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

.field public static final enum DEVICE_CONFIG:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

.field public static final enum NONE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

.field public static final enum UNSPECIFIED:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

.field private static final internalValueMap:Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;
    .registers 4

    .line 1845
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->UNSPECIFIED:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    sget-object v1, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->ACONFIGD:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    sget-object v2, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->DEVICE_CONFIG:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    sget-object v3, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->NONE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 1854
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    const-string v1, "UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->UNSPECIFIED:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    .line 1862
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    const-string v1, "ACONFIGD"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->ACONFIGD:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    .line 1870
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    const-string v1, "DEVICE_CONFIG"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->DEVICE_CONFIG:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    .line 1878
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    const-string v1, "NONE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->NONE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    .line 1845
    invoke-static {}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->$values()[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->$VALUES:[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    .line 1945
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend$1;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend$1;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->internalValueMap:Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1969
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1970
    iput p3, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->value:I

    return-void
.end method

.method public static forNumber(I)Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;
    .registers 2

    if-eqz p0, :cond_16

    const/4 v0, 0x1

    if-eq p0, v0, :cond_13

    const/4 v0, 0x2

    if-eq p0, v0, :cond_10

    const/4 v0, 0x3

    if-eq p0, v0, :cond_d

    const/4 p0, 0x0

    return-object p0

    .line 1935
    :cond_d
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->NONE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    return-object p0

    .line 1934
    :cond_10
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->DEVICE_CONFIG:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    return-object p0

    .line 1933
    :cond_13
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->ACONFIGD:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    return-object p0

    .line 1932
    :cond_16
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->UNSPECIFIED:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 1955
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend$flag_storage_backendVerifier;->INSTANCE:Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;
    .registers 2

    .line 1845
    const-class v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    return-object p0
.end method

.method public static values()[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;
    .registers 1

    .line 1845
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->$VALUES:[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    invoke-virtual {v0}, [Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_metadata$flag_storage_backend;

    return-object v0
.end method
