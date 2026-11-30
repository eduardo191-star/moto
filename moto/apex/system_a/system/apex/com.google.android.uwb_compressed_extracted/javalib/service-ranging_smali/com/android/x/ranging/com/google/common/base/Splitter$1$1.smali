.class Lcom/android/x/ranging/com/google/common/base/Splitter$1$1;
.super Lcom/android/x/ranging/com/google/common/base/Splitter$SplittingIterator;
.source "Splitter.java"


# instance fields
.field final synthetic this$0:Lcom/android/x/ranging/com/google/common/base/Splitter$1;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/base/Splitter$1;Lcom/android/x/ranging/com/google/common/base/Splitter;Ljava/lang/CharSequence;)V
    .registers 4

    .line 146
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/base/Splitter$1$1;->this$0:Lcom/android/x/ranging/com/google/common/base/Splitter$1;

    invoke-direct {p0, p2, p3}, Lcom/android/x/ranging/com/google/common/base/Splitter$SplittingIterator;-><init>(Lcom/android/x/ranging/com/google/common/base/Splitter;Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method separatorEnd(I)I
    .registers 2

    .line 0
    add-int/lit8 p1, p1, 0x1

    return p1
.end method

.method separatorStart(I)I
    .registers 3

    .line 149
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/base/Splitter$1$1;->this$0:Lcom/android/x/ranging/com/google/common/base/Splitter$1;

    iget-object v0, v0, Lcom/android/x/ranging/com/google/common/base/Splitter$1;->val$separatorMatcher:Lcom/android/x/ranging/com/google/common/base/CharMatcher;

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/base/Splitter$SplittingIterator;->toSplit:Ljava/lang/CharSequence;

    invoke-virtual {v0, p0, p1}, Lcom/android/x/ranging/com/google/common/base/CharMatcher;->indexIn(Ljava/lang/CharSequence;I)I

    move-result p0

    return p0
.end method
