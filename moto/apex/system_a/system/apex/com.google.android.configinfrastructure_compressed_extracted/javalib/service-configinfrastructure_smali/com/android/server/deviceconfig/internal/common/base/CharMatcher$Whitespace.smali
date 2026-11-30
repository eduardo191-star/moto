.class final Lcom/android/server/deviceconfig/internal/common/base/CharMatcher$Whitespace;
.super Lcom/android/server/deviceconfig/internal/common/base/CharMatcher$NamedFastMatcher;
.source "CharMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/base/CharMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Whitespace"
.end annotation


# static fields
.field static final INSTANCE:Lcom/android/server/deviceconfig/internal/common/base/CharMatcher;

.field static final SHIFT:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x1f

    .line 1223
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    sput v0, Lcom/android/server/deviceconfig/internal/common/base/CharMatcher$Whitespace;->SHIFT:I

    .line 1225
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/base/CharMatcher$Whitespace;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/common/base/CharMatcher$Whitespace;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/base/CharMatcher$Whitespace;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/base/CharMatcher;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 1228
    const-string v0, "CharMatcher.whitespace()"

    invoke-direct {p0, v0}, Lcom/android/server/deviceconfig/internal/common/base/CharMatcher$NamedFastMatcher;-><init>(Ljava/lang/String;)V

    return-void
.end method
