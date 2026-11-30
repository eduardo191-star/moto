.class public final Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;
.super Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final COLUMNS:[Ljava/lang/String;

.field public static final COLUMNS$1:[Ljava/lang/String;


# instance fields
.field public final synthetic $r8$classId:I

.field public mResources:Ljava/lang/Object;


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 3

    .line 1
    const-string v0, "data5"

    .line 2
    .line 3
    const-string v1, "data1"

    .line 4
    .line 5
    const-string v2, "data4"

    .line 6
    .line 7
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    sput-object v0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;->COLUMNS$1:[Ljava/lang/String;

    .line 12
    .line 13
    const-string v0, "data2"

    .line 14
    .line 15
    const-string v1, "data3"

    .line 16
    .line 17
    const-string v2, "data1"

    .line 18
    .line 19
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    sput-object v0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;->COLUMNS:[Ljava/lang/String;

    .line 24
    .line 25
    return-void
.end method

.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;->$r8$classId:I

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
    .registers 6

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_80

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;->mResources:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p0, Ljava/lang/StringBuilder;

    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 12
    .line 13
    .line 14
    :goto_d
    const/4 v1, 0x3

    .line 15
    if-ge v0, v1, :cond_2f

    .line 16
    .line 17
    sget-object v1, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;->COLUMNS$1:[Ljava/lang/String;

    .line 18
    .line 19
    aget-object v1, v1, v0

    .line 20
    .line 21
    invoke-static {p2, v1}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-nez v2, :cond_2c

    .line 30
    .line 31
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    if-eqz v2, :cond_29

    .line 36
    .line 37
    const-string v2, ", "

    .line 38
    .line 39
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    :cond_29
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    :cond_2c
    add-int/lit8 v0, v0, 0x1

    .line 46
    .line 47
    goto :goto_d

    .line 48
    :cond_2f
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    .line 49
    .line 50
    .line 51
    move-result p2

    .line 52
    if-lez p2, :cond_40

    .line 53
    .line 54
    iget-object p1, p1, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mBuilder:Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;

    .line 55
    .line 56
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    iget-object p1, p1, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAffiliations:Ljava/util/List;

    .line 61
    .line 62
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    :cond_40
    return-void

    .line 66
    :pswitch_41
    const-string v0, "data1"

    .line 67
    .line 68
    invoke-static {p2, v0}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    if-eqz v1, :cond_75

    .line 77
    .line 78
    const-string v0, "data2"

    .line 79
    .line 80
    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 81
    .line 82
    .line 83
    move-result v0

    .line 84
    const/4 v1, -0x1

    .line 85
    if-ne v0, v1, :cond_58

    .line 86
    .line 87
    const/4 v0, 0x0

    .line 88
    goto :goto_5c

    .line 89
    :cond_58
    invoke-interface {p2, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 90
    .line 91
    .line 92
    move-result v0

    .line 93
    :goto_5c
    const-string v1, "data3"

    .line 94
    .line 95
    invoke-static {p2, v1}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object p2

    .line 99
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;->mResources:Ljava/lang/Object;

    .line 100
    .line 101
    check-cast p0, Landroid/content/res/Resources;

    .line 102
    .line 103
    invoke-static {p0, v0, p2}, Landroid/provider/ContactsContract$CommonDataKinds$Relation;->getTypeLabel(Landroid/content/res/Resources;ILjava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 112
    .line 113
    .line 114
    move-result p0

    .line 115
    if-eqz p0, :cond_75

    .line 116
    .line 117
    goto :goto_7f

    .line 118
    :cond_75
    iget-object p0, p1, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mBuilder:Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;

    .line 119
    .line 120
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mRelations:Ljava/util/List;

    .line 121
    .line 122
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    .line 127
    .line 128
    :goto_7f
    return-void

    .line 129
    :pswitch_data_80
    .packed-switch 0x0
        :pswitch_41
    .end packed-switch
.end method

.method public final addNeededColumns(Ljava/util/Collection;)V
    .registers 4

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;->$r8$classId:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_2a

    .line 4
    .line 5
    .line 6
    const/4 p0, 0x0

    .line 7
    :goto_6
    const/4 v0, 0x3

    .line 8
    if-ge p0, v0, :cond_16

    .line 9
    .line 10
    sget-object v0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;->COLUMNS$1:[Ljava/lang/String;

    .line 11
    .line 12
    aget-object v0, v0, p0

    .line 13
    .line 14
    move-object v1, p1

    .line 15
    check-cast v1, Landroid/util/ArraySet;

    .line 16
    .line 17
    invoke-virtual {v1, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    add-int/lit8 p0, p0, 0x1

    .line 21
    .line 22
    goto :goto_6

    .line 23
    :cond_16
    return-void

    .line 24
    :pswitch_17
    const/4 p0, 0x0

    .line 25
    :goto_18
    const/4 v0, 0x3

    .line 26
    if-ge p0, v0, :cond_28

    .line 27
    .line 28
    sget-object v0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;->COLUMNS:[Ljava/lang/String;

    .line 29
    .line 30
    aget-object v0, v0, p0

    .line 31
    .line 32
    move-object v1, p1

    .line 33
    check-cast v1, Landroid/util/ArraySet;

    .line 34
    .line 35
    invoke-virtual {v1, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    add-int/lit8 p0, p0, 0x1

    .line 39
    .line 40
    goto :goto_18

    .line 41
    :cond_28
    return-void

    .line 42
    nop

    .line 43
    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_17
    .end packed-switch
.end method
