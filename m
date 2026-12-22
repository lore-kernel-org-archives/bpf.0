Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904507;
	b=q/7G1IwI/ho6ll83p5Se6C1v365rjCRcmSF0Y5zlig1Pc+Yha5/Lr72dMAq2E5Bh1T9W
	 Rf3UHIzF1vwXxv4AH9ZjKu0nWjwDWOGK0E8m9ML1DoOXyM2pIBj5lOgWjahiWGWjl3aaF
	 5ggGPa+e8W4Rr1uFIpcZ6WDhs+GBbkz2e1xsYESx13Ic3I78qi985kxbsQRzhvwt501Fp
	 MVwucap7whrhUpGj1Be/Dt3FmjiwR8+v1vHC1N/gP9UWmFExlooDLcpU5BR7q9qsosVmk
	 OxS1MjYXv6tLi1P+B92J4vz/4uMOnEk5PT+6ObNOYSHB/zaOkgGVpTCK+cXKnAwHifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sEXVssicKlZyD4+tom0DZlwrFnplzdTYV4aT8Fesajk=;
	b=gPzuvbSXObPjpEf59u2DZiUmBKLz48KlVRGVqLIy+K9V0mh127XJoV65MN5eR6TRG9P8
	 L+vs/vy5zgyzKHi2b3Crewk7WTlgoh5MsAIl76rdL/hrjb79i4aw6hTywVjVvPEWI56jr
	 6tSGV21u4WkQuhbF4BgfgizopAawFYOdYSglCuMtlbE8mEKj4BBJIwIHQkzfZU5+2Iflc
	 dIqeM+VnatQFSMyG1noBz0vHpmeLNsqwAau6HgX3cAkNju9vgOBg9vklVpyKMzJRmQUr9
	 z2zW6ThpDbRJ2G/zKlfHEfQUJxj7abFOUcL2ZgyEKdeo0u5vjPhm9xFkFCcCQG3Z9wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DglX/yOG";
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A958606A696
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 01:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A958606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DglX/yOG
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ccca948203aso128121a12.3
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 17:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904507; x=1798509307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEXVssicKlZyD4+tom0DZlwrFnplzdTYV4aT8Fesajk=;
        b=DglX/yOGdMUr6EGa8TYzX0wEhAXA5yA0pojwnm3ZQWBcBEcCgI+Z1Diti8QkwuBe7H
         7a94CWpMk1M8G3wgwGnG5Ow2CUWb6ca34jPsaXbmO+QIgOdWxKRg/Bnrsrdlxdr+GZJD
         M6e2U3MuaO4jLlfWWe+Sac2ZEqMOGCNYz1SJFvw7sl+xWSzoQWakjpLA7A5GB+6507SX
         x9Dw4Q9R5t8pUURrsjgPWHCewjD/ilaA3rTE/RilLy4bixbdmJHe4zZlh6RlQRon1XND
         AbxFeFR758TM9PjaJPWqi99HDsBjn/zrGVM+D8hbIGr5+7Haoi4bJwEuOw7SKOHPukJV
         Gd2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904507; x=1798509307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sEXVssicKlZyD4+tom0DZlwrFnplzdTYV4aT8Fesajk=;
        b=e1iyWUe5tFl2DxvNm00I6wwYBY1fPP4rLtd9tXsOArczRgV7Y2vDUbqA9e7hY1PhTj
         BPPWbZl0/XFcnLaCMg1OWrgmqM6510UHca2gKVU//CGmQQOjyeB0jP4OarCLiXCShYn3
         qKYoj0J3tsmZl+NwkAPkbv9zntC1WHxZ1ElDl62oaIgAZI0cpMuPta7dlW++6ms7Vsla
         rXqlPZrUjqydbLdGNVTY8lrd2HltDh1KHwSLOym/qizapAqOFXhWNPbFl62KrsQkcY2Z
         yDo+crnWQwrQ9aGtowMY0jW5aEL+6NO/+tQrVP8q22H9m3l3iMB7JVtYV7XTPfd7U+w2
         VN6w==
X-Gm-Message-State: AB4q+uHW3D6wI/aSwSzPJAWUwq/U9RNwS6fL9yGF7PMBU9x9HzQQS5SL
	17LuAQWm6DOtUHPz8L4rCczmj+I84V7aZ/dbMMzpwOmPwSeTeSD3W3UuQducajVY
X-Gm-Gg: AZFdTZeCqNEA+NxSvEG64iySI+XNPnXvz4tyRil4RuHzM7zQq8ZYa84G0vQGushyUpf
	Jrj/iNIUeVjCYwKEabFIAR1DzhMaqSE8XofCzBgTWn3At1X6+mp7gjgC1JzMG7Cd0zyMn3+Mgme
	c2ex7C4+uOWvKM9OS/ONjh93gwNTwuW+juep45LS0kV9WECs1EcE4ar+M97Suq7iksLQkA3FqQ9
	vF8Ei5tR2Mq81vyQPrviK8ttfOdRNSFSudxsmc3mHZfMzTVzkfT6jK+KC4xXsMGKkQuhxsUpl2K
	cw0eRyCbapqNSMVUgYa7yWXw1U44KLQGcZVTfzD5p2oviy2EQRIqrxAH0KZnNsCk+WsXkgfGE1e
	BwD2gD8FuLt0RcWH0nWnBlToKQh8xSV/cydDING9MzO/iZZoAzeFfZ6CjTVy/xbPIl1HWhz2ZXf
	RFP0PkcdfoHtIp0GB55HslmD6kOByabuWkxzJ7YAnikXzQJCcC5PB0Lj1DW3Y6VHHi+PzOdVx+J
	2lglQgQtvQRPdfPWx6QFQe0aQhNRmU65rAdstTWTB9iqjEWfTsP1Au8e4h+KyO1kIp4GkBfoYKD
	FZkLn0/vvFCiediabxcXV+atFcBX3iAm+aGEFiFwO02bC0YpTAsAjKRJy+MWUUHuX4jVhMVwDs5
	bXFlo/VgyJRt4leZfZzTKbHKpZcExmKc+N6/Ufw1Y+K0KWNm/uHRDmo0u5gbqZZOi0KFmAH6Flu
	IT7ot9
X-Received: by 2002:a17:90b:3c12:b0:3b9:b910:aee4 with SMTP id 98e67ed59e1d1-3bbbaeb583bmr457750a91.7.1797904506651;
        Mon, 21 Dec 2026 17:55:06 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm34880445ad.12.2026.12.21.17.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:55:06 -0800 (PST)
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
Subject: [PATCH bpf-next v2 2/6] bpf: Bound the key of an array map read in a callback
Date: Mon, 21 Dec 2026 17:54:13 -0800
Message-ID: <20261222015417.4167978-3-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222015417.4167978-1-priya13swarn@gmail.com>
References: <20261222015417.4167978-1-priya13swarn@gmail.com>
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

The callbacks of bpf_for_each_map_elem(), timers, task_work and RCU get
a pointer to the key. For an array map the key is an index below
max_entries, but a read of it gives an unknown value:

  struct { __uint(type, BPF_MAP_TYPE_ARRAY);
           __uint(max_entries, 64); ... } cells SEC(".maps");
  u8 table[64];
  static int cb(struct bpf_map *map, u32 *key, u64 *val, u64 *sum)
  {
          *sum += table[*key];              w2 = *(u32 *)(r2 + 0)
          return 0;                         r1 += r2
  }                                         w1 = *(u8 *)(r1 + 0)

The read of table[*key] is rejected: *key is unbounded.

A 4-byte read, not sign-extending, of the whole key of an array or
per-CPU array map gets the range [0, max_entries - 1], with these
exceptions:

- A map with BPF_F_INNER_MAP is left out: the array used at run time may
  have more entries, as in can_elide_value_nullness().
- Without bypass_spec_v1 the key gets no range: a mispredicted exit of
  the bpf_for_each_map_elem() loop may pass max_entries.

The load may write the register that points to the key, as in the
example, so the map and the offset are looked at before the result is
written.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 5a6960be605..7cf976a0685 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7804,6 +7804,29 @@ static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state
 	return 0;
 }
 
+/*
+ * The key of an array map is an index below max_entries. Callbacks of
+ * bpf_for_each_map_elem(), timers, task_work and RCU get a pointer to it.
+ * An inner map with BPF_F_INNER_MAP may be replaced by one with more
+ * entries. A mispredicted exit of the bpf_for_each_map_elem() loop may
+ * pass max_entries: bound the key only when Spectre v1 need not be
+ * mitigated.
+ */
+static void mark_array_key_range(struct bpf_verifier_env *env, struct bpf_map *map,
+				 struct bpf_reg_state *reg)
+{
+	if (!env->bypass_spec_v1)
+		return;
+	if (map->map_type != BPF_MAP_TYPE_ARRAY &&
+	    map->map_type != BPF_MAP_TYPE_PERCPU_ARRAY)
+		return;
+	if (map->map_flags & BPF_F_INNER_MAP)
+		return;
+	reg_set_urange64(reg, 0, map->max_entries - 1);
+	reg_set_urange32(reg, 0, map->max_entries - 1);
+	reg_bounds_sync(reg);
+}
+
 /* check whether memory at (regno + off) is accessible for t = (read | write)
  * if t==write, value_regno is a register which value is stored into memory
  * if t==read, value_regno is a register which will receive the value from memory
@@ -7839,8 +7862,17 @@ static int check_mem_access(struct bpf_verifier_env *env, int insn_idx, struct b
 					      reg->map_ptr->key_size, false);
 		if (err)
 			return err;
-		if (value_regno >= 0)
+		if (value_regno >= 0) {
+			/* reg may be regs[value_regno]: look at it first */
+			struct bpf_map *map = reg->map_ptr;
+			bool whole_key = size == sizeof(u32) && !is_ldsx &&
+					 tnum_is_const(reg->var_off) &&
+					 off + reg->var_off.value == 0;
+
 			mark_reg_unknown(env, regs, value_regno);
+			if (whole_key)
+				mark_array_key_range(env, map, &regs[value_regno]);
+		}
 	} else if (reg->type == PTR_TO_MAP_VALUE) {
 		struct btf_field *kptr_field = NULL;
 
-- 
2.53.0

