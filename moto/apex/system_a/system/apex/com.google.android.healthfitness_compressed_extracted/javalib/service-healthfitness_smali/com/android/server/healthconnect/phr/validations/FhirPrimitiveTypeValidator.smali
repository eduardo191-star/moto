.class public abstract Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final BASE64_BINARY_R4_PATTERN:Ljava/util/regex/Pattern;

.field public static final CANONICAL_R4_PATTERN:Ljava/util/regex/Pattern;

.field public static final CODE_R4_PATTERN:Ljava/util/regex/Pattern;

.field public static final DATE_R4_PATTERN:Ljava/util/regex/Pattern;

.field public static final DATE_TIME_R4_PATTERN:Ljava/util/regex/Pattern;

.field public static final ID_R4_PATTERN:Ljava/util/regex/Pattern;

.field public static final INSTANT_R4_PATTERN:Ljava/util/regex/Pattern;

.field public static final MARKDOWN_R4_PATTERN:Ljava/util/regex/Pattern;

.field public static final OID_R4_PATTERN:Ljava/util/regex/Pattern;

.field public static final STRING_R4_PATTERN:Ljava/util/regex/Pattern;

.field public static final TIME_R4_PATTERN:Ljava/util/regex/Pattern;

.field public static final URI_R4_PATTERN:Ljava/util/regex/Pattern;

.field public static final URL_R4_PATTERN:Ljava/util/regex/Pattern;

.field public static final UUID_R4_PATTERN:Ljava/util/regex/Pattern;

.field public static final sR4PrimitiveIntegerTypeToMinValueMap:Ljava/util/Map;

.field public static final sR4PrimitiveStringTypeToPatternMap:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->sR4PrimitiveIntegerTypeToMinValueMap:Ljava/util/Map;

    .line 7
    .line 8
    new-instance v0, Ljava/util/HashMap;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->sR4PrimitiveStringTypeToPatternMap:Ljava/util/Map;

    .line 14
    .line 15
    new-instance v0, Ljava/util/HashMap;

    .line 16
    .line 17
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 18
    .line 19
    .line 20
    const-string v0, "(\\s*([0-9a-zA-Z\\+\\=]){4}\\s*)+"

    .line 21
    .line 22
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    sput-object v0, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->BASE64_BINARY_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 27
    .line 28
    const-string v0, "\\S*"

    .line 29
    .line 30
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    sput-object v1, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->CANONICAL_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 35
    .line 36
    const-string v1, "[^\\s]+(\\s[^\\s]+)*"

    .line 37
    .line 38
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    sput-object v1, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->CODE_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 43
    .line 44
    const-string v1, "([0-9]([0-9]([0-9][1-9]|[1-9]0)|[1-9]00)|[1-9]000)(-(0[1-9]|1[0-2])(-(0[1-9]|[1-2][0-9]|3[0-1]))?)?"

    .line 45
    .line 46
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    sput-object v1, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->DATE_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 51
    .line 52
    const-string v1, "([0-9]([0-9]([0-9][1-9]|[1-9]0)|[1-9]00)|[1-9]000)(-(0[1-9]|1[0-2])(-(0[1-9]|[1-2][0-9]|3[0-1])(T([01][0-9]|2[0-3]):[0-5][0-9]:([0-5][0-9]|60)(\\.[0-9]+)?(Z|(\\+|-)((0[0-9]|1[0-3]):[0-5][0-9]|14:00)))?)?)?"

    .line 53
    .line 54
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    sput-object v1, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->DATE_TIME_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 59
    .line 60
    const-string v1, "[A-Za-z0-9\\-\\.]{1,64}"

    .line 61
    .line 62
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    sput-object v1, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->ID_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 67
    .line 68
    const-string v1, "([0-9]([0-9]([0-9][1-9]|[1-9]0)|[1-9]00)|[1-9]000)-(0[1-9]|1[0-2])-(0[1-9]|[1-2][0-9]|3[0-1])T([01][0-9]|2[0-3]):[0-5][0-9]:([0-5][0-9]|60)(\\.[0-9]+)?(Z|(\\+|-)((0[0-9]|1[0-3]):[0-5][0-9]|14:00))"

    .line 69
    .line 70
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    sput-object v1, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->INSTANT_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 75
    .line 76
    const-string v1, "\\s*(\\S|\\s)*"

    .line 77
    .line 78
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    sput-object v1, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->MARKDOWN_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 83
    .line 84
    const-string v1, "urn:oid:[0-2](\\.(0|[1-9][0-9]*))+"

    .line 85
    .line 86
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    sput-object v1, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->OID_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 91
    .line 92
    const-string v1, "[ \\r\\n\\t\\S]+"

    .line 93
    .line 94
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 95
    .line 96
    .line 97
    move-result-object v1

    .line 98
    sput-object v1, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->STRING_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 99
    .line 100
    const-string v1, "([01][0-9]|2[0-3]):[0-5][0-9]:([0-5][0-9]|60)(\\.[0-9]+)?"

    .line 101
    .line 102
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 103
    .line 104
    .line 105
    move-result-object v1

    .line 106
    sput-object v1, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->TIME_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 107
    .line 108
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    sput-object v1, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->URI_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 113
    .line 114
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 115
    .line 116
    .line 117
    move-result-object v0

    .line 118
    sput-object v0, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->URL_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 119
    .line 120
    const-string v0, "urn:uuid:[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}"

    .line 121
    .line 122
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    sput-object v0, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->UUID_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 127
    .line 128
    const-string v5, "style"

    .line 129
    .line 130
    const-string v6, "title"

    .line 131
    .line 132
    const-string v1, "class"

    .line 133
    .line 134
    const-string v2, "dir"

    .line 135
    .line 136
    const-string v3, "id"

    .line 137
    .line 138
    const-string v4, "lang"

    .line 139
    .line 140
    invoke-static/range {v1 .. v6}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    .line 141
    .line 142
    .line 143
    const-string v0, "charoff"

    .line 144
    .line 145
    const-string v1, "valign"

    .line 146
    .line 147
    const-string v2, "align"

    .line 148
    .line 149
    const-string v3, "char"

    .line 150
    .line 151
    invoke-static {v2, v3, v0, v1}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    const-string v1, "span"

    .line 156
    .line 157
    const-string v2, "width"

    .line 158
    .line 159
    invoke-static {v1, v2}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    .line 160
    .line 161
    .line 162
    move-result-object v1

    .line 163
    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 164
    .line 165
    .line 166
    move-result-object v1

    .line 167
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 168
    .line 169
    .line 170
    move-result-object v0

    .line 171
    invoke-static {v1, v0}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    .line 172
    .line 173
    .line 174
    move-result-object v0

    .line 175
    invoke-static {}, Ljava/util/stream/Collectors;->toUnmodifiableSet()Ljava/util/stream/Collector;

    .line 176
    .line 177
    .line 178
    move-result-object v1

    .line 179
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    check-cast v0, Ljava/util/Set;

    .line 184
    .line 185
    const-string v0, "href"

    .line 186
    .line 187
    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    .line 188
    .line 189
    .line 190
    move-result-object v0

    .line 191
    const-string v1, "longdesc"

    .line 192
    .line 193
    const-string v2, "src"

    .line 194
    .line 195
    invoke-static {v1, v2}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    .line 196
    .line 197
    .line 198
    move-result-object v1

    .line 199
    const-string v2, "a"

    .line 200
    .line 201
    const-string v3, "img"

    .line 202
    .line 203
    invoke-static {v2, v0, v3, v1}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 204
    .line 205
    .line 206
    const-string v11, "oklab"

    .line 207
    .line 208
    const-string v12, "oklch"

    .line 209
    .line 210
    const-string v4, "rgb"

    .line 211
    .line 212
    const-string v5, "rgba"

    .line 213
    .line 214
    const-string v6, "hsl"

    .line 215
    .line 216
    const-string v7, "hsla"

    .line 217
    .line 218
    const-string v8, "hwb"

    .line 219
    .line 220
    const-string v9, "lab"

    .line 221
    .line 222
    const-string v10, "lch"

    .line 223
    .line 224
    invoke-static/range {v4 .. v12}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 225
    .line 226
    .line 227
    const-string v0, "([a-zA-Z]*)\\("

    .line 228
    .line 229
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 230
    .line 231
    .line 232
    const-string v0, "\\\\0{0,5}28(?: |(?![0-9a-fA-F]))"

    .line 233
    .line 234
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 235
    .line 236
    .line 237
    return-void
.end method

.method public static declared-synchronized populateR4PrimitiveStringTypeToPatternMap()V
    .registers 4

    .line 1
    const-class v0, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    sget-object v1, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->sR4PrimitiveStringTypeToPatternMap:Ljava/util/Map;

    .line 5
    .line 6
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    .line 7
    .line 8
    .line 9
    move-result v2
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_71

    .line 10
    if-nez v2, :cond_d

    .line 11
    .line 12
    monitor-exit v0

    .line 13
    return-void

    .line 14
    :cond_d
    :try_start_d
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_BASE64_BINARY:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 15
    .line 16
    sget-object v3, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->BASE64_BINARY_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 17
    .line 18
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_CANONICAL:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 22
    .line 23
    sget-object v3, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->CANONICAL_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 24
    .line 25
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_CODE:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 29
    .line 30
    sget-object v3, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->CODE_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 31
    .line 32
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_DATE:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 36
    .line 37
    sget-object v3, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->DATE_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 38
    .line 39
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_DATE_TIME:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 43
    .line 44
    sget-object v3, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->DATE_TIME_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 45
    .line 46
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_ID:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 50
    .line 51
    sget-object v3, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->ID_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 52
    .line 53
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_INSTANT:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 57
    .line 58
    sget-object v3, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->INSTANT_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 59
    .line 60
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_MARKDOWN:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 64
    .line 65
    sget-object v3, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->MARKDOWN_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 66
    .line 67
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_OID:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 71
    .line 72
    sget-object v3, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->OID_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 73
    .line 74
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_STRING:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 78
    .line 79
    sget-object v3, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->STRING_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 80
    .line 81
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_TIME:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 85
    .line 86
    sget-object v3, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->TIME_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 87
    .line 88
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_URI:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 92
    .line 93
    sget-object v3, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->URI_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 94
    .line 95
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_URL:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 99
    .line 100
    sget-object v3, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->URL_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 101
    .line 102
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    sget-object v2, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_UUID:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 106
    .line 107
    sget-object v3, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->UUID_R4_PATTERN:Ljava/util/regex/Pattern;

    .line 108
    .line 109
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6f
    .catchall {:try_start_d .. :try_end_6f} :catchall_71

    .line 110
    .line 111
    .line 112
    monitor-exit v0

    .line 113
    return-void

    .line 114
    :catchall_71
    move-exception v1

    .line 115
    :try_start_72
    monitor-exit v0
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_71

    .line 116
    throw v1
.end method
