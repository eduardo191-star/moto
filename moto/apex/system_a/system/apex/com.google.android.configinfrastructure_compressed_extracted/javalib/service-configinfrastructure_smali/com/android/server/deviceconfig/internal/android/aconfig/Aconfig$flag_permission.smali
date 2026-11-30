.class public final enum Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;
.super Ljava/lang/Enum;
.source "Aconfig.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission$flag_permissionVerifier;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;",
        ">;",
        "Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

.field public static final enum READ_ONLY:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

.field public static final enum READ_WRITE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

.field private static final internalValueMap:Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;
    .registers 2

    .line 99
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;->READ_ONLY:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    sget-object v1, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;->READ_WRITE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    filled-new-array {v0, v1}, [Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 104
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    const-string v1, "READ_ONLY"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;->READ_ONLY:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    .line 108
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    const-string v1, "READ_WRITE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v3, v2}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;->READ_WRITE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    .line 99
    invoke-static {}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;->$values()[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;->$VALUES:[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    .line 149
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission$1;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission$1;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;->internalValueMap:Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 173
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 174
    iput p3, p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;->value:I

    return-void
.end method

.method public static forNumber(I)Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;
    .registers 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_b

    const/4 v0, 0x2

    if-eq p0, v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 139
    :cond_8
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;->READ_WRITE:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    return-object p0

    .line 138
    :cond_b
    sget-object p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;->READ_ONLY:Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 159
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission$flag_permissionVerifier;->INSTANCE:Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;
    .registers 2

    .line 99
    const-class v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    return-object p0
.end method

.method public static values()[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;
    .registers 1

    .line 99
    sget-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;->$VALUES:[Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    invoke-virtual {v0}, [Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_permission;

    return-object v0
.end method
