.class abstract synthetic Lcom/android/x/ranging/com/google/common/collect/Range$1;
.super Ljava/lang/Object;
.source "Range.java"


# static fields
.field static final synthetic $SwitchMap$com$google$common$collect$BoundType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 229
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/BoundType;->values()[Lcom/android/x/ranging/com/google/common/collect/BoundType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/android/x/ranging/com/google/common/collect/Range$1;->$SwitchMap$com$google$common$collect$BoundType:[I

    :try_start_9
    sget-object v1, Lcom/android/x/ranging/com/google/common/collect/BoundType;->OPEN:Lcom/android/x/ranging/com/google/common/collect/BoundType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/android/x/ranging/com/google/common/collect/Range$1;->$SwitchMap$com$google$common$collect$BoundType:[I

    sget-object v1, Lcom/android/x/ranging/com/google/common/collect/BoundType;->CLOSED:Lcom/android/x/ranging/com/google/common/collect/BoundType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    return-void
.end method
