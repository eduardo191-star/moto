.class final enum Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;
.super Ljava/lang/Enum;
.source "SharedLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/SharedLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Category"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

.field public static final enum ERROR:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

.field public static final enum MARK:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

.field public static final enum NONE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

.field public static final enum TERRIBLE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

.field public static final enum VERBOSE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

.field public static final enum WARN:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;
    .registers 6

    .line 44
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->NONE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->ERROR:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    sget-object v2, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->MARK:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    sget-object v3, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->WARN:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    sget-object v4, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->VERBOSE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    sget-object v5, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->TERRIBLE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    filled-new-array/range {v0 .. v5}, [Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 45
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->NONE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    .line 46
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    const-string v1, "ERROR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->ERROR:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    .line 47
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    const-string v1, "MARK"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->MARK:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    .line 48
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    const-string v1, "WARN"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->WARN:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    .line 49
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    const-string v1, "VERBOSE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->VERBOSE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    .line 50
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    const-string v1, "TERRIBLE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->TERRIBLE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    .line 44
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->$values()[Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->$VALUES:[Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;
    .registers 2

    .line 44
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;
    .registers 1

    .line 44
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->$VALUES:[Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    invoke-virtual {v0}, [Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    return-object v0
.end method
