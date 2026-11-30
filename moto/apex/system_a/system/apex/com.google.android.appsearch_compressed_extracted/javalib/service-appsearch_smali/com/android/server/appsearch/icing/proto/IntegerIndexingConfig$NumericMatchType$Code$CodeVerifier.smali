.class public final Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code$CodeVerifier;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;


# static fields
.field public static final INSTANCE:Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code$CodeVerifier;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code$CodeVerifier;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code$CodeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code$CodeVerifier;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final isInRange(I)Z
    .registers 2

    .line 1
    const/4 p0, 0x1

    .line 2
    if-eqz p1, :cond_a

    .line 3
    .line 4
    if-eq p1, p0, :cond_7

    .line 5
    .line 6
    const/4 p1, 0x0

    .line 7
    goto :goto_c

    .line 8
    :cond_7
    sget-object p1, Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code;->RANGE:Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code;

    .line 9
    .line 10
    goto :goto_c

    .line 11
    :cond_a
    sget-object p1, Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code;

    .line 12
    .line 13
    :goto_c
    if-eqz p1, :cond_f

    .line 14
    .line 15
    return p0

    .line 16
    :cond_f
    const/4 p0, 0x0

    .line 17
    return p0
.end method
