.class public final enum Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;
.super Ljava/lang/Enum;
.source "InspectableProperty.jvm.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ValueType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

.field public static final enum COLOR:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

.field public static final enum GRAVITY:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

.field public static final enum INFERRED:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

.field public static final enum INT_ENUM:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

.field public static final enum INT_FLAG:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

.field public static final enum NONE:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

.field public static final enum RESOURCE_ID:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;


# direct methods
.method private static final synthetic $values()[Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;
    .registers 7

    .line 0
    sget-object v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->NONE:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    sget-object v1, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->INFERRED:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    sget-object v2, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->INT_ENUM:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    sget-object v3, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->INT_FLAG:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    sget-object v4, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->COLOR:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    sget-object v5, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->GRAVITY:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    sget-object v6, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->RESOURCE_ID:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    filled-new-array/range {v0 .. v6}, [Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 131
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->NONE:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    .line 134
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    const-string v1, "INFERRED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->INFERRED:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    .line 143
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    const-string v1, "INT_ENUM"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->INT_ENUM:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    .line 152
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    const-string v1, "INT_FLAG"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->INT_FLAG:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    .line 159
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    const-string v1, "COLOR"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->COLOR:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    .line 166
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    const-string v1, "GRAVITY"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->GRAVITY:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    .line 173
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    const-string v1, "RESOURCE_ID"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->RESOURCE_ID:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    invoke-static {}, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->$values()[Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    move-result-object v0

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->$VALUES:[Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 129
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;
    .registers 2

    .line 0
    const-class v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    return-object p0
.end method

.method public static values()[Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->$VALUES:[Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;

    return-object v0
.end method
