.class public final Landroid/app/appsearch/SearchResult$TextMatchInfo;
.super Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/appsearch/SearchResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TextMatchInfo"
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/app/appsearch/SearchResult$TextMatchInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mDocument:Landroid/app/appsearch/GenericDocument;

.field private final blacklist mExactMatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

.field private blacklist mFullText:Ljava/lang/String;

.field private blacklist mPropertyPath:Ljava/lang/String;

.field private final blacklist mSnippetRange:Landroid/app/appsearch/SearchResult$MatchRange;

.field private final blacklist mSubmatchRange:Landroid/app/appsearch/SearchResult$MatchRange;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroid/app/appsearch/TextMatchInfoCreator;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/TextMatchInfoCreator;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method public constructor whitelist <init>(Landroid/app/appsearch/SearchResult$MatchRange;Landroid/app/appsearch/SearchResult$MatchRange;Landroid/app/appsearch/SearchResult$MatchRange;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mPropertyPath:Ljava/lang/String;

    .line 6
    .line 7
    iput-object v0, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mDocument:Landroid/app/appsearch/GenericDocument;

    .line 8
    .line 9
    iput-object p1, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mExactMatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 10
    .line 11
    iput-object p2, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mSubmatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 12
    .line 13
    iput-object p3, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mSnippetRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 14
    .line 15
    return-void
.end method

.method private blacklist checkSubmatchSupported()V
    .registers 2

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mSubmatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult$MatchRange;->getStart()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    const/4 v0, -0x1

    .line 8
    if-eq p0, v0, :cond_a

    .line 9
    .line 10
    return-void

    .line 11
    :cond_a
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 12
    .line 13
    const-string v0, "Submatch is not supported with this backend/Android API level combination"

    .line 14
    .line 15
    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    throw p0
.end method

.method private static blacklist getPropertyValues(Landroid/app/appsearch/GenericDocument;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_7

    .line 6
    .line 7
    return-object p0

    .line 8
    :cond_7
    const-string p0, "No content found for requested property path: "

    .line 9
    .line 10
    invoke-static {p1, p0}, Landroid/app/appsearch/AppSearchResult$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    const/4 p0, 0x0

    .line 14
    return-object p0
.end method

.method private blacklist getSubstring(Landroid/app/appsearch/SearchResult$MatchRange;)Ljava/lang/CharSequence;
    .registers 3

    .line 1
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult$TextMatchInfo;->getFullText()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p1}, Landroid/app/appsearch/SearchResult$MatchRange;->getStart()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    invoke-virtual {p1}, Landroid/app/appsearch/SearchResult$MatchRange;->getEnd()I

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method


# virtual methods
.method public whitelist getExactMatch()Ljava/lang/CharSequence;
    .registers 2

    .line 1
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult$TextMatchInfo;->getExactMatchRange()Landroid/app/appsearch/SearchResult$MatchRange;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-direct {p0, v0}, Landroid/app/appsearch/SearchResult$TextMatchInfo;->getSubstring(Landroid/app/appsearch/SearchResult$MatchRange;)Ljava/lang/CharSequence;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public whitelist getExactMatchRange()Landroid/app/appsearch/SearchResult$MatchRange;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mExactMatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 2
    .line 3
    return-object p0
.end method

.method public whitelist getFullText()Ljava/lang/String;
    .registers 3

    .line 1
    iget-object v0, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mFullText:Ljava/lang/String;

    .line 2
    .line 3
    if-nez v0, :cond_1b

    .line 4
    .line 5
    iget-object v0, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mDocument:Landroid/app/appsearch/GenericDocument;

    .line 6
    .line 7
    if-eqz v0, :cond_13

    .line 8
    .line 9
    iget-object v1, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mPropertyPath:Ljava/lang/String;

    .line 10
    .line 11
    if-eqz v1, :cond_13

    .line 12
    .line 13
    invoke-static {v0, v1}, Landroid/app/appsearch/SearchResult$TextMatchInfo;->getPropertyValues(Landroid/app/appsearch/GenericDocument;Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    iput-object v0, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mFullText:Ljava/lang/String;

    .line 18
    .line 19
    goto :goto_1b

    .line 20
    :cond_13
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 21
    .line 22
    const-string v0, "Document or property path has not been populated; this TextMatchInfo cannot be used yet"

    .line 23
    .line 24
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    throw p0

    .line 28
    :cond_1b
    :goto_1b
    iget-object p0, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mFullText:Ljava/lang/String;

    .line 29
    .line 30
    return-object p0
.end method

.method public whitelist getSnippet()Ljava/lang/CharSequence;
    .registers 2

    .line 1
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult$TextMatchInfo;->getSnippetRange()Landroid/app/appsearch/SearchResult$MatchRange;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-direct {p0, v0}, Landroid/app/appsearch/SearchResult$TextMatchInfo;->getSubstring(Landroid/app/appsearch/SearchResult$MatchRange;)Ljava/lang/CharSequence;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public whitelist getSnippetRange()Landroid/app/appsearch/SearchResult$MatchRange;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mSnippetRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 2
    .line 3
    return-object p0
.end method

.method public whitelist getSubmatch()Ljava/lang/CharSequence;
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/SearchResult$TextMatchInfo;->checkSubmatchSupported()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult$TextMatchInfo;->getSubmatchRange()Landroid/app/appsearch/SearchResult$MatchRange;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-direct {p0, v0}, Landroid/app/appsearch/SearchResult$TextMatchInfo;->getSubstring(Landroid/app/appsearch/SearchResult$MatchRange;)Ljava/lang/CharSequence;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method public whitelist getSubmatchRange()Landroid/app/appsearch/SearchResult$MatchRange;
    .registers 1

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/SearchResult$TextMatchInfo;->checkSubmatchSupported()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mSubmatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 5
    .line 6
    return-object p0
.end method

.method blacklist setDocument(Landroid/app/appsearch/GenericDocument;)V
    .registers 2

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mDocument:Landroid/app/appsearch/GenericDocument;

    .line 5
    .line 6
    return-void
.end method

.method blacklist setPropertyPath(Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Landroid/app/appsearch/SearchResult$TextMatchInfo;->mPropertyPath:Ljava/lang/String;

    .line 5
    .line 6
    return-void
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Landroid/app/appsearch/TextMatchInfoCreator;->writeToParcel(Landroid/app/appsearch/SearchResult$TextMatchInfo;Landroid/os/Parcel;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
