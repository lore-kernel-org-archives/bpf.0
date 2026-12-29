Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583844;
	b=ITvM8KG8RozkxcLNUScNwGXYDpcYMMpKwAzGp0U5xamgUlpX63zw4NlSLmFOwKzclAwx
	 oN8Qibyh8zbgY2lovqy68NPqqUmYOr6tsxgsriBV++SA32WG4O7rAuUM6lCHWQL8SZIRx
	 M1ui88XxF8nB8iOuhTnde5hUQlVR/Q7QPZmzAS0OPVRVzwSN72P7ImTKPwxaXcCD5fdOy
	 le21cr/WBnBRMVTZSpzcczlFVdtefR1K4ZZY2lRxijmWWIXJ4KyPB/QcYa0CvHGs3e7US
	 B37QHdmq3JxWULYNbDyRTlOR3em+8avYeG5ppzd2WRQrGI0uiv1relh5W2GbmCKYfog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zaIYCg8ft+DUtLpDczGSKWiVNgZ4oLUSps7TXqilhDM=;
	b=hsflntX2drQduu0S6gCJEiutH79RqY+veYSZ9LHTQDfwVBOhG9btOI6ACMlF+0UHjq87
	 tuAbPi9gkC1FNsMGkIfBC55l0iL6QgLAoCkxzzCoEqgtLTXTr8B89pfGrma87SI0G/Wb3
	 a+JHJwtJ5ywxVuLxAF7OjuXe8YY7kSxvbHH9P06T2C+PRZbh9gWYDEFUF/tx9y+Ml/8M3
	 QvbOrnDg/PlLEPUYHiCmF65V6d0UXZn6cvuxLzdXwAm3cupAw2aCgl5o2dKp1y1cdeoUC
	 ovEq4UiNM3gYdnt0I/qu+vfLMHsWYAvMPO/PrNy4iwvkWsXmEl4Tb01lmckHzvsxFOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTpnNs56;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3896606A682
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3896606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTpnNs56
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so349880966b.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583842; x=1799188642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zaIYCg8ft+DUtLpDczGSKWiVNgZ4oLUSps7TXqilhDM=;
        b=BTpnNs56qcHsYte45wQ1UiKp6JP/MrLZOi2FqAGxaFJY7TUwfla0BWQRRrOS/nHPLp
         RP4eKK/lDAZqrKfRCM50/5WTDKV+vd1iI7k0JT9BSz6owAEYP7ZoraF+HePyMTc1aNek
         CQT71fz7poFSyiC/bZLdW/iwWSloUaPhgtu2vCQonvzsACsVWzXexNyx45nYlTNDh3Ue
         UjXzUPTOoeRG8nhSsoR0OZtt9b0ZTJmxeXIWbYfua1sqn9lTMtrFX0gDM8Z1e2Gz4ZKa
         XPcbJ73G0yrQjT81T7UvKAk4I7EZc5xs+//BlFCmqJzh6GR/cMaw8lkiytAHfYQaHU4O
         WmWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583842; x=1799188642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zaIYCg8ft+DUtLpDczGSKWiVNgZ4oLUSps7TXqilhDM=;
        b=acnrHm/kPGOL+8EPr9up6hrC3gACBjUxibRQr/k22QIjvMHA/NUJkIlXKGBAB8+3IT
         vHMHFMImm0EgQJXozBEeVNc1aTdAHb0skwPkq3tTZlVWYjh6BIa01SCEOi61WIN2m1Hm
         xmCyAMsvOx+EIPOHCr1UYwAVzvo4EnLC2FNwVkqLVCoEpBwqcRKGoarExszmyoEj+PNn
         VqomyagDlHB0aZtNTLuqaLdX+pVp1SdZKo/tyVxM4ssOcdiRYC+e0gVRihCi1im2Lppc
         CM98QgCtFI9SA7ut42TVnQKZ+TWTUKbcKk7fHnjwPvDwT/hQ5QXuQScAFlkmpqPgVx7h
         nhxQ==
X-Forwarded-Encrypted: i=1; AL+hErFjf0n93vbsKl5oggo+WI5Ya1gdSvnjVWer15vnz3GxXNMKi7qXQngwgUW9cVv+URJRQEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYzE+l/8g6pfHA3eU3A4Pip7rD/B/T3aRS70uBR+tTH59lUQD6
	j+kRY2k5iJfGzkDjJkhOe3tqwnvbQTg473MUTceUi/mi7g/0jvKxuhVr
X-Gm-Gg: AZFdTZcpSLgj196ch3Q1pdzdtav7+iXdMnf/NEqi059KIyyu/u4fptOAu9XNU7g+7sw
	5T7wymw+LMyDnkpXngR0+4tsIHTOoM0QOfWUcIPvFb1LO0GjCQI9/+Db+9Sbx7KHMzw94MwjpMX
	9YA5ahhlyepjP0CaG4pe/nqYM/ipYcP7ZBUxgRUoTT4pyXiW6cWmAKrY0UZEyqZxldzlQk0HL8Z
	OAxu6eYWdE9m1ftBw1ffi8MSj6F1Kojebx1XU6A3I6B8NSYlfx34qdjsoEJ9PX9x+dWRm0Wu0Zl
	IlZEWy0wKLK6xQJKAgrjiZ6+lDPjosM27rCM7B2q3254YvK/uM4vOCZO7sjFEnU3yXyAqhZAPaa
	IPWVyQRS3S99BDrTAd9H0V4WdhyYlYYMsL7XdR4zJ7VLw6LzMywbmAtKj+msDf0D/KFIXrd0XNt
	3t6XiqPivYNykp8aSZqFQIRpVXPm7m1y11rh4XBm9zTVn3lrb7pMBulKtdOxMFLCJe7yYENtuie
	1WFrQjAGjanid8eV0ctLm4hk8PgNdIyKMiIfzGaldX9fucr/Hwr7WrI3RQVn7EvAnUnpYhpZxGE
	s4v23HvSlr2O8IPo7BCO92XlpPdeZshmgXOR5jmJlD8YW0RKCZM2nG4ZGsmUsCXraihA4Ty4Igh
	o4aMCN6V1xTt5fnuE4G61xCK6Ozzwu3KNIYyafk4rZ/FgxLjxx4fN/YCwTFmhm2hv51KSep/yee
	MquxOXbCGEN5zXXCYvT+ov7rlooJqTpzl/ky6h3rxC
X-Received: by 2002:a17:907:608a:b0:c56:b19:435b with SMTP id a640c23a62f3a-c59ea947585mr1565059366b.46.1798583841969;
        Tue, 29 Dec 2026 14:37:21 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec4fsm919004166b.74.2026.12.29.14.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:21 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	johan.almbladh@anyfinetworks.com,
	paulburton@kernel.org,
	tsbogend@alpha.franken.de
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf 1/2] bpf, mips: Fix 64-bit shifts by the same register on MIPS32
Date: Wed, 30 Dec 2026 01:37:13 +0300
Message-Id: <20261229223714.1655609-2-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229223714.1655609-1-utkuerol71@gmail.com>
References: <20261229223714.1655609-1-utkuerol71@gmail.com>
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

emit_shift_r64() writes the low word of dst before the last use of the
shift count. When dst and src are the same register and the count is less
than 32, the count is overwritten and the high word is shifted by a wrong
amount. For example, r1 >>= r1 with r1 = 0xffffffff80000001 gives
0xffffffffc0000000 instead of 0x7fffffffc0000000.

Copy the count to a temporary register in that case.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-mipsel
(malta, 24Kf) with BPF_JIT_ALWAYS_ON=n: 55 test cases gave a different
result than the interpreter before, and none after.

Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/mips/net/bpf_jit_comp32.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 01f1fec7d9b7..49b74c28b93a 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -433,6 +433,12 @@ static void emit_shift_r64(struct jit_context *ctx,
 	u8 t1 = MIPS_R_T8;
 	u8 t2 = MIPS_R_T9;
 
+	/* lo(dst) is written before the last use of src */
+	if (src == lo(dst)) {
+		emit(ctx, move, MIPS_R_T6, src);
+		src = MIPS_R_T6;
+	}
+
 	emit(ctx, andi, t1, src, 32);              /* t1 = src & 32          */
 	emit(ctx, beqz, t1, 16);                   /* PC += 16 if t1 == 0    */
 	emit(ctx, nor, t2, src, MIPS_R_ZERO);      /* t2 = ~src (delay slot) */
-- 
2.34.1

