.class public abstract Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;
.super Ljava/lang/Object;
.source "ComparisonChain.java"


# static fields
.field private static final ACTIVE:Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

.field private static final GREATER:Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

.field private static final LESS:Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 66
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain$1;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain$1;-><init>()V

    sput-object v0, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->ACTIVE:Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

    .line 120
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain$InactiveComparisonChain;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain$InactiveComparisonChain;-><init>(I)V

    sput-object v0, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->LESS:Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

    .line 122
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain$InactiveComparisonChain;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain$InactiveComparisonChain;-><init>(I)V

    sput-object v0, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->GREATER:Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/ranging/com/google/common/collect/ComparisonChain$1;)V
    .registers 2

    .line 58
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;-><init>()V

    return-void
.end method

.method static synthetic access$100()Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;
    .registers 1

    .line 58
    sget-object v0, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->LESS:Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

    return-object v0
.end method

.method static synthetic access$200()Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;
    .registers 1

    .line 58
    sget-object v0, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->GREATER:Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

    return-object v0
.end method

.method static synthetic access$300()Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;
    .registers 1

    .line 58
    sget-object v0, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->ACTIVE:Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

    return-object v0
.end method

.method public static start()Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;
    .registers 1

    .line 63
    sget-object v0, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->ACTIVE:Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

    return-object v0
.end method


# virtual methods
.method public abstract compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;
.end method

.method public abstract result()I
.end method
