.class public final Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$EmailDataHandler;
.super Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final COLUMNS:[Ljava/lang/String;

.field public static final COLUMNS$1:[Ljava/lang/String;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 1

    .line 1
    const-string v0, "data1"

    .line 2
    .line 3
    filled-new-array {v0}, [Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$EmailDataHandler;->COLUMNS:[Ljava/lang/String;

    .line 8
    .line 9
    const-string v0, "data1"

    .line 10
    .line 11
    filled-new-array {v0}, [Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    sput-object v0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$EmailDataHandler;->COLUMNS$1:[Ljava/lang/String;

    .line 16
    .line 17
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/res/Resources;[Ljava/lang/String;I)V
    .registers 4

    .line 1
    iput p3, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$EmailDataHandler;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;-><init>(Landroid/content/res/Resources;[Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final addContactPointData(Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;Ljava/lang/String;Ljava/util/Map;)V
    .registers 4

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$EmailDataHandler;->$r8$classId:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_50

    .line 4
    .line 5
    .line 6
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    const-string p0, "data1"

    .line 10
    .line 11
    check-cast p3, Landroid/util/ArrayMap;

    .line 12
    .line 13
    invoke-virtual {p3, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    check-cast p0, Ljava/lang/String;

    .line 18
    .line 19
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 20
    .line 21
    .line 22
    move-result p3

    .line 23
    if-nez p3, :cond_29

    .line 24
    .line 25
    invoke-virtual {p1, p2}, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->getOrCreateContactPointBuilderHelper(Ljava/lang/String;)Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    iget-object p1, p1, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;->mBuilder:Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;

    .line 30
    .line 31
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    iget-object p1, p1, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;->mAddresses:Ljava/util/List;

    .line 38
    .line 39
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    :cond_29
    return-void

    .line 43
    :pswitch_2a
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    const-string p0, "data1"

    .line 47
    .line 48
    check-cast p3, Landroid/util/ArrayMap;

    .line 49
    .line 50
    invoke-virtual {p3, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    check-cast p0, Ljava/lang/String;

    .line 55
    .line 56
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 57
    .line 58
    .line 59
    move-result p3

    .line 60
    if-nez p3, :cond_4e

    .line 61
    .line 62
    invoke-virtual {p1, p2}, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->getOrCreateContactPointBuilderHelper(Ljava/lang/String;)Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    iget-object p1, p1, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;->mBuilder:Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;

    .line 67
    .line 68
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 72
    .line 73
    .line 74
    iget-object p1, p1, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;->mEmails:Ljava/util/List;

    .line 75
    .line 76
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 77
    .line 78
    .line 79
    :cond_4e
    return-void

    .line 80
    nop

    .line 81
    :pswitch_data_50
    .packed-switch 0x0
        :pswitch_2a
    .end packed-switch
.end method

.method public final getTypeLabel(Landroid/content/res/Resources;ILjava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$EmailDataHandler;->$r8$classId:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_1e

    .line 4
    .line 5
    .line 6
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    invoke-static {p1, p2, p3}, Landroid/provider/ContactsContract$CommonDataKinds$StructuredPostal;->getTypeLabel(Landroid/content/res/Resources;ILjava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0

    .line 18
    :pswitch_11
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    invoke-static {p1, p2, p3}, Landroid/provider/ContactsContract$CommonDataKinds$Email;->getTypeLabel(Landroid/content/res/Resources;ILjava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    return-object p0

    .line 30
    nop

    .line 31
    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method
