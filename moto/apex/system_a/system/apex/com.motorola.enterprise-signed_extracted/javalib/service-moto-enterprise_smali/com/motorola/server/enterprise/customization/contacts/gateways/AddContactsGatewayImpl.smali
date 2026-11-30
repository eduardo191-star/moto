.class public Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;
.super Ljava/lang/Object;
.source "AddContactsGatewayImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/customization/contacts/domain/interfaces/AddContactsGateway;


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "AddContactsGatewayImpl"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mManagedProfileContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 3

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;->mContext:Landroid/content/Context;

    .line 38
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedModeAwareContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;->mManagedProfileContext:Landroid/content/Context;

    return-void
.end method

.method private createContacts([Landroid/os/Bundle;)Z
    .registers 18

    move-object/from16 v0, p1

    .line 109
    const-string v1, "mimetype"

    const-string v2, "data1"

    const-string v3, "raw_contact_id"

    array-length v4, v0

    const/4 v5, 0x0

    :goto_a
    if-ge v5, v4, :cond_d9

    aget-object v6, v0, v5

    .line 110
    const-string v7, "display_name"

    invoke-virtual {v6, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 111
    const-string v8, "phone_number"

    invoke-virtual {v6, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 112
    const-string v9, "email"

    invoke-virtual {v6, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 113
    const-string v10, "phone_type"

    invoke-virtual {v6, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v10

    .line 114
    const-string v11, "is_starred"

    invoke-virtual {v6, v11}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    .line 116
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 118
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v12

    .line 121
    :try_start_35
    sget-object v13, Landroid/provider/ContactsContract$RawContacts;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v13}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v13

    const-string v14, "account_name"

    const-string v15, "Local Phone Account"

    .line 122
    invoke-virtual {v13, v14, v15}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v13

    const-string v14, "account_type"

    const-string v15, "Phone"

    .line 123
    invoke-virtual {v13, v14, v15}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v13

    const-string v14, "starred"

    .line 124
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v13, v14, v6}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v6

    const-string v13, "sync1"

    const-string v14, "com.motorola.server.enterprise.customization"

    .line 125
    invoke-virtual {v6, v13, v14}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v6

    .line 126
    invoke-virtual {v6}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v6

    .line 127
    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 129
    sget-object v6, Landroid/provider/ContactsContract$Data;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v6}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v13

    .line 130
    invoke-virtual {v13, v3, v12}, Landroid/content/ContentProviderOperation$Builder;->withValueBackReference(Ljava/lang/String;I)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v13

    .line 132
    invoke-virtual {v13, v2, v7}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v7

    const-string v13, "vnd.android.cursor.item/name"

    .line 134
    invoke-virtual {v7, v1, v13}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v7

    .line 136
    invoke-virtual {v7}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v7

    .line 137
    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 139
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_a1

    .line 140
    invoke-static {v6}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v7

    .line 141
    invoke-virtual {v7, v3, v12}, Landroid/content/ContentProviderOperation$Builder;->withValueBackReference(Ljava/lang/String;I)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v7

    .line 143
    invoke-virtual {v7, v2, v9}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v7

    const-string v9, "vnd.android.cursor.item/email_v2"

    .line 144
    invoke-virtual {v7, v1, v9}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v7

    .line 146
    invoke-virtual {v7}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v7

    .line 147
    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a1

    :catch_9f
    move-exception v0

    goto :goto_d1

    .line 150
    :cond_a1
    :goto_a1
    invoke-static {v6}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v6

    .line 151
    invoke-virtual {v6, v3, v12}, Landroid/content/ContentProviderOperation$Builder;->withValueBackReference(Ljava/lang/String;I)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v6

    .line 153
    invoke-virtual {v6, v2, v8}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v6

    const-string v7, "data2"

    .line 155
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 154
    invoke-virtual {v6, v7, v8}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v6

    const-string v7, "vnd.android.cursor.item/phone_v2"

    .line 156
    invoke-virtual {v6, v1, v7}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v6

    .line 158
    invoke-virtual {v6}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v6

    .line 159
    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 166
    invoke-direct/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const-string v7, "com.android.contacts"

    invoke-virtual {v6, v7, v11}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;
    :try_end_cd
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_cd} :catch_9f

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_a

    .line 170
    :goto_d1
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Failed to create contact: "

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_d9
    const/4 v0, 0x1

    return v0
.end method

.method private deleteAllContacts()Z
    .registers 10

    .line 177
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 178
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 179
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Landroid/provider/ContactsContract$RawContacts;->CONTENT_URI:Landroid/net/Uri;

    const-string v5, "com.motorola.server.enterprise.customization"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v5, 0x0

    const-string v6, "sync1=?"

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 183
    :goto_1d
    :try_start_1d
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_51

    .line 184
    const-string v4, "contact_id"

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 186
    sget-object v5, Landroid/provider/ContactsContract$RawContacts;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v5}, Landroid/content/ContentProviderOperation;->newDelete(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v5

    const-string v6, "contact_id = ?"

    .line 188
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 187
    invoke-virtual {v5, v6, v4}, Landroid/content/ContentProviderOperation$Builder;->withSelection(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v4

    .line 189
    invoke-virtual {v4}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v4

    .line 186
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :catchall_4d
    move-exception p0

    goto :goto_6a

    :catch_4f
    move-exception p0

    goto :goto_62

    .line 191
    :cond_51
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v4, "com.android.contacts"

    invoke-virtual {p0, v4, v0}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_5a} :catch_4f
    .catchall {:try_start_1d .. :try_end_5a} :catchall_4d

    .line 197
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 198
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    .line 194
    :goto_62
    :try_start_62
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v4, "Failed to delete all contacts: "

    invoke-direct {v0, v4, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
    :try_end_6a
    .catchall {:try_start_62 .. :try_end_6a} :catchall_4d

    .line 197
    :goto_6a
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 198
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 199
    throw p0
.end method

.method private getContentResolver()Landroid/content/ContentResolver;
    .registers 2

    .line 102
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;->mManagedProfileContext:Landroid/content/Context;

    if-eqz v0, :cond_9

    .line 103
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    return-object p0

    .line 105
    :cond_9
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    return-object p0
.end method

.method private isParamsValid([Landroid/os/Bundle;)Z
    .registers 9

    .line 55
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_8e

    aget-object v2, p1, v1

    .line 56
    const-string v3, "display_name"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 57
    const-string v4, "phone_number"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 58
    const-string v5, "email"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 59
    const-string v6, "phone_type"

    invoke-virtual {v2, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 61
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_86

    .line 65
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7e

    .line 69
    invoke-direct {p0, v2}, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;->isValidPhoneType(I)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_76

    .line 73
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x3c

    if-gt v2, v3, :cond_6e

    .line 77
    sget-object v2, Landroid/util/Patterns;->PHONE:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_66

    .line 81
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_63

    sget-object v2, Landroid/util/Patterns;->EMAIL_ADDRESS:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_5b

    goto :goto_63

    .line 82
    :cond_5b
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "Invalid Email format!"

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_63
    :goto_63
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 78
    :cond_66
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "Invalid character on Phone Number!"

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 74
    :cond_6e
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "Invalid Display Name size!"

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 70
    :cond_76
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "There is a empty phone type"

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 66
    :cond_7e
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "There is a empty phone number"

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 62
    :cond_86
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "There is a empty display name"

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8e
    const/4 p0, 0x1

    return p0
.end method

.method private isValidPhoneType(I)Ljava/lang/Boolean;
    .registers 2

    const/4 p0, 0x1

    if-eq p1, p0, :cond_16

    const/4 p0, 0x2

    if-eq p1, p0, :cond_16

    const/4 p0, 0x3

    if-eq p1, p0, :cond_16

    const/4 p0, 0x7

    if-eq p1, p0, :cond_16

    .line 96
    sget-object p0, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Invalid phone type"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    .line 94
    :cond_16
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0
.end method


# virtual methods
.method public execute([Landroid/os/Bundle;)Z
    .registers 4

    .line 44
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;->isParamsValid([Landroid/os/Bundle;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 48
    :cond_8
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;->deleteAllContacts()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 49
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;->createContacts([Landroid/os/Bundle;)Z

    move-result p0

    return p0

    :cond_13
    return v1
.end method
