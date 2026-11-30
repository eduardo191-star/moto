.class final Lcom/android/x/ranging/com/google/common/base/CharMatcher$Is;
.super Lcom/android/x/ranging/com/google/common/base/CharMatcher$FastMatcher;
.source "CharMatcher.java"


# instance fields
.field private final match:C


# direct methods
.method constructor <init>(C)V
    .registers 2

    .line 1611
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/base/CharMatcher$FastMatcher;-><init>()V

    .line 1612
    iput-char p1, p0, Lcom/android/x/ranging/com/google/common/base/CharMatcher$Is;->match:C

    return-void
.end method


# virtual methods
.method public matches(C)Z
    .registers 2

    .line 1617
    iget-char p0, p0, Lcom/android/x/ranging/com/google/common/base/CharMatcher$Is;->match:C

    if-ne p1, p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1648
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CharMatcher.is(\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-char p0, p0, Lcom/android/x/ranging/com/google/common/base/CharMatcher$Is;->match:C

    # invokes: Lcom/android/x/ranging/com/google/common/base/CharMatcher;->showCharacter(C)Ljava/lang/String;
    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/base/CharMatcher;->access$100(C)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\')"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
