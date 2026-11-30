.class public final Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$NoteDataHandler;
.super Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final synthetic $r8$classId:I

.field public mColumn:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$NoteDataHandler;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final addData(Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;Landroid/database/Cursor;)V
    .registers 5

    .line 1
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$NoteDataHandler;->mColumn:Ljava/lang/String;

    .line 5
    .line 6
    invoke-static {p2, v0}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p2

    .line 10
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-nez v0, :cond_34

    .line 15
    .line 16
    iget p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$NoteDataHandler;->$r8$classId:I

    .line 17
    .line 18
    packed-switch p0, :pswitch_data_36

    .line 19
    .line 20
    .line 21
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    iget-object p0, p1, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mBuilder:Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;

    .line 25
    .line 26
    iget-object p1, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAdditionalNameTypes:Ljava/util/List;

    .line 27
    .line 28
    const-wide/16 v0, 0x1

    .line 29
    .line 30
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAdditionalNames:Ljava/util/List;

    .line 38
    .line 39
    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    goto :goto_34

    .line 43
    :pswitch_2a
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    iget-object p0, p1, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mBuilder:Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;

    .line 47
    .line 48
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mNotes:Ljava/util/List;

    .line 49
    .line 50
    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    :cond_34
    :goto_34
    return-void

    .line 54
    nop

    .line 55
    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_2a
    .end packed-switch
.end method

.method public final addNeededColumns(Ljava/util/Collection;)V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$NoteDataHandler;->mColumn:Ljava/lang/String;

    .line 2
    .line 3
    check-cast p1, Landroid/util/ArraySet;

    .line 4
    .line 5
    invoke-virtual {p1, p0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    return-void
.end method
