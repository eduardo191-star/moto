.class Lcom/android/x/ranging/com/google/common/base/Splitter$1;
.super Ljava/lang/Object;
.source "Splitter.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/base/Splitter$Strategy;


# instance fields
.field final synthetic val$separatorMatcher:Lcom/android/x/ranging/com/google/common/base/CharMatcher;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/base/CharMatcher;)V
    .registers 2

    .line 143
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/base/Splitter$1;->val$separatorMatcher:Lcom/android/x/ranging/com/google/common/base/CharMatcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/android/x/ranging/com/google/common/base/Splitter;Ljava/lang/CharSequence;)Lcom/android/x/ranging/com/google/common/base/Splitter$SplittingIterator;
    .registers 4

    .line 146
    new-instance v0, Lcom/android/x/ranging/com/google/common/base/Splitter$1$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/x/ranging/com/google/common/base/Splitter$1$1;-><init>(Lcom/android/x/ranging/com/google/common/base/Splitter$1;Lcom/android/x/ranging/com/google/common/base/Splitter;Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method public bridge synthetic iterator(Lcom/android/x/ranging/com/google/common/base/Splitter;Ljava/lang/CharSequence;)Ljava/util/Iterator;
    .registers 3

    .line 143
    invoke-virtual {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/base/Splitter$1;->iterator(Lcom/android/x/ranging/com/google/common/base/Splitter;Ljava/lang/CharSequence;)Lcom/android/x/ranging/com/google/common/base/Splitter$SplittingIterator;

    move-result-object p0

    return-object p0
.end method
