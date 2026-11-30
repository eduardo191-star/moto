.class abstract Lcom/android/x/ranging/com/google/common/base/CharMatcher$NamedFastMatcher;
.super Lcom/android/x/ranging/com/google/common/base/CharMatcher$FastMatcher;
.source "CharMatcher.java"


# instance fields
.field private final description:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 958
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/base/CharMatcher$FastMatcher;-><init>()V

    .line 959
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/base/CharMatcher$NamedFastMatcher;->description:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 1

    .line 964
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/base/CharMatcher$NamedFastMatcher;->description:Ljava/lang/String;

    return-object p0
.end method
