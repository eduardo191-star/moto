.class public final Lcom/android/server/uwb/secure/iso7816/StatusWord;
.super Ljava/lang/Object;
.source "StatusWord.java"


# static fields
.field public static final ALL_KNOWN_STATUS_WORDS:Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;

.field private static final STATUS_WORD_MAP:Ljava/util/Map;

.field public static final SW_APPLET_SELECT_FAILED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_CARD_MANAGER_LOCKED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_CLA_NOT_SUPPORTED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_COMMAND_NOT_ALLOWED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_CONDITIONS_NOT_SATISFIED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_DATA_NOT_FOUND:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_FILE_ALREADY_EXISTS:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_FILE_INVALID:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_FILE_NOT_FOUND:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_FUNCTION_NOT_SUPPORTED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_ICA_ALREADY_EXISTS:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_INCORRECT_P1P2:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_INS_NOT_SUPPORTED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_NC_INCONSISTENT_WITH_TLV:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_NOT_ENOUGH_MEMORY:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_NO_SPECIFIC_DIAGNOSTIC:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_RECORD_NOT_FOUND:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_REFERENCE_DATA_NOT_USABLE:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_REQUESTED_ELEMENTS_NOT_AVAILABLE:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_RESPONSE_BYTES_STILL_AVAILABLE:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_SECURITY_STATUS_NOT_SATISFIED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_UNKNOWN_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_VERIFY_FAILED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_WARNING_MORE_DATA:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_WARNING_NO_INFO_GIVEN:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_WARNING_STATE_UNCHANGED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_WRONG_DATA:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_WRONG_LE:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_WRONG_LENGTH:Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field public static final SW_WRONG_P1P2:Lcom/android/server/uwb/secure/iso7816/StatusWord;


# instance fields
.field private final mMessage:Ljava/lang/String;

.field private final mStatusWord:I


# direct methods
.method static constructor <clinit>()V
    .registers 35

    .line 32
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const v1, 0x9000

    const-string v2, "no error"

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 35
    new-instance v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v2, 0x6100

    const-string v3, "Response bytes still available"

    invoke-direct {v1, v2, v3}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_RESPONSE_BYTES_STILL_AVAILABLE:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 38
    new-instance v2, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v3, 0x6200

    const-string v4, "Warning: State unchanged"

    invoke-direct {v2, v3, v4}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v2, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_WARNING_STATE_UNCHANGED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 41
    new-instance v3, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v4, 0x6283

    const-string v5, "Warning: Card Manager is locked"

    invoke-direct {v3, v4, v5}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v3, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_CARD_MANAGER_LOCKED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 44
    new-instance v4, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v5, 0x6300

    const-string v6, "Warning: State changed (no information given)"

    invoke-direct {v4, v5, v6}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v4, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_WARNING_NO_INFO_GIVEN:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 47
    new-instance v5, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v6, 0x6310

    const-string v7, "more data"

    invoke-direct {v5, v6, v7}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v5, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_WARNING_MORE_DATA:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 50
    new-instance v8, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v6, 0x63c0

    const-string v7, "PIN authentication failed."

    invoke-direct {v8, v6, v7}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v8, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_VERIFY_FAILED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 53
    new-instance v9, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v6, 0x6400

    const-string v7, "No specific diagnostic"

    invoke-direct {v9, v6, v7}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v9, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_SPECIFIC_DIAGNOSTIC:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 56
    new-instance v10, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v6, 0x6402

    const-string v7, "Requested elements not available"

    invoke-direct {v10, v6, v7}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v10, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_REQUESTED_ELEMENTS_NOT_AVAILABLE:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 59
    new-instance v11, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v6, 0x6409

    const-string v7, "ICA Already Exists"

    invoke-direct {v11, v6, v7}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v11, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_ICA_ALREADY_EXISTS:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 62
    new-instance v12, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v6, 0x6700

    const-string v7, "Wrong length"

    invoke-direct {v12, v6, v7}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v12, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_WRONG_LENGTH:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 65
    new-instance v13, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v6, 0x6982

    const-string v7, "Security status not satisfied"

    invoke-direct {v13, v6, v7}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v13, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_SECURITY_STATUS_NOT_SATISFIED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 68
    new-instance v14, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v6, 0x6983

    const-string v7, "File invalid"

    invoke-direct {v14, v6, v7}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v14, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_FILE_INVALID:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 71
    new-instance v15, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v6, 0x6984

    const-string v7, "Reference data not usable"

    invoke-direct {v15, v6, v7}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v15, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_REFERENCE_DATA_NOT_USABLE:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 74
    new-instance v6, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6985

    move-object/from16 v33, v0

    const-string v0, "Conditions of use not satisfied"

    invoke-direct {v6, v7, v0}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v6, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_CONDITIONS_NOT_SATISFIED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 77
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6986

    move-object/from16 v34, v1

    const-string v1, "Command not allowed"

    invoke-direct {v0, v7, v1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_COMMAND_NOT_ALLOWED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 80
    new-instance v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6999

    move-object/from16 v17, v0

    const-string v0, "Applet selection failed"

    invoke-direct {v1, v7, v0}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_APPLET_SELECT_FAILED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 83
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6a80

    move-object/from16 v18, v1

    const-string v1, "Wrong data"

    invoke-direct {v0, v7, v1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_WRONG_DATA:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 86
    new-instance v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6a81

    move-object/from16 v19, v0

    const-string v0, "Function not supported"

    invoke-direct {v1, v7, v0}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_FUNCTION_NOT_SUPPORTED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 89
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6a82

    move-object/from16 v20, v1

    const-string v1, "File not found"

    invoke-direct {v0, v7, v1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_FILE_NOT_FOUND:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 92
    new-instance v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6a83

    move-object/from16 v21, v0

    const-string v0, "Record not found"

    invoke-direct {v1, v7, v0}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_RECORD_NOT_FOUND:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 95
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6a84

    move-object/from16 v22, v1

    const-string v1, "Not enough memory"

    invoke-direct {v0, v7, v1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NOT_ENOUGH_MEMORY:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 98
    new-instance v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6a85

    move-object/from16 v23, v0

    const-string v0, "Nc inconsistent with TLV structure"

    invoke-direct {v1, v7, v0}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NC_INCONSISTENT_WITH_TLV:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 101
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6a86

    move-object/from16 v24, v1

    const-string v1, "Incorrect P1 or P2"

    invoke-direct {v0, v7, v1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_INCORRECT_P1P2:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 104
    new-instance v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6a88

    move-object/from16 v25, v0

    const-string v0, "Referenced data not found"

    invoke-direct {v1, v7, v0}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_DATA_NOT_FOUND:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 107
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6a89

    move-object/from16 v26, v1

    const-string v1, "File already exists"

    invoke-direct {v0, v7, v1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_FILE_ALREADY_EXISTS:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 110
    new-instance v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6b00

    move-object/from16 v27, v0

    const-string v0, "Wrong P1 or P2"

    invoke-direct {v1, v7, v0}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_WRONG_P1P2:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 113
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6c00

    move-object/from16 v28, v1

    const-string v1, "Wrong Le"

    invoke-direct {v0, v7, v1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_WRONG_LE:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 116
    new-instance v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6d00

    move-object/from16 v29, v0

    const-string v0, "Instruction not supported or invalid"

    invoke-direct {v1, v7, v0}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_INS_NOT_SUPPORTED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 119
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6e00

    move-object/from16 v30, v1

    const-string v1, "Class not supported"

    invoke-direct {v0, v7, v1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_CLA_NOT_SUPPORTED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 122
    new-instance v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/16 v7, 0x6f00

    move-object/from16 v31, v0

    const-string v0, "Unknown error (no precise diagnosis)"

    invoke-direct {v1, v7, v0}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_UNKNOWN_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    move-object/from16 v32, v1

    move-object/from16 v16, v6

    .line 127
    filled-new-array/range {v8 .. v32}, [Lcom/android/server/uwb/secure/iso7816/StatusWord;

    move-result-object v6

    move-object/from16 v0, v33

    move-object/from16 v1, v34

    .line 128
    invoke-static/range {v0 .. v6}, Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/Object;)Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->ALL_KNOWN_STATUS_WORDS:Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;

    .line 172
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 173
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;->iterator()Lcom/android/x/uwb/com/google/common/collect/UnmodifiableIterator;

    move-result-object v0

    :goto_197
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1ad

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 174
    iget v3, v2, Lcom/android/server/uwb/secure/iso7816/StatusWord;->mStatusWord:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_197

    .line 176
    :cond_1ad
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->STATUS_WORD_MAP:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(ILjava/lang/String;)V
    .registers 3

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 180
    iput p1, p0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->mStatusWord:I

    .line 181
    iput-object p2, p0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->mMessage:Ljava/lang/String;

    return-void
.end method

.method public static areAllKnown(Ljava/lang/Iterable;)Z
    .registers 2

    .line 227
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 228
    invoke-virtual {v0}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->isKnown()Z

    move-result v0

    if-nez v0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_18
    const/4 p0, 0x1

    return p0
.end method

.method public static fromInt(I)Lcom/android/server/uwb/secure/iso7816/StatusWord;
    .registers 3

    shr-int/lit8 v0, p0, 0x10

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    .line 186
    :goto_7
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 187
    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->STATUS_WORD_MAP:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    if-eqz v0, :cond_19

    return-object v0

    .line 191
    :cond_19
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const-string v1, "Unknown status word"

    invoke-direct {v0, p0, v1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;-><init>(ILjava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_16

    .line 242
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    if-eq v1, v2, :cond_c

    goto :goto_16

    .line 246
    :cond_c
    check-cast p1, Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 247
    iget p1, p1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->mStatusWord:I

    iget p0, p0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->mStatusWord:I

    if-ne p1, p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    :goto_16
    return v0
.end method

.method public hashCode()I
    .registers 1

    .line 252
    iget p0, p0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->mStatusWord:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/base/Objects;->hashCode([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isKnown()Z
    .registers 2

    .line 220
    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->ALL_KNOWN_STATUS_WORDS:Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;

    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/common/collect/ImmutableCollection;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public toBytes()[B
    .registers 2

    .line 198
    iget v0, p0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->mStatusWord:I

    shr-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkState(Z)V

    .line 199
    iget p0, p0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->mStatusWord:I

    int-to-short p0, p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/primitives/Shorts;->toByteArray(S)[B

    move-result-object p0

    return-object p0
.end method

.method public toInt()I
    .registers 1

    .line 206
    iget p0, p0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->mStatusWord:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 237
    iget v0, p0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->mStatusWord:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->mMessage:Ljava/lang/String;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "\'%04X\': %s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
