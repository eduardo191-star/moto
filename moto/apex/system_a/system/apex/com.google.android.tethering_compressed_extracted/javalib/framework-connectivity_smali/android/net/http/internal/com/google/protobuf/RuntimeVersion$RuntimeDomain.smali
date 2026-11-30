.class public final enum Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;
.super Ljava/lang/Enum;
.source "RuntimeVersion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RuntimeDomain"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

.field public static final enum blacklist GOOGLE_INTERNAL:Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

.field public static final enum blacklist PUBLIC:Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;


# direct methods
.method private static synthetic blacklist $values()[Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;
    .registers 2

    .line 20
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;->GOOGLE_INTERNAL:Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;->PUBLIC:Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    filled-new-array {v0, v1}, [Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 21
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    const-string v1, "GOOGLE_INTERNAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;->GOOGLE_INTERNAL:Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    .line 22
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    const-string v1, "PUBLIC"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;->PUBLIC:Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    .line 20
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;->$values()[Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;->$VALUES:[Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 20
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;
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

    .line 20
    const-class v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    return-object v0
.end method

.method public static blacklist values()[Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;
    .registers 1

    .line 20
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;->$VALUES:[Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    invoke-virtual {v0}, [Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    return-object v0
.end method
