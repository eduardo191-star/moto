.class public final Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$StructuredNameHandler;
.super Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final COLUMNS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 1
    const-string v0, "data5"

    .line 2
    .line 3
    const-string v1, "data3"

    .line 4
    .line 5
    const-string v2, "raw_contact_id"

    .line 6
    .line 7
    const-string v3, "name_raw_contact_id"

    .line 8
    .line 9
    const-string v4, "data2"

    .line 10
    .line 11
    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    sput-object v0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$StructuredNameHandler;->COLUMNS:[Ljava/lang/String;

    .line 16
    .line 17
    return-void
.end method


# virtual methods
.method public final addData(Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;Landroid/database/Cursor;)V
    .registers 7

    .line 1
    const-string p0, "raw_contact_id"

    .line 2
    .line 3
    invoke-static {p2, p0}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string v0, "name_raw_contact_id"

    .line 8
    .line 9
    invoke-static {p2, v0}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const-string v1, "data2"

    .line 14
    .line 15
    invoke-static {p2, v1}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    const-string v2, "data3"

    .line 20
    .line 21
    invoke-static {p2, v2}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    const-string v3, "data5"

    .line 26
    .line 27
    invoke-static {p2, v3}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p2

    .line 31
    iget-object p1, p1, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mBuilder:Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;

    .line 32
    .line 33
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 34
    .line 35
    .line 36
    move-result v3

    .line 37
    if-nez v3, :cond_53

    .line 38
    .line 39
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 40
    .line 41
    .line 42
    move-result v3

    .line 43
    if-nez v3, :cond_53

    .line 44
    .line 45
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result p0

    .line 49
    if-eqz p0, :cond_53

    .line 50
    .line 51
    if-eqz v1, :cond_3d

    .line 52
    .line 53
    const-string p0, "givenName"

    .line 54
    .line 55
    filled-new-array {v1}, [Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    invoke-virtual {p1, p0, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 60
    .line 61
    .line 62
    :cond_3d
    if-eqz v2, :cond_48

    .line 63
    .line 64
    const-string p0, "familyName"

    .line 65
    .line 66
    filled-new-array {v2}, [Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    invoke-virtual {p1, p0, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 71
    .line 72
    .line 73
    :cond_48
    if-eqz p2, :cond_53

    .line 74
    .line 75
    const-string p0, "middleName"

    .line 76
    .line 77
    filled-new-array {p2}, [Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p2

    .line 81
    invoke-virtual {p1, p0, p2}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 82
    .line 83
    .line 84
    :cond_53
    return-void
.end method

.method public final addNeededColumns(Ljava/util/Collection;)V
    .registers 2

    .line 1
    sget-object p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$StructuredNameHandler;->COLUMNS:[Ljava/lang/String;

    .line 2
    .line 3
    invoke-static {p1, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    return-void
.end method
