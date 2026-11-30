.class final Lcom/android/x/ranging/com/google/common/base/CharMatcher$Whitespace;
.super Lcom/android/x/ranging/com/google/common/base/CharMatcher$NamedFastMatcher;
.source "CharMatcher.java"


# static fields
.field static final INSTANCE:Lcom/android/x/ranging/com/google/common/base/CharMatcher;

.field static final SHIFT:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x1f

    .line 1223
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    sput v0, Lcom/android/x/ranging/com/google/common/base/CharMatcher$Whitespace;->SHIFT:I

    .line 1225
    new-instance v0, Lcom/android/x/ranging/com/google/common/base/CharMatcher$Whitespace;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/common/base/CharMatcher$Whitespace;-><init>()V

    sput-object v0, Lcom/android/x/ranging/com/google/common/base/CharMatcher$Whitespace;->INSTANCE:Lcom/android/x/ranging/com/google/common/base/CharMatcher;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 1228
    const-string v0, "CharMatcher.whitespace()"

    invoke-direct {p0, v0}, Lcom/android/x/ranging/com/google/common/base/CharMatcher$NamedFastMatcher;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public matches(C)Z
    .registers 3

    const p0, 0x6449bf0a

    mul-int/2addr p0, p1

    .line 1233
    sget v0, Lcom/android/x/ranging/com/google/common/base/CharMatcher$Whitespace;->SHIFT:I

    ushr-int/2addr p0, v0

    const-string v0, "\u2002\u3000\r\u0085\u200a\u2005\u2000\u3000\u2029\u000b\u3000\u2008\u2003\u205f\u3000\u1680\t \u2006\u2001\u202f\u00a0\u000c\u2009\u3000\u2004\u3000\u3000\u2028\n\u2007\u3000"

    invoke-virtual {v0, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    if-ne p0, p1, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method
