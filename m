Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895022;
	b=ub96cZiiZfkM0UEtvTXPPvm2UWuRwuu1jHtpkw3mE6VgUFaD4zDw119LPTB+LdL95weK
	 mdoNsoN4cgkuJkJUaOkQMFh5pn7Saj5q/hv9ciAZkYW+NwZ/uwix6Fh1ij47/rq0I3xiZ
	 QRM9x2FbBxNIoMSpsfulE4cCeaBWdwD71kTlcRx+YHPmP1BaqypeOW4Tf0SHkDvmFlZWP
	 F3hXlaR4TM7OnqEW075x6ZP+Slnvo+O4sWco84SS6y+3fT34I4F8Dip7zDsf58uRYJzdj
	 MTTwULaV3Q0LTs7gIaWPtrQsNUYAiIBgTP8BTuzEovSl03rjUI88STg3z5Lvx4ll0xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SmBG7fH27BC3dwQG6YXVkfttiWOcWwFgceOkLslYEvY=;
	b=F8GyN/qeVV4jS5/UW1uRSWznMyk7xHgMHWO+Fi1pexnvWp//24FfoQNzBndnUdCNU/HS
	 6XAjuZ2Yz0Mikh9HY0HfCLKxBP030zEhL2UNO/1w1gsnRbynq7rkJPq6P/b2HHQyojqpA
	 Qisvaf4BYx6+yLO1LVtqvDuLbQ2cw2rX2tRcJon2lYANv6rrUtRSyZ0EIyuB+o1rWjG0V
	 QCgs18HrbGnQvoYolx3genXFz4fZQYmPHlxCnTRloZDwpRoJhXrofpQN3dCPnFWHKKsql
	 9CVD4pazDdQMuyrezJtqUUAPCPAV7MwSHnp3+d1+zMffVCrd6QCPlA+4U8WG35iCuCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMQ5g6wf;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B87606A6B2
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B87606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMQ5g6wf
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce3cb325425so83934a12.1
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 15:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895022; x=1798499822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SmBG7fH27BC3dwQG6YXVkfttiWOcWwFgceOkLslYEvY=;
        b=GMQ5g6wfBjNsRhVE0m6qM12PEReiqlgkT4H6rZbXzeGDbnTPAuvXekn6U0pqxyryvm
         INoPz5gFCCk1zACzSPQKK4G0CQbj2HlCesAPLg/fX9JbSoswZOQ/O9R9s0F+sS/Tmht8
         RtueDY/PZNrHBuraBG2qu96PTUXmlZwnG2rc2N3Jf4WRUsEzMNA3JtOT9N6RfGOUN06I
         SqkTG6LQNPnHIUgJWfOmnUNM6NU3Z/NNDShNzH5Dz5SvRXUHNXJ6OM8qecblfGDPypII
         /h1qwoKP7KB02AJJg0XBeXNwF7NcoxnNwVWElg/DrzOdFY5Y6Jev5egIROLtzfmrUAP9
         FpqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895022; x=1798499822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SmBG7fH27BC3dwQG6YXVkfttiWOcWwFgceOkLslYEvY=;
        b=pjQ5OkMVL7RxhBzbXwC7ByJJ93y9dq+fC7X3cLGSYgBEoBGbotGwG0Fh6fZwdhWiBE
         SeeFYO32/Hq+lSj/8VPX2OC8fker+91ihBB0frh8KoTc721W6OvaO2ln12Q93FLkjFrb
         ZJ7JZq3HT6I31QaADkqs1nPujnuYGkVgjQAPCukPtGZoWNMjUWByjLveFlNKxRkTnUUN
         GJk96dWCiK/J8muMIpFnyD68k6DlWtgCDkfs4B9Ha88UOTYN2q63F8wBFqUJvLvs7Htj
         cjJ00KJxF0ac3fwkr+5biWE7mQeBV5i2EbSJ3DLzdV0zd2R5eH9WHAuyxHyKTT4fBusb
         P+Rg==
X-Gm-Message-State: AB4q+uE+xPvOj9oCV5Ygu7vhZlDiREjSfVw05paMMDy30Ioa8CaKIg9B
	/6FwIYCHIPMiAI13Ayba1Px4AnBmt1Ktq/XqjqeUvZQ/Q8kAp5/ZuRXzi5rfdoQn
X-Gm-Gg: AZFdTZckbgDIuD9Hpy/KTahlfu145WrbOXHgYrm/4JeYP+r66/SGcZrMzmJktvjCy7g
	vXCx8uh8bp9Ed/Zp7PcFYWAIAO849VvzA7ECpPoLQHY+ihJw7xyPyWEkgiSwkUuNW23CAe+77Yn
	FnqsQKUK5yqjlklfMUOS/QQm9PyB/h2qaQLjtDhVF9T1c+oEHw1693D2j5FT8Sx3z9Ge9YFckRm
	XTl84hN3v6BHKNTOPxBs0//aG7Xnolmx3N06bLfuhdSyORJavciqedGgLIkejXFGpKmK8ECTIeA
	M2xqYOvY6Unxjw2/3qbs39mn+fZm74yngCbjb3CFNdvI2jRwA7xCTviEO2YmIhDeehdl0F4zxDf
	pxOwD2qzOV30ndMjlbtNh5uAU6hh7A0Pg4tfAF4SlsVmKKRKqcJg5bCWtaaeRulZE7mX8+l66pW
	9ltFxaXqDHeq30DykhPB7bUBTNEQkUoPjdJZwkEdFNYvJVq8/OeFzNgW4ElyYg5uNaRCLQ5HItz
	GViL6a1w9pKC1fPQ8s8VCI5urLZTI+1aoWOlmOOJpADzVMVvmC6oFd7D4XY2ZU5VnYiOuOG16qF
	LCY25icI3fU4MKV4/YfUyBEMrRuZ5RnvCwnEYhRbprd9TBiS2Ue3BZpBir9d8zX1/Kbkj3YoBXY
	sCxB5Re/ky1skEgMPyeoNyVFQurp0AQHRqBtYlpw+ECYL/l6rfCXPlD9C6g==
X-Received: by 2002:a05:6a20:3c8e:b0:42d:a927:9dfa with SMTP id adf61e73a8af0-430dd91572cmr175520637.37.1797895021703;
        Mon, 21 Dec 2026 15:17:01 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.17.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:17:01 -0800 (PST)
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
Subject: [PATCH bpf-next 4/6] bpf: Bound a read-only map read at a variable offset
Date: Mon, 21 Dec 2026 15:16:41 -0800
Message-ID: <20261221231643.4148390-5-priya13swarn@gmail.com>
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

A read from a read-only map at a constant offset gets the value stored
there. A read at a variable offset gets an unknown value, even when the
offset can take only a few values. clang emits such reads for constant
tables, and for __builtin_ctzll(), which it computes with a de Bruijn
table in .rodata:

  static const u8 c[16] = { 3, 61, 4, 1, ... };   /* all < 64 */
  u8 table[64];
  return table[c[x & 15]];                  r1 += r2 /* r1 = &c */
                                            w1 = *(u8 *)(r1 + 0)
                                            r3 += r1 /* r3 = &table */
                                            w0 = *(u8 *)(r3 + 0)

The second read is rejected: c[x & 15] is only known to be below 256.

When the offset takes at most 256 values, read the value at each offset
in its tnum and range, and give the register the range of these values.

The far_rodata test of verifier_barrier.c reads at offset 0, 1 or 2 of
{ 1, 2, 3, 4 } and compares with 4. The read now gets [1, 3], the compare
is decided and the instruction the test looks for is removed. Make
bytes[0] 4, so that the compare stays and the test still checks that the
read is not folded to a constant.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c                         | 54 +++++++++++++++++++
 .../selftests/bpf/progs/verifier_barrier.c    |  6 ++-
 2 files changed, 58 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 24f524e0d18..bdc4fc45ce3 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7753,6 +7753,54 @@ static int check_func_ptr_read(struct bpf_verifier_env *env, struct bpf_reg_stat
 	return -EACCES;
 }
 
+/* Most offsets a read from a read-only map at a variable offset may take
+ * for the verifier to read the value at each of them.
+ */
+#define RDONLY_READ_MAX_OFFS 256
+
+/* A read from a read-only map at a variable offset gives one of the values
+ * at the offsets the pointer may have: give the register their range.
+ * Example: a table of 16 bytes, all below 64, read at offset (x & 15)
+ * gives a number in [0, 63].
+ */
+static int mark_rdonly_read_range(struct bpf_map *map, const struct bpf_reg_state *reg,
+				  int off, int size, bool is_ldsx,
+				  struct bpf_reg_state *dst)
+{
+	u64 umin = U64_MAX, umax = 0, o;
+	s64 smin = S64_MAX, smax = S64_MIN;
+	int err;
+
+	if (reg_umax(reg) - reg_umin(reg) >= RDONLY_READ_MAX_OFFS)
+		return -ENOENT;
+	for (o = reg_umin(reg); o <= reg_umax(reg); o++) {
+		u64 val = 0;
+
+		if (!tnum_in(reg->var_off, tnum_const(o)))
+			continue;
+		err = bpf_map_direct_read(map, off + o, size, &val, is_ldsx);
+		if (err)
+			return err;
+		umin = min(umin, val);
+		umax = max(umax, val);
+		smin = min_t(s64, smin, val);
+		smax = max_t(s64, smax, val);
+	}
+	bpf_mark_reg_unknown(dst);
+	if (umin > umax)
+		return 0;
+	if (is_ldsx) {
+		reg_set_srange64(dst, smin, smax);
+		reg_set_srange32(dst, smin, smax);
+	} else {
+		reg_set_urange64(dst, umin, umax);
+		if (size < sizeof(u64))
+			reg_set_urange32(dst, umin, umax);
+	}
+	reg_bounds_sync(dst);
+	return 0;
+}
+
 static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state *reg, int off,
 			      int bpf_size, int value_regno, bool is_ldsx)
 {
@@ -7798,6 +7846,12 @@ static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state
 		__mark_reg_known(&regs[value_regno], val);
 		return 0;
 	}
+	if (bpf_map_is_rdonly(map) && map->ops->map_direct_value_addr) {
+		err = mark_rdonly_read_range(map, reg, off, size, is_ldsx,
+					     &regs[value_regno]);
+		if (err != -ENOENT)
+			return err;
+	}
 
 reg_unknown:
 	mark_reg_unknown(env, regs, value_regno);
diff --git a/tools/testing/selftests/bpf/progs/verifier_barrier.c b/tools/testing/selftests/bpf/progs/verifier_barrier.c
index 0982873ed0c..f6de10d6318 100644
--- a/tools/testing/selftests/bpf/progs/verifier_barrier.c
+++ b/tools/testing/selftests/bpf/progs/verifier_barrier.c
@@ -682,9 +682,11 @@ __naked void log_of_speculative_state(void)
 	"exit;");
 }
 
-static const volatile char bytes[4] = { 1, 2, 3, 4 };
+static const volatile char bytes[4] = { 4, 2, 3, 4 };
 
-/* const_fold.c does not follow 'r3 *= 2'. If it has r2 = 3, then r2 == 4 is a verifier bug. */
+/* const_fold.c does not follow 'r3 *= 2'. If it has r2 = 3, then r2 == 4 is a verifier bug.
+ * The verifier reads r2 at offset 0, 1 or 2, so it may be 4 and the compare stays.
+ */
 SEC("socket")
 __description("a far pointer to .rodata that comes back loads no constant")
 __success __retval(0) __xlated("r0 = r2")
-- 
2.53.0

