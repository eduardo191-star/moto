.class public final enum Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;
.super Ljava/lang/Enum;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/duraspeed/policy/PolicyImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ProtectType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

.field public static final enum b:Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

.field private static final synthetic c:[Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    new-instance v0, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 2
    .line 3
    const-string v1, "PROTECT"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;-><init>(Ljava/lang/String;I)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;->a:Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 10
    .line 11
    new-instance v0, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 12
    .line 13
    const-string v1, "NON_PROTECT"

    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    invoke-direct {v0, v1, v2}, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;-><init>(Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    sput-object v0, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;->b:Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 20
    .line 21
    invoke-static {}, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;->a()[Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    sput-object v0, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;->c:[Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 26
    .line 27
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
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

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic a()[Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;
    .registers 2

    .line 1
    sget-object v0, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;->a:Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 2
    .line 3
    sget-object v1, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;->b:Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 4
    .line 5
    filled-new-array {v0, v1}, [Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 1
    const-class v0, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;
    .registers 1

    .line 1
    sget-object v0, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;->c:[Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 8
    .line 9
    return-object v0
.end method
