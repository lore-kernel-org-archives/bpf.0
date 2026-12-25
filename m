Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204216;
	b=GxUIj+vpWsasfAt9i6VbAo0fcFW89G9NFfrIOdMnxIbUdEbTe3UvCCt+CBNBLyFzY6MW
	 1jZwYhH4cmZZs3zc1FbfbrJg/Mc0MjdbSxBSdCjPfDI/KG1U3Cxv4nUkTtZSr5+2qSomK
	 H2zbmU+L0Tyu9VOJN90s8a9SjgsfV9vDQB/DAcoue83JuOf5pJnQ+JgQy1ncqxdydwgQ8
	 DpCZDNnruQVWhPhnhq3DBC2aXViyFtppnMxDG7Kw9++ylF4U8OJTOErZtVj7eozZ3VweY
	 dXXUM7EjvDJX1GSgEbfoYspn6+/GxXBADviMM0av8jvgo2ykxHyz7pZC7Xp6dAhO/BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ly996NJlacXc7IB9qhsmWSgl7AjFn7AZeO1TBvd5wUQ=;
	b=Gy09vhto4J/V+T/S3BSqNYN+s8iM/iQHzdIu6wCBm2bQjY+69EBH4tc8Esx5XCFKu312
	 YCF46rV2KSs0dTcA14weEGMODQO4Grsj5F26SjnKX1pOvLkFwNZ6l48axij3CkNgUc9VV
	 gGn2QLxjxCqdOEUOB4aQlDIV6qAx4XpVgG2An+7b7evePHn3gmRCaaKQG946yZ5kijmML
	 uJGQ+vvLIsomWkutDZn261PLk/e3nSzarC3K2LZXGX3qy5uAmde3WpcBGay9KofOeLdwt
	 FQ32MsJpt56DJtYO8QqgIdZyl7PaKw/hfFwHny8BHM8lGnJqhhNIh+OeR9jgTnrPv8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=CpOp8tlp;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747FC606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=CpOp8tlp
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso2581339f8f.0
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204215; x=1798809015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ly996NJlacXc7IB9qhsmWSgl7AjFn7AZeO1TBvd5wUQ=;
        b=CpOp8tlpBxj+XI9ZGuFE/+0UEc830LxOAP6DYAdKNwbghmSay0n8FX+82/m09ZNCXc
         UX7CfILu38AhEbZu4oiW25PNepiKSM1LfXHHXZAVW2Yw+zabAZmCfTn8ZY4VAaCR0TNh
         8I8AUUtrMjOlaC6+V+O/QEwqbxNIfZ0c/5lSiNEBQKaUUavu8lM2vxNas+JxfRZTCpoP
         GnCVcVIBjeZ8aZeoWZxiU/o94Outx3KVGJ8ZyCYSbZF4YUFxZcPOKNaqUTuwUpg1QNSO
         EsHUnvYHPwywK3LPkSqd9BHUaNF0fHqzdGm+ArKbAQ5fWYXoRv2jYkb6mzrolH8GE9P6
         AG6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204215; x=1798809015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ly996NJlacXc7IB9qhsmWSgl7AjFn7AZeO1TBvd5wUQ=;
        b=I22RNcH6KqCCRzA/jSYK+jdoXU5nrl6l8O3hyv+oXc2rZvOo7I2zQMWmF8lZolTjzL
         ub4s6H4FRrzE+Qaffq+3phdPpsVIoGihNyMiJLw0LM64Woe2uHvPdDz+yv0alleBNVkQ
         U5yPUq0FYpiEGVtbTDPO1QUjYBXPCkSYeknynMpMAHOyWWHHVDHXGBeexs7LYFDs38GX
         6gxzahlOmdKm4qBCTEQRWrZROz9pPOB1JYrsn5NT4lqjV4Jp0hG9kSnL6Ix71CP4x7pd
         lQhZgg15HzHH1OeUQWbrRoubnzXaeh2BSF0n4OP8bckyNRb1JIKWI+wMuuIN8qZQanwW
         MKmQ==
X-Gm-Message-State: AB4q+uHbpNC3Zt00kMOaq5gQnCanVadlJJssGLn9L94XyG/hkFN9ujyU
	5+x7fWNCola8iOuuaJtTtP/B34bwXKhirWlBYZmb8z7fcl8+wvIu8AfqlO2ABykL2kulC3dgIVk
	6COSNubBpgpE=
X-Gm-Gg: AZFdTZc677Kw7QSbPacP6rtbzoxLxVbd9gdxpXYSaugb4wyvUzy9o6cS6RiyrLhDnm7
	0OSxHyafawd8OhyuDIKviVXh6BpLDD9Ph/jjrWuq0U7WvniyIPydnNj32cxwd+WduA0pRo5aAKe
	YqvBeQgojFElOfvNGI5XAgk5qCpXuXYaLXWlQXLEmy9LDaOGAh/a2k5kZfhD/Nks7JQea1I79Ct
	2WrhanmtSdcXEdxKEF5U01nws7JN5h4uzq1brECHsP8SHa/DKIbaaNL8bJ5RMyS88OOmIPa6dsG
	Hcq7kTc2fX3k92XMvW7hIWM3ygEQXDBOKFBMiRf9yC74KyvNy0hZRtkvBLDw4UPioki9rRqNbt/
	szqJCcutvQ33kpT3ISK4ZAC7dwSMnWlN/S8gqdp2vJ1sLH5ViCVvo4P7VrjcfxXR+O9jiCHdN0l
	9d4ypd11Om1G5bfWQCqLf1Vz1cMOcUc/9FPn3YPvL5O6V9eIqqtmb458z53QM6EtbnFmoaZfWRG
	5FsGVhZ99753IVh5mSiYIx6a+jfNm4h2SKh/zDt07AFykxnv5/uKIQNBgQx2ieiY1/buWu5Vvfd
	TAJwlRb+Z8ishxiC777Rd985p6TVbLw2wLfuoXfNhw6ZnRgLXwzeB/YAfbaNpIOpsmsyEDJ7epl
	oe4qMRUzLlKbNMV8MmiaKrTed5vUHLLVl5Hkm6n5nBkUxAmqLSWgVlWIgxnbeajxXiwX32DKPZ9
	eqqWrdMsZAAYu7kdk+b8NT6oqTHi+ManrKbQMzW0wYkkui2cOwEBp0V238xyDPj9o=
X-Received: by 2002:a05:6000:240f:b0:4f1:5b2b:5a52 with SMTP id ffacd0b85a97d-4f15b2b5ebamr2625117f8f.8.1798204214714;
        Fri, 25 Dec 2026 05:10:14 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.10.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:13 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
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
	Sebastian Drazsky <sebastian@sebastiandrazsky.com>
Subject: [PATCH bpf-next 05/15] bpf: Add a constant to a scalar without a copy in memory
Date: Fri, 25 Dec 2026 14:09:39 +0100
Message-ID: <20261225130949.55536-6-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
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

Most equations have a constant offset. To add it, scalar_add_const() makes
a struct scalar on the stack, and scalar_add() reads it back.

The later patches change what gcc inlines into the caller, and this struct
moves. On an Apple arm64 cpu a read in scalar_add() then waits for the
write, although the machine code of scalar_add() is the same. In a profile
of the kernel, loading the programs of tetragon takes 0.8% to 1.1% longer
with the whole series but without this patch, and 0.3% with it.

Keep the constant in registers. A constant has one value and no step, so
the result is the same. Both versions agree on 300 million random scalars.

No functional change.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 kernel/bpf/equation.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index 037258e01b..7e08e91065 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -76,14 +76,27 @@ static void scalar_add_scaled(struct scalar *dst, const struct scalar *a,
 	scalar_add(dst, a, &tmp);
 }
 
+/*
+ * @dst += @off, like scalar_add() with a constant. Most of the equations have an offset, so the
+ * constant stays in registers.
+ */
 static void scalar_add_const(struct scalar *dst, u64 off)
 {
-	struct scalar tmp;
+	s64 tmp;
 
 	if (!off || scalar_is_unknown(dst))
 		return;
-	scalar_set_const(&tmp, off);
-	scalar_add(dst, dst, &tmp);
+	/* see scalar_step_add() */
+	if (dst->step != 1 && (check_add_overflow(cnum64_smin(dst->r64), (s64)off, &tmp) ||
+			       check_add_overflow(cnum64_smax(dst->r64), (s64)off, &tmp))) {
+		dst->base = 0;
+		dst->step = 1;
+	} else if (dst->step != 1) {
+		dst->base = (dst->base + imod(off, dst->step)) % dst->step;
+	}
+	dst->r32 = cnum32_add(dst->r32, (struct cnum32){ .base = off });
+	dst->r64 = cnum64_add(dst->r64, (struct cnum64){ .base = off });
+	dst->var_off = tnum_add(dst->var_off, (struct tnum){ .value = off });
 }
 
 static void scalar_set_below(struct scalar *dst, u64 end)
