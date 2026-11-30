.class public final enum Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;
.super Ljava/lang/Enum;
.source "RestrictTo.jvm.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/bluetooth/x/androidx/annotation/RestrictTo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Scope"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

.field public static final enum GROUP_ID:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

.field public static final enum LIBRARY:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

.field public static final enum LIBRARY_GROUP:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

.field public static final enum LIBRARY_GROUP_PREFIX:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

.field public static final enum SUBCLASSES:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

.field public static final enum TESTS:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;


# direct methods
.method private static final synthetic $values()[Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;
    .registers 6

    .line 0
    sget-object v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->LIBRARY:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    sget-object v1, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->LIBRARY_GROUP:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    sget-object v2, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->LIBRARY_GROUP_PREFIX:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    sget-object v3, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->GROUP_ID:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    sget-object v4, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->TESTS:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    sget-object v5, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->SUBCLASSES:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    filled-new-array/range {v0 .. v5}, [Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 77
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    const-string v1, "LIBRARY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->LIBRARY:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    .line 83
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    const-string v1, "LIBRARY_GROUP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->LIBRARY_GROUP:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    .line 93
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    const-string v1, "LIBRARY_GROUP_PREFIX"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->LIBRARY_GROUP_PREFIX:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    .line 101
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    const-string v1, "GROUP_ID"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->GROUP_ID:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    .line 104
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    const-string v1, "TESTS"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->TESTS:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    .line 111
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    const-string v1, "SUBCLASSES"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->SUBCLASSES:Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    invoke-static {}, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->$values()[Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    move-result-object v0

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->$VALUES:[Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 72
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;
    .registers 2

    .line 0
    const-class v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    return-object p0
.end method

.method public static values()[Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;->$VALUES:[Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/bluetooth/x/androidx/annotation/RestrictTo$Scope;

    return-object v0
.end method
