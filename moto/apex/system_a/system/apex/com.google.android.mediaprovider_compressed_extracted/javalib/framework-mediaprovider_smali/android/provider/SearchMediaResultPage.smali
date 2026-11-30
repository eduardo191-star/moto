.class public final Landroid/provider/SearchMediaResultPage;
.super Ljava/lang/Object;
.source "SearchMediaResultPage.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/provider/SearchMediaResultPage;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist CURSOR_WINDOW_NAME:Ljava/lang/String; = "search_media_cursor_window"


# instance fields
.field private final blacklist mExtras:Landroid/os/Bundle;

.field private final blacklist mSearchId:Ljava/lang/String;

.field private final blacklist mSearchResults:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/provider/SearchMediaResult;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 113
    new-instance v0, Landroid/provider/SearchMediaResultPage$1;

    invoke-direct {v0}, Landroid/provider/SearchMediaResultPage$1;-><init>()V

    sput-object v0, Landroid/provider/SearchMediaResultPage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/provider/SearchMediaResultPage;->mSearchId:Ljava/lang/String;

    .line 94
    const-class v0, Landroid/database/CursorWindow;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/database/CursorWindow;

    .line 95
    .local v0, "cursorWindow":Landroid/database/CursorWindow;
    invoke-static {v0}, Landroid/provider/SearchMediaResultPage;->convertToSearchMediaResultList(Landroid/database/CursorWindow;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Landroid/provider/SearchMediaResultPage;->mSearchResults:Ljava/util/List;

    .line 96
    invoke-virtual {p1}, Landroid/os/Parcel;->readBundle()Landroid/os/Bundle;

    move-result-object v1

    iput-object v1, p0, Landroid/provider/SearchMediaResultPage;->mExtras:Landroid/os/Bundle;

    .line 97
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/provider/SearchMediaResultPage-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/provider/SearchMediaResultPage;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)V
    .registers 5
    .param p1, "searchId"    # Ljava/lang/String;
    .param p3, "extras"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/provider/SearchMediaResult;",
            ">;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 86
    .local p2, "searchResults":Ljava/util/List;, "Ljava/util/List<Landroid/provider/SearchMediaResult;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/provider/SearchMediaResultPage;->mSearchId:Ljava/lang/String;

    .line 88
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Landroid/provider/SearchMediaResultPage;->mSearchResults:Ljava/util/List;

    .line 89
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    iput-object v0, p0, Landroid/provider/SearchMediaResultPage;->mExtras:Landroid/os/Bundle;

    .line 90
    return-void
.end method

.method private static blacklist convertToCursorWindow(Ljava/util/List;)Landroid/database/CursorWindow;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/provider/SearchMediaResult;",
            ">;)",
            "Landroid/database/CursorWindow;"
        }
    .end annotation

    .line 147
    .local p0, "searchResults":Ljava/util/List;, "Ljava/util/List<Landroid/provider/SearchMediaResult;>;"
    new-instance v0, Landroid/database/CursorWindow;

    const-string v1, "search_media_cursor_window"

    invoke-direct {v0, v1}, Landroid/database/CursorWindow;-><init>(Ljava/lang/String;)V

    .line 148
    .local v0, "cursorWindow":Landroid/database/CursorWindow;
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/database/CursorWindow;->setNumColumns(I)Z

    .line 150
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_c
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_24

    .line 151
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/provider/SearchMediaResult;

    .line 152
    .local v2, "result":Landroid/provider/SearchMediaResult;
    if-nez v2, :cond_1b

    .line 153
    goto :goto_21

    .line 155
    :cond_1b
    invoke-virtual {v0}, Landroid/database/CursorWindow;->allocRow()Z

    .line 156
    invoke-static {v0, v1, v2}, Landroid/provider/SearchMediaResultPage;->writeToCursorWindow(Landroid/database/CursorWindow;ILandroid/provider/SearchMediaResult;)V

    .line 150
    .end local v2    # "result":Landroid/provider/SearchMediaResult;
    :goto_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 159
    .end local v1    # "i":I
    :cond_24
    return-object v0
.end method

.method private static blacklist convertToSearchMediaResultList(Landroid/database/CursorWindow;)Ljava/util/List;
    .registers 14
    .param p0, "window"    # Landroid/database/CursorWindow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/CursorWindow;",
            ")",
            "Ljava/util/List<",
            "Landroid/provider/SearchMediaResult;",
            ">;"
        }
    .end annotation

    .line 164
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 166
    .local v0, "searchResults":Ljava/util/List;, "Ljava/util/List<Landroid/provider/SearchMediaResult;>;"
    invoke-virtual {p0}, Landroid/database/CursorWindow;->getNumRows()I

    move-result v1

    .line 167
    .local v1, "numRowsInWindow":I
    const/4 v2, 0x0

    .local v2, "row":I
    :goto_a
    if-ge v2, v1, :cond_2b

    .line 168
    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/database/CursorWindow;->getLong(II)J

    move-result-wide v5

    .line 169
    .local v5, "id":J
    const/4 v3, 0x1

    invoke-virtual {p0, v2, v3}, Landroid/database/CursorWindow;->getLong(II)J

    move-result-wide v7

    .line 170
    .local v7, "dateTaken":J
    const/4 v3, 0x2

    invoke-virtual {p0, v2, v3}, Landroid/database/CursorWindow;->getDouble(II)D

    move-result-wide v9

    .line 171
    .local v9, "score":D
    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3}, Landroid/database/CursorWindow;->getLong(II)J

    move-result-wide v11

    .line 172
    .local v11, "mediaType":J
    new-instance v4, Landroid/provider/SearchMediaResult;

    invoke-direct/range {v4 .. v12}, Landroid/provider/SearchMediaResult;-><init>(JJDJ)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    .end local v5    # "id":J
    .end local v7    # "dateTaken":J
    .end local v9    # "score":D
    .end local v11    # "mediaType":J
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 175
    .end local v2    # "row":I
    :cond_2b
    return-object v0
.end method

.method private static blacklist writeToCursorWindow(Landroid/database/CursorWindow;ILandroid/provider/SearchMediaResult;)V
    .registers 6
    .param p0, "window"    # Landroid/database/CursorWindow;
    .param p1, "row"    # I
    .param p2, "searchMediaResult"    # Landroid/provider/SearchMediaResult;

    .line 187
    invoke-virtual {p2}, Landroid/provider/SearchMediaResult;->getId()J

    move-result-wide v0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, p1, v2}, Landroid/database/CursorWindow;->putLong(JII)Z

    .line 188
    invoke-virtual {p2}, Landroid/provider/SearchMediaResult;->getDateTaken()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, p1, v2}, Landroid/database/CursorWindow;->putLong(JII)Z

    .line 189
    invoke-virtual {p2}, Landroid/provider/SearchMediaResult;->getScore()D

    move-result-wide v0

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v1, p1, v2}, Landroid/database/CursorWindow;->putDouble(DII)Z

    .line 190
    invoke-virtual {p2}, Landroid/provider/SearchMediaResult;->getMediaType()J

    move-result-wide v0

    const/4 v2, 0x3

    invoke-virtual {p0, v0, v1, p1, v2}, Landroid/database/CursorWindow;->putLong(JII)Z

    .line 191
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 109
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getExtras()Landroid/os/Bundle;
    .registers 2

    .line 138
    iget-object v0, p0, Landroid/provider/SearchMediaResultPage;->mExtras:Landroid/os/Bundle;

    return-object v0
.end method

.method public blacklist getSearchId()Ljava/lang/String;
    .registers 2

    .line 128
    iget-object v0, p0, Landroid/provider/SearchMediaResultPage;->mSearchId:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getSearchResults()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/provider/SearchMediaResult;",
            ">;"
        }
    .end annotation

    .line 133
    iget-object v0, p0, Landroid/provider/SearchMediaResultPage;->mSearchResults:Ljava/util/List;

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 101
    iget-object v0, p0, Landroid/provider/SearchMediaResultPage;->mSearchId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 102
    iget-object v0, p0, Landroid/provider/SearchMediaResultPage;->mSearchResults:Ljava/util/List;

    invoke-static {v0}, Landroid/provider/SearchMediaResultPage;->convertToCursorWindow(Ljava/util/List;)Landroid/database/CursorWindow;

    move-result-object v0

    .line 103
    .local v0, "cursorWindow":Landroid/database/CursorWindow;
    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 104
    iget-object v1, p0, Landroid/provider/SearchMediaResultPage;->mExtras:Landroid/os/Bundle;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    .line 105
    return-void
.end method
