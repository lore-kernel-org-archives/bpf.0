Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895021;
	b=dlzrYnR1wvTGKfJLnJmUKU2wiqVB5So98rjDXJ7u/dgUrrp3U2ytwFw7CMlBhTTpoJ9m
	 IPEx+yEHnACCmU88T4OXjp/NPud8i3zNtn42X4vO5Y3VCK5tdGJFxBpLs7Lz1vVjezeYl
	 dd1zm7KMNNyHIsfLwTird4CA1NmpYSjmWnpAg6dtms0iehrr0hJrPd9IeJpGV4JSqg2+d
	 13LWS6ls9RMxanDfruAkjvmwvRzVzcV8+PuznIrSIeOvvBYEV0NMSK2EZqkGnElo1G7Er
	 xuv1M1v1oCpzx/DqeSowGFnmOLvM7/Zxw2BmreDcXPzo7I5ddDyLPoH2pLrMSkx5swQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s7coRR+UZRDVh8l+QQIVQbmHKhCyrrrj3du4kMBG/mw=;
	b=1leP4Um2xqj+uYMCrCxbgo7JsNXi7NxUF+YMvnmSNZqF8bm/5Jn6sfgdRGreB98f10Gd
	 K/MKaPKQ00Gy+9OA6LlVKHTjVrHQtyl69CqMBuxTAgyLWoikSM5SZLM49UNW97XLIXB92
	 oXErJOsYDnZTAMlqjisDRehaCTpRE/VGCo4mrtfp8kumtZVOPzGEtvV88HcWEhMgklKLI
	 yYrkRvNZ4eFTZPI55m8hlxQdhG10dAmGFxMkN4Hk3ak9di2aqyCaeE6NIDu/QA3ONRfLV
	 FMZ0MOcT5EP9DYAJdKuKWRyYyqf/NE9fwC26LP8OXbl+twLwLTEEjRTS7c+r77bY5uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGgjvKpW;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1857C606A68A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1857C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGgjvKpW
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so77225a12.3
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 15:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895019; x=1798499819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s7coRR+UZRDVh8l+QQIVQbmHKhCyrrrj3du4kMBG/mw=;
        b=fGgjvKpWtDYRS71PbR3hEEt3tq/kZNMbvmXPr1zokUnV+cy7otGt3fURTvxu9DJmb5
         joo9NlI4JYe9earKslEIYHPONIiZCkB/SUq3/7lvASFoLLnSDYUMXp2qxSgj1A/uZZxl
         JyJnOdo5C72XmTGaY2thFv5xUirSV5p1duuZcrfGWeQU/wKvjhvDTrq74u71nBo5tCBf
         0stFeNrIX5dHfZGXCS1fmL9897jRgbsOwne6T6pVYeHPSMo23JVBrbBMcKjXiZ9p0Zel
         hxbA1AOQdNfJMibZm0OYTooxiIUoWgCmbZ9r5LorK1b4me/VIeJCrulwXnAcy2Tpx9gJ
         axVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895019; x=1798499819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s7coRR+UZRDVh8l+QQIVQbmHKhCyrrrj3du4kMBG/mw=;
        b=vN5D15XcUiEY2Z+ieFayq4sYQQ7snVxvShbAGkxLVBQjTvYl0NfhuUvVu3kPSmd4Ot
         5ebVEMKt0fM79yX8UnmVi0la+WTaH0FJpAEfkTgQHgXWGskKeNuoGiczkf8N7K8fyKCi
         ZEowV6VU1ficJiugvUxGkyV7n9zIYf3OwBo8FY8O/Qk/H4egiNEWooSSGkEd51tB7Tai
         GQfRlPwrE5/ARr7hcnFMUZAuHxNdFNpiKPLzucAJJ3UoYzQ0PzGMJWhXNFl35tYeUK7F
         NbRdof9VLTnj6VojTc+DIWREZmLkexPICnx81Ovf43WjKU0vTqu+QiVoc0YXQsz3jvzY
         6dGw==
X-Gm-Message-State: AB4q+uFJHKxPa3+bHnndcyO0fCrA7bg6GImlT9R/Ctf/g+qg9aTcD1Xx
	3LV734krkVpMB8CkmU4ghh70/dAPufibYA1vQLB4xMZ5+Rvy/4wxM14DfKFGDzSy
X-Gm-Gg: AZFdTZcwJjBCRBQz2DgyA+2NtY9e3QJn/2S6IGoY2utgrT+CqJdgotuZCwcBr0w+tW5
	qs8gFE7ldOm+6al1c+EC6Ivpm2NypCdhHZBmFHAyejhJeGl9gQwX0MZzvdPZ5VbvzrKlabO9lMN
	0p3cCKOsMjkrTlieq2WG6KW9sDiKESzgr/+F2QniGi6XXBa1x63GX4PB3zouVxgklihSYjByD2c
	wvEo+5tOD1H1A8ODTxTD59lvLu57fiYAP042M8wldcUT9h4YMoj7U2ErO29qnoIKgyVbT5EhFVv
	0FBcwAAwMLRbyWiJAi8AK9vRzDvB4j1UlZ5bIv+TJN92izA3z/ARYlV37DKK7zp+f2e+I9YZke4
	V6Kzbbx+k4oY7HWmUA4TshgNsHu9gg6yWLx+2oQ/+waT4y3Q5vFSsLfutPpcvfo1tea4wbuLONV
	W1Ux/+kiz41A1kFMh5dCXD27HTs4GB0KtSbPfhTsRcuY7yuhLTUC4DoXPzFadbU26jbRb2FJI/h
	J9tInUQRemDEhs/c9+WqnlH6r3M82j1HjfGfj6spl9UEKPqKzJ84GEY5mq4dh1HNWQsxNRV1WIe
	l921nI0nvqN9l2wRu0cXOGG/lMWinpzB6c3MarEtHAs0GgToJvjI0hVbd0bs3DlDXntCJ38K7sw
	x881Vu50P5KMDcWw9yc9AFiwEINlGBByMzNVjIH/cilJ28gMeD4uCdCyTNQ==
X-Received: by 2002:a05:6372:4592:b0:42f:a5cf:d08 with SMTP id adf61e73a8af0-430daddc5f7mr196946637.2.1797895019456;
        Mon, 21 Dec 2026 15:16:59 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:16:59 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 2/6] bpf: Bound the key of an array map read in a callback
Date: Mon, 21 Dec 2026 15:16:39 -0800
Message-ID: <20261221231643.4148390-3-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221231643.4148390-1-priya13swarn@gmail.com>
References: <20261221231643.4148390-1-priya13swarn@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The callback of bpf_for_each_map_elem() and of a timer gets a pointer to
the key. For an array map the key is an index below max_entries, but a
read of it gives an unknown value:

  struct { __uint(type, BPF_MAP_TYPE_ARRAY);
           __uint(max_entries, 64); ... } cells SEC(".maps");
  u8 table[64];
  static int cb(struct bpf_map *map, u32 *key, u64 *val, u64 *sum)
  {
          *sum += table[*key];              w2 = *(u32 *)(r2 + 0)
          return 0;                         r1 += r2
  }                                         w1 = *(u8 *)(r1 + 0)

The read of table[*key] is rejected: *key is unbounded.

A 4-byte read of the whole key of an array or per-CPU array map gets the
range [0, max_entries - 1].

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 9dac2c117d0..d78bd74afd2 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7804,6 +7804,19 @@ static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state
 	return 0;
 }
 
+/* The key of an array map is an index below max_entries. Callbacks of
+ * bpf_for_each_map_elem() and of timers get a pointer to it.
+ */
+static void mark_array_key_range(struct bpf_map *map, struct bpf_reg_state *reg)
+{
+	if (map->map_type != BPF_MAP_TYPE_ARRAY &&
+	    map->map_type != BPF_MAP_TYPE_PERCPU_ARRAY)
+		return;
+	reg_set_urange64(reg, 0, map->max_entries - 1);
+	reg_set_urange32(reg, 0, map->max_entries - 1);
+	reg_bounds_sync(reg);
+}
+
 /* check whether memory at (regno + off) is accessible for t = (read | write)
  * if t==write, value_regno is a register which value is stored into memory
  * if t==read, value_regno is a register which will receive the value from memory
@@ -7839,8 +7852,12 @@ static int check_mem_access(struct bpf_verifier_env *env, int insn_idx, struct b
 					      reg->map_ptr->key_size, false);
 		if (err)
 			return err;
-		if (value_regno >= 0)
+		if (value_regno >= 0) {
 			mark_reg_unknown(env, regs, value_regno);
+			if (size == sizeof(u32) && tnum_is_const(reg->var_off) &&
+			    off + reg->var_off.value == 0)
+				mark_array_key_range(reg->map_ptr, &regs[value_regno]);
+		}
 	} else if (reg->type == PTR_TO_MAP_VALUE) {
 		struct btf_field *kptr_field = NULL;
 
-- 
2.53.0

