.class public final enum Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;
.super Ljava/lang/Enum;
.source "ProxyScheme.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme$ProxySchemeVerifier;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;",
        ">;",
        "Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

.field public static final enum blacklist DIRECT:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

.field public static final blacklist DIRECT_VALUE:I = 0x0

.field public static final enum blacklist HTTP:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

.field public static final enum blacklist HTTPS:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

.field public static final blacklist HTTPS_VALUE:I = 0x2

.field public static final blacklist HTTP_VALUE:I = 0x1

.field private static final blacklist internalValueMap:Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap<",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist value:I


# direct methods
.method private static synthetic blacklist $values()[Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;
    .registers 3

    .line 17
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->DIRECT:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    sget-object v1, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->HTTP:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->HTTPS:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    filled-new-array {v0, v1, v2}, [Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 23
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    const-string v1, "DIRECT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->DIRECT:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    .line 27
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    const-string v1, "HTTP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->HTTP:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    .line 31
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    const-string v1, "HTTPS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->HTTPS:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    .line 17
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->$values()[Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->$VALUES:[Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    .line 77
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme$1;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme$1;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->internalValueMap:Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;II)V
    .registers 4
    .param p3, "value"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 102
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 103
    iput p3, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->value:I

    .line 104
    return-void
.end method

.method public static blacklist forNumber(I)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;
    .registers 2
    .param p0, "value"    # I

    .line 64
    packed-switch p0, :pswitch_data_e

    .line 68
    const/4 v0, 0x0

    return-object v0

    .line 67
    :pswitch_5
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->HTTPS:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    return-object v0

    .line 66
    :pswitch_8
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->HTTP:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    return-object v0

    .line 65
    :pswitch_b
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->DIRECT:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    return-object v0

    :pswitch_data_e
    .packed-switch 0x0
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static blacklist internalGetValueMap()Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap<",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;",
            ">;"
        }
    .end annotation

    .line 74
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->internalValueMap:Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static blacklist internalGetVerifier()Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 87
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme$ProxySchemeVerifier;->INSTANCE:Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static blacklist valueOf(I)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;
    .registers 2
    .param p0, "value"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 60
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->forNumber(I)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;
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

    .line 17
    const-class v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    return-object v0
.end method

.method public static blacklist values()[Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;
    .registers 1

    .line 17
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->$VALUES:[Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    invoke-virtual {v0}, [Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    return-object v0
.end method


# virtual methods
.method public final blacklist getNumber()I
    .registers 2

    .line 50
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->value:I

    return v0
.end method
