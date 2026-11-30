.class final Lcom/android/x/ranging/com/google/common/base/Equivalence$Equals;
.super Lcom/android/x/ranging/com/google/common/base/Equivalence;
.source "Equivalence.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field static final INSTANCE:Lcom/android/x/ranging/com/google/common/base/Equivalence$Equals;

.field private static final serialVersionUID:J = 0x1L


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 350
    new-instance v0, Lcom/android/x/ranging/com/google/common/base/Equivalence$Equals;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/common/base/Equivalence$Equals;-><init>()V

    sput-object v0, Lcom/android/x/ranging/com/google/common/base/Equivalence$Equals;->INSTANCE:Lcom/android/x/ranging/com/google/common/base/Equivalence$Equals;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 348
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/base/Equivalence;-><init>()V

    return-void
.end method

.method private readResolve()Ljava/lang/Object;
    .registers 1

    .line 363
    sget-object p0, Lcom/android/x/ranging/com/google/common/base/Equivalence$Equals;->INSTANCE:Lcom/android/x/ranging/com/google/common/base/Equivalence$Equals;

    return-object p0
.end method


# virtual methods
.method protected doEquivalent(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    .line 354
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method protected doHash(Ljava/lang/Object;)I
    .registers 2

    .line 359
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method
