.class public final Landroid/app/appsearch/SetSchemaRequest$Builder;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/appsearch/SetSchemaRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# static fields
.field private static final blacklist DEFAULT_VERSION:I = 0x1


# instance fields
.field private blacklist mBuilt:Z

.field private blacklist mForceOverride:Z

.field private blacklist mMigrators:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/app/appsearch/Migrator;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mPubliclyVisibleSchemas:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/app/appsearch/PackageIdentifier;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mSchemaVisibleToConfigs:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Landroid/app/appsearch/SchemaVisibilityConfig;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mSchemas:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/app/appsearch/AppSearchSchema;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mSchemasNotDisplayedBySystem:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mSchemasVisibleToPackages:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Landroid/app/appsearch/PackageIdentifier;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mSchemasVisibleToPermissions:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private blacklist mSchemasWipeoutAccountPropertyPaths:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mVersion:I


# direct methods
.method public constructor whitelist <init>()V
    .registers 3

    .line 289
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 290
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemas:Landroid/util/ArrayMap;

    .line 291
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasNotDisplayedBySystem:Landroid/util/ArraySet;

    .line 292
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPackages:Landroid/util/ArrayMap;

    .line 293
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPermissions:Landroid/util/ArrayMap;

    .line 294
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mPubliclyVisibleSchemas:Landroid/util/ArrayMap;

    .line 295
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemaVisibleToConfigs:Landroid/util/ArrayMap;

    .line 296
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasWipeoutAccountPropertyPaths:Landroid/util/ArrayMap;

    .line 297
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mMigrators:Landroid/util/ArrayMap;

    const/4 v0, 0x0

    .line 298
    iput-boolean v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mForceOverride:Z

    const/4 v1, 0x1

    .line 299
    iput v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mVersion:I

    .line 300
    iput-boolean v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mBuilt:Z

    return-void
.end method

.method public constructor whitelist <init>(Landroid/app/appsearch/SetSchemaRequest;)V
    .registers 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/util/ArrayMap;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemas:Landroid/util/ArrayMap;

    .line 10
    .line 11
    new-instance v0, Landroid/util/ArraySet;

    .line 12
    .line 13
    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasNotDisplayedBySystem:Landroid/util/ArraySet;

    .line 17
    .line 18
    new-instance v0, Landroid/util/ArrayMap;

    .line 19
    .line 20
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPackages:Landroid/util/ArrayMap;

    .line 24
    .line 25
    new-instance v0, Landroid/util/ArrayMap;

    .line 26
    .line 27
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPermissions:Landroid/util/ArrayMap;

    .line 31
    .line 32
    new-instance v0, Landroid/util/ArrayMap;

    .line 33
    .line 34
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 35
    .line 36
    .line 37
    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mPubliclyVisibleSchemas:Landroid/util/ArrayMap;

    .line 38
    .line 39
    new-instance v0, Landroid/util/ArrayMap;

    .line 40
    .line 41
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 42
    .line 43
    .line 44
    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemaVisibleToConfigs:Landroid/util/ArrayMap;

    .line 45
    .line 46
    new-instance v0, Landroid/util/ArrayMap;

    .line 47
    .line 48
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 49
    .line 50
    .line 51
    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasWipeoutAccountPropertyPaths:Landroid/util/ArrayMap;

    .line 52
    .line 53
    new-instance v0, Landroid/util/ArrayMap;

    .line 54
    .line 55
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 56
    .line 57
    .line 58
    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mMigrators:Landroid/util/ArrayMap;

    .line 59
    .line 60
    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mForceOverride:Z

    .line 62
    .line 63
    const/4 v1, 0x1

    .line 64
    iput v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mVersion:I

    .line 65
    .line 66
    iput-boolean v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mBuilt:Z

    .line 67
    .line 68
    invoke-static {p1}, Landroid/app/appsearch/SetSchemaRequest;->-$$Nest$fgetmSchemas(Landroid/app/appsearch/SetSchemaRequest;)Ljava/util/Set;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    :goto_4b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 77
    .line 78
    .line 79
    move-result v1

    .line 80
    if-eqz v1, :cond_61

    .line 81
    .line 82
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v1

    .line 86
    check-cast v1, Landroid/app/appsearch/AppSearchSchema;

    .line 87
    .line 88
    iget-object v2, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemas:Landroid/util/ArrayMap;

    .line 89
    .line 90
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchSchema;->getSchemaType()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v3

    .line 94
    invoke-virtual {v2, v3, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    goto :goto_4b

    .line 98
    :cond_61
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasNotDisplayedBySystem:Landroid/util/ArraySet;

    .line 99
    .line 100
    invoke-static {p1}, Landroid/app/appsearch/SetSchemaRequest;->-$$Nest$fgetmSchemasNotDisplayedBySystem(Landroid/app/appsearch/SetSchemaRequest;)Ljava/util/Set;

    .line 101
    .line 102
    .line 103
    move-result-object v1

    .line 104
    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 105
    .line 106
    .line 107
    invoke-static {p1}, Landroid/app/appsearch/SetSchemaRequest;->-$$Nest$fgetmSchemasVisibleToPackages(Landroid/app/appsearch/SetSchemaRequest;)Ljava/util/Map;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    :goto_76
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 120
    .line 121
    .line 122
    move-result v1

    .line 123
    if-eqz v1, :cond_99

    .line 124
    .line 125
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object v1

    .line 129
    check-cast v1, Ljava/util/Map$Entry;

    .line 130
    .line 131
    iget-object v2, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPackages:Landroid/util/ArrayMap;

    .line 132
    .line 133
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object v3

    .line 137
    check-cast v3, Ljava/lang/String;

    .line 138
    .line 139
    new-instance v4, Landroid/util/ArraySet;

    .line 140
    .line 141
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    move-result-object v1

    .line 145
    check-cast v1, Ljava/util/Collection;

    .line 146
    .line 147
    invoke-direct {v4, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 148
    .line 149
    .line 150
    invoke-virtual {v2, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    goto :goto_76

    .line 154
    :cond_99
    invoke-static {p1}, Landroid/app/appsearch/SetSchemaRequest;->-$$Nest$fgetmSchemasVisibleToPermissions(Landroid/app/appsearch/SetSchemaRequest;)Ljava/util/Map;

    .line 155
    .line 156
    .line 157
    move-result-object v0

    .line 158
    invoke-static {v0}, Landroid/app/appsearch/SetSchemaRequest;->-$$Nest$smdeepCopy(Ljava/util/Map;)Landroid/util/ArrayMap;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPermissions:Landroid/util/ArrayMap;

    .line 163
    .line 164
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mPubliclyVisibleSchemas:Landroid/util/ArrayMap;

    .line 165
    .line 166
    invoke-static {p1}, Landroid/app/appsearch/SetSchemaRequest;->-$$Nest$fgetmPubliclyVisibleSchemas(Landroid/app/appsearch/SetSchemaRequest;)Ljava/util/Map;

    .line 167
    .line 168
    .line 169
    move-result-object v1

    .line 170
    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    .line 171
    .line 172
    .line 173
    invoke-static {p1}, Landroid/app/appsearch/SetSchemaRequest;->-$$Nest$fgetmSchemasVisibleToConfigs(Landroid/app/appsearch/SetSchemaRequest;)Ljava/util/Map;

    .line 174
    .line 175
    .line 176
    move-result-object v0

    .line 177
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 178
    .line 179
    .line 180
    move-result-object v0

    .line 181
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 182
    .line 183
    .line 184
    move-result-object v0

    .line 185
    :goto_b8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 186
    .line 187
    .line 188
    move-result v1

    .line 189
    if-eqz v1, :cond_db

    .line 190
    .line 191
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    move-result-object v1

    .line 195
    check-cast v1, Ljava/util/Map$Entry;

    .line 196
    .line 197
    iget-object v2, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemaVisibleToConfigs:Landroid/util/ArrayMap;

    .line 198
    .line 199
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object v3

    .line 203
    check-cast v3, Ljava/lang/String;

    .line 204
    .line 205
    new-instance v4, Landroid/util/ArraySet;

    .line 206
    .line 207
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 208
    .line 209
    .line 210
    move-result-object v1

    .line 211
    check-cast v1, Ljava/util/Collection;

    .line 212
    .line 213
    invoke-direct {v4, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 214
    .line 215
    .line 216
    invoke-virtual {v2, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    goto :goto_b8

    .line 220
    :cond_db
    invoke-static {p1}, Landroid/app/appsearch/SetSchemaRequest;->-$$Nest$fgetmSchemasWipeoutAccountPropertyPaths(Landroid/app/appsearch/SetSchemaRequest;)Ljava/util/Map;

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 225
    .line 226
    .line 227
    move-result-object v0

    .line 228
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 229
    .line 230
    .line 231
    move-result-object v0

    .line 232
    :goto_e7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 233
    .line 234
    .line 235
    move-result v1

    .line 236
    if-eqz v1, :cond_10a

    .line 237
    .line 238
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 239
    .line 240
    .line 241
    move-result-object v1

    .line 242
    check-cast v1, Ljava/util/Map$Entry;

    .line 243
    .line 244
    iget-object v2, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasWipeoutAccountPropertyPaths:Landroid/util/ArrayMap;

    .line 245
    .line 246
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 247
    .line 248
    .line 249
    move-result-object v3

    .line 250
    check-cast v3, Ljava/lang/String;

    .line 251
    .line 252
    new-instance v4, Landroid/util/ArraySet;

    .line 253
    .line 254
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 255
    .line 256
    .line 257
    move-result-object v1

    .line 258
    check-cast v1, Ljava/util/Collection;

    .line 259
    .line 260
    invoke-direct {v4, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 261
    .line 262
    .line 263
    invoke-virtual {v2, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    .line 265
    .line 266
    goto :goto_e7

    .line 267
    :cond_10a
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mMigrators:Landroid/util/ArrayMap;

    .line 268
    .line 269
    invoke-static {p1}, Landroid/app/appsearch/SetSchemaRequest;->-$$Nest$fgetmMigrators(Landroid/app/appsearch/SetSchemaRequest;)Ljava/util/Map;

    .line 270
    .line 271
    .line 272
    move-result-object v1

    .line 273
    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    .line 274
    .line 275
    .line 276
    invoke-static {p1}, Landroid/app/appsearch/SetSchemaRequest;->-$$Nest$fgetmForceOverride(Landroid/app/appsearch/SetSchemaRequest;)Z

    .line 277
    .line 278
    .line 279
    move-result v0

    .line 280
    iput-boolean v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mForceOverride:Z

    .line 281
    .line 282
    invoke-static {p1}, Landroid/app/appsearch/SetSchemaRequest;->-$$Nest$fgetmVersion(Landroid/app/appsearch/SetSchemaRequest;)I

    .line 283
    .line 284
    .line 285
    move-result p1

    .line 286
    iput p1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mVersion:I

    .line 287
    .line 288
    return-void
.end method

.method private blacklist resetIfBuilt()V
    .registers 6

    .line 1
    iget-boolean v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mBuilt:Z

    if-eqz v0, :cond_db

    .line 2
    new-instance v0, Landroid/util/ArrayMap;

    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPackages:Landroid/util/ArrayMap;

    .line 3
    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    .line 4
    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPackages:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 5
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v4, Landroid/util/ArraySet;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-direct {v4, v2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_19

    .line 6
    :cond_3a
    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPackages:Landroid/util/ArrayMap;

    .line 7
    new-instance v0, Landroid/util/ArrayMap;

    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mPubliclyVisibleSchemas:Landroid/util/ArrayMap;

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mPubliclyVisibleSchemas:Landroid/util/ArrayMap;

    .line 8
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPermissions:Landroid/util/ArrayMap;

    invoke-static {v0}, Landroid/app/appsearch/SetSchemaRequest;->-$$Nest$smdeepCopy(Ljava/util/Map;)Landroid/util/ArrayMap;

    move-result-object v0

    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPermissions:Landroid/util/ArrayMap;

    .line 9
    new-instance v0, Landroid/util/ArrayMap;

    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemaVisibleToConfigs:Landroid/util/ArrayMap;

    .line 10
    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    .line 11
    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemaVisibleToConfigs:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_62
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_83

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 12
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v4, Landroid/util/ArraySet;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-direct {v4, v2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_62

    .line 13
    :cond_83
    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemaVisibleToConfigs:Landroid/util/ArrayMap;

    .line 14
    new-instance v0, Landroid/util/ArrayMap;

    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemas:Landroid/util/ArrayMap;

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemas:Landroid/util/ArrayMap;

    .line 15
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasNotDisplayedBySystem:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasNotDisplayedBySystem:Landroid/util/ArraySet;

    .line 16
    new-instance v0, Landroid/util/ArrayMap;

    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasWipeoutAccountPropertyPaths:Landroid/util/ArrayMap;

    .line 17
    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    .line 18
    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasWipeoutAccountPropertyPaths:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_ac
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_cd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 19
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v4, Landroid/util/ArraySet;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-direct {v4, v2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 20
    invoke-virtual {v0, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ac

    .line 21
    :cond_cd
    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasWipeoutAccountPropertyPaths:Landroid/util/ArrayMap;

    .line 22
    new-instance v0, Landroid/util/ArrayMap;

    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mMigrators:Landroid/util/ArrayMap;

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    iput-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mMigrators:Landroid/util/ArrayMap;

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mBuilt:Z

    :cond_db
    return-void
.end method


# virtual methods
.method public whitelist addRequiredPermissionsForSchemaTypeVisibility(Ljava/lang/String;Ljava/util/Set;)Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/app/appsearch/SetSchemaRequest$Builder;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-eqz v1, :cond_2f

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Ljava/lang/Integer;

    .line 22
    .line 23
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    invoke-static {}, Landroid/app/appsearch/appfunctions/flags/Flags;->enableAppFunctionPermissionV2()Z

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    const-string v3, "permission"

    .line 32
    .line 33
    const/4 v4, 0x1

    .line 34
    if-eqz v2, :cond_29

    .line 35
    .line 36
    const/16 v2, 0xd

    .line 37
    .line 38
    invoke-static {v1, v4, v2, v3}, Landroid/app/appsearch/internal/util/Preconditions;->checkArgumentInRange(IIILjava/lang/String;)I

    .line 39
    .line 40
    .line 41
    goto :goto_a

    .line 42
    :cond_29
    const/16 v2, 0xc

    .line 43
    .line 44
    invoke-static {v1, v4, v2, v3}, Landroid/app/appsearch/internal/util/Preconditions;->checkArgumentInRange(IIILjava/lang/String;)I

    .line 45
    .line 46
    .line 47
    goto :goto_a

    .line 48
    :cond_2f
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 49
    .line 50
    .line 51
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPermissions:Landroid/util/ArrayMap;

    .line 52
    .line 53
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    check-cast v0, Ljava/util/Set;

    .line 58
    .line 59
    if-nez v0, :cond_46

    .line 60
    .line 61
    new-instance v0, Landroid/util/ArraySet;

    .line 62
    .line 63
    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 64
    .line 65
    .line 66
    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPermissions:Landroid/util/ArrayMap;

    .line 67
    .line 68
    invoke-virtual {v1, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    :cond_46
    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    return-object p0
.end method

.method public whitelist addSchemaTypeVisibleToConfig(Ljava/lang/String;Landroid/app/appsearch/SchemaVisibilityConfig;)Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 5

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemaVisibleToConfigs:Landroid/util/ArrayMap;

    .line 11
    .line 12
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Ljava/util/Set;

    .line 17
    .line 18
    if-nez v0, :cond_1d

    .line 19
    .line 20
    new-instance v0, Landroid/util/ArraySet;

    .line 21
    .line 22
    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 23
    .line 24
    .line 25
    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemaVisibleToConfigs:Landroid/util/ArrayMap;

    .line 26
    .line 27
    invoke-virtual {v1, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    :cond_1d
    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    return-object p0
.end method

.method public whitelist addSchemas(Ljava/util/Collection;)Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Landroid/app/appsearch/AppSearchSchema;",
            ">;)",
            "Landroid/app/appsearch/SetSchemaRequest$Builder;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 5
    .line 6
    .line 7
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_20

    .line 16
    .line 17
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Landroid/app/appsearch/AppSearchSchema;

    .line 22
    .line 23
    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemas:Landroid/util/ArrayMap;

    .line 24
    .line 25
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchSchema;->getSchemaType()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual {v1, v2, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    goto :goto_a

    .line 33
    :cond_20
    return-object p0
.end method

.method public varargs whitelist addSchemas([Landroid/app/appsearch/AppSearchSchema;)Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 2

    .line 34
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 36
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/appsearch/SetSchemaRequest$Builder;->addSchemas(Ljava/util/Collection;)Landroid/app/appsearch/SetSchemaRequest$Builder;

    move-result-object p0

    return-object p0
.end method

.method public whitelist build()Landroid/app/appsearch/SetSchemaRequest;
    .registers 16

    .line 1
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasNotDisplayedBySystem:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 2
    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPackages:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 3
    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPermissions:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 4
    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mPubliclyVisibleSchemas:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 5
    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemaVisibleToConfigs:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 6
    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasWipeoutAccountPropertyPaths:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 7
    iget-object v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemas:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 8
    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 9
    :cond_4e
    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_98

    .line 10
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemas:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_6a

    iget v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mVersion:I

    if-ne v0, v1, :cond_62

    goto :goto_6a

    .line 11
    :cond_62
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot set version to the request if schema is empty."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 12
    :cond_6a
    :goto_6a
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemas:Landroid/util/ArrayMap;

    iget-object v2, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasWipeoutAccountPropertyPaths:Landroid/util/ArrayMap;

    const-string v3, "builtin:Account"

    invoke-static {v0, v2, v3}, Landroid/app/appsearch/util/SchemaUtil;->verifyPropertyPathSchemaTypes(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)V

    .line 13
    iput-boolean v1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mBuilt:Z

    .line 14
    new-instance v4, Landroid/app/appsearch/SetSchemaRequest;

    new-instance v5, Landroid/util/ArraySet;

    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemas:Landroid/util/ArrayMap;

    .line 15
    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {v5, v0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    iget-object v6, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasNotDisplayedBySystem:Landroid/util/ArraySet;

    iget-object v7, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPackages:Landroid/util/ArrayMap;

    iget-object v8, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPermissions:Landroid/util/ArrayMap;

    iget-object v9, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mPubliclyVisibleSchemas:Landroid/util/ArrayMap;

    iget-object v10, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemaVisibleToConfigs:Landroid/util/ArrayMap;

    iget-object v11, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasWipeoutAccountPropertyPaths:Landroid/util/ArrayMap;

    iget-object v12, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mMigrators:Landroid/util/ArrayMap;

    iget-boolean v13, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mForceOverride:Z

    iget v14, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mVersion:I

    invoke-direct/range {v4 .. v14}, Landroid/app/appsearch/SetSchemaRequest;-><init>(Ljava/util/Set;Ljava/util/Set;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;ZI)V

    return-object v4

    .line 16
    :cond_98
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Schema types "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " referenced, but were not added."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public whitelist clearMigrators()Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mMigrators:Landroid/util/ArrayMap;

    .line 5
    .line 6
    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    .line 7
    .line 8
    .line 9
    return-object p0
.end method

.method public whitelist clearRequiredPermissionsForSchemaTypeVisibility(Ljava/lang/String;)Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPermissions:Landroid/util/ArrayMap;

    .line 8
    .line 9
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method public whitelist clearSchemaTypeVisibleToConfigs(Ljava/lang/String;)Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemaVisibleToConfigs:Landroid/util/ArrayMap;

    .line 8
    .line 9
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method public whitelist clearSchemas()Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemas:Landroid/util/ArrayMap;

    .line 5
    .line 6
    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    .line 7
    .line 8
    .line 9
    return-object p0
.end method

.method public whitelist setForceOverride(Z)Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 2
    .line 3
    .line 4
    iput-boolean p1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mForceOverride:Z

    .line 5
    .line 6
    return-object p0
.end method

.method public whitelist setMigrator(Ljava/lang/String;Landroid/app/appsearch/Migrator;)Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mMigrators:Landroid/util/ArrayMap;

    .line 11
    .line 12
    invoke-virtual {v0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    return-object p0
.end method

.method public whitelist setMigrators(Ljava/util/Map;)Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/app/appsearch/Migrator;",
            ">;)",
            "Landroid/app/appsearch/SetSchemaRequest$Builder;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mMigrators:Landroid/util/ArrayMap;

    .line 8
    .line 9
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method public whitelist setPubliclyVisibleSchema(Ljava/lang/String;Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 5
    .line 6
    .line 7
    if-eqz p2, :cond_19

    .line 8
    .line 9
    invoke-virtual {p2}, Landroid/app/appsearch/PackageIdentifier;->getPackageName()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_13

    .line 18
    .line 19
    goto :goto_19

    .line 20
    :cond_13
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mPubliclyVisibleSchemas:Landroid/util/ArrayMap;

    .line 21
    .line 22
    invoke-virtual {v0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    return-object p0

    .line 26
    :cond_19
    :goto_19
    iget-object p2, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mPubliclyVisibleSchemas:Landroid/util/ArrayMap;

    .line 27
    .line 28
    invoke-virtual {p2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    return-object p0
.end method

.method public whitelist setSchemaTypeDisplayedBySystem(Ljava/lang/String;Z)Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasNotDisplayedBySystem:Landroid/util/ArraySet;

    .line 8
    .line 9
    if-eqz p2, :cond_e

    .line 10
    .line 11
    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    return-object p0

    .line 15
    :cond_e
    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    return-object p0
.end method

.method public whitelist setSchemaTypeVisibilityForPackage(Ljava/lang/String;ZLandroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 5

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPackages:Landroid/util/ArrayMap;

    .line 11
    .line 12
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Ljava/util/Set;

    .line 17
    .line 18
    if-eqz p2, :cond_23

    .line 19
    .line 20
    if-nez v0, :cond_1a

    .line 21
    .line 22
    new-instance v0, Landroid/util/ArraySet;

    .line 23
    .line 24
    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 25
    .line 26
    .line 27
    :cond_1a
    invoke-interface {v0, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    iget-object p2, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPackages:Landroid/util/ArrayMap;

    .line 31
    .line 32
    invoke-virtual {p2, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    return-object p0

    .line 36
    :cond_23
    if-nez v0, :cond_26

    .line 37
    .line 38
    goto :goto_34

    .line 39
    :cond_26
    invoke-interface {v0, p3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 43
    .line 44
    .line 45
    move-result p2

    .line 46
    if-eqz p2, :cond_34

    .line 47
    .line 48
    iget-object p2, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasVisibleToPackages:Landroid/util/ArrayMap;

    .line 49
    .line 50
    invoke-virtual {p2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    :cond_34
    :goto_34
    return-object p0
.end method

.method public blacklist setSchemaTypeWipeoutAccountPropertyPaths(Ljava/lang/String;Ljava/util/Collection;Z)Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Landroid/app/appsearch/PropertyPath;",
            ">;Z)",
            "Landroid/app/appsearch/SetSchemaRequest$Builder;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 8
    .line 9
    .line 10
    new-instance v0, Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 17
    .line 18
    .line 19
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    :goto_16
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-eqz v1, :cond_2a

    .line 28
    .line 29
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    check-cast v1, Landroid/app/appsearch/PropertyPath;

    .line 34
    .line 35
    invoke-virtual {v1}, Landroid/app/appsearch/PropertyPath;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    goto :goto_16

    .line 43
    :cond_2a
    iget-object p2, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasWipeoutAccountPropertyPaths:Landroid/util/ArrayMap;

    .line 44
    .line 45
    if-eqz p3, :cond_44

    .line 46
    .line 47
    invoke-virtual {p2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object p2

    .line 51
    check-cast p2, Ljava/util/Set;

    .line 52
    .line 53
    if-nez p2, :cond_40

    .line 54
    .line 55
    new-instance p2, Landroid/util/ArraySet;

    .line 56
    .line 57
    invoke-direct {p2}, Landroid/util/ArraySet;-><init>()V

    .line 58
    .line 59
    .line 60
    iget-object p3, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasWipeoutAccountPropertyPaths:Landroid/util/ArrayMap;

    .line 61
    .line 62
    invoke-virtual {p3, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    :cond_40
    invoke-interface {p2, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 66
    .line 67
    .line 68
    return-object p0

    .line 69
    :cond_44
    invoke-virtual {p2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object p2

    .line 73
    check-cast p2, Ljava/util/Set;

    .line 74
    .line 75
    if-eqz p2, :cond_5a

    .line 76
    .line 77
    invoke-interface {p2, v0}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 78
    .line 79
    .line 80
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    .line 81
    .line 82
    .line 83
    move-result p2

    .line 84
    if-eqz p2, :cond_5a

    .line 85
    .line 86
    iget-object p2, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mSchemasWipeoutAccountPropertyPaths:Landroid/util/ArrayMap;

    .line 87
    .line 88
    invoke-virtual {p2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    :cond_5a
    return-object p0
.end method

.method public whitelist setVersion(I)Landroid/app/appsearch/SetSchemaRequest$Builder;
    .registers 4

    .line 1
    const/4 v0, 0x1

    .line 2
    if-lt p1, v0, :cond_4

    .line 3
    .line 4
    goto :goto_5

    .line 5
    :cond_4
    const/4 v0, 0x0

    .line 6
    :goto_5
    const-string v1, "Version must be a positive number."

    .line 7
    .line 8
    invoke-static {v0, v1}, Landroid/app/appsearch/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    invoke-direct {p0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->resetIfBuilt()V

    .line 12
    .line 13
    .line 14
    iput p1, p0, Landroid/app/appsearch/SetSchemaRequest$Builder;->mVersion:I

    .line 15
    .line 16
    return-object p0
.end method
