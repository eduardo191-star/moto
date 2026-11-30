.class public final enum Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;
.super Ljava/lang/Enum;
.source "RequiresOptIn.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Level"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

.field public static final enum ERROR:Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

.field public static final enum WARNING:Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;


# direct methods
.method private static final synthetic $values()[Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;
    .registers 2

    .line 0
    sget-object v0, Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;->WARNING:Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

    sget-object v1, Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;->ERROR:Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

    filled-new-array {v0, v1}, [Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 95
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

    const-string v1, "WARNING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;->WARNING:Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

    .line 98
    new-instance v0, Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

    const-string v1, "ERROR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;->ERROR:Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

    invoke-static {}, Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;->$values()[Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

    move-result-object v0

    sput-object v0, Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;->$VALUES:[Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 93
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;
    .registers 2

    .line 0
    const-class v0, Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

    return-object p0
.end method

.method public static values()[Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;->$VALUES:[Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;

    return-object v0
.end method
